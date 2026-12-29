-- Số liệu cho tab "📊 Số liệu" trong tools/admin.html: giữ chân D1/D7 theo
-- tuần, phễu giai đoạn (và người bỏ game dừng ở đâu), độ phủ từng tính năng.
-- Tính hết trong DB rồi trả 1 jsonb — không kéo analytics_events thô về máy.
--
-- Deploy: dán toàn bộ file vào Supabase → SQL Editor → Run. Idempotent.
-- Chỉ service_role gọi được (khóa của admin tool); anon/authenticated bị thu quyền.
-- Test: scripts/test_admin_metrics_sql.sh
--
-- Ngày tính theo giờ Việt Nam. device_id sinh lại khi cài lại app → một người
-- cài lại sẽ thành "máy mới" (số giữ chân hơi thấp hơn thật).

create or replace function admin_metrics(p_days int default 30)
returns jsonb
language sql
stable
set search_path = public
as $$
with ev as (
  select id, device_id, event, props,
         (created_at at time zone 'Asia/Ho_Chi_Minh')::date as d
  from analytics_events
),
today as (select (now() at time zone 'Asia/Ho_Chi_Minh')::date as t),
dev as (
  select device_id,
         min(d) as d0,
         max(d) as d_last,
         max(case when event in ('session_start', 'stage_reached')
                   and props->>'stage' ~ '^[0-9]+$'
                  then (props->>'stage')::int end) as max_stage
  from ev group by device_id
),
cohort as (  -- máy mới trong cửa sổ p_days, kèm cờ quay lại
  select v.device_id, v.d0,
         bool_or(e.d = v.d0 + 1) as r1,
         bool_or(e.d between v.d0 + 7 and v.d0 + 13) as r7
  from dev v join ev e using (device_id), today
  where v.d0 > today.t - p_days
  group by v.device_id, v.d0
),
retention as (
  select date_trunc('week', d0)::date as week,
         count(*) as new_devices,
         count(*) filter (where d0 <= (select t from today) - 1) as d1_eligible,
         count(*) filter (where r1 and d0 <= (select t from today) - 1) as d1,
         count(*) filter (where d0 <= (select t from today) - 13) as d7_eligible,
         count(*) filter (where r7 and d0 <= (select t from today) - 13) as d7
  from cohort group by 1
),
funnel as (  -- máy mới trong cửa sổ: tới giai đoạn cao nhất nào, bao nhiêu đã bỏ (>7 ngày vắng)
  select coalesce(max_stage, 0) as stage,
         count(*) as devices,
         count(*) filter (where d_last < t - 7) as churned
  from dev, today
  where d0 > t - p_days
  group by 1
),
first_steps as (  -- máy mới theo phiên bản + nền tảng lúc cài (sự kiện có `v` từ bản 1.0.16): rơi ở bước nào của phiên đầu
  select f.v, f.os,
         count(*) as devices,
         count(*) filter (where exists (select 1 from ev e where e.device_id = f.device_id and e.event = 'first_tap')) as tapped,
         count(*) filter (where exists (select 1 from ev e where e.device_id = f.device_id and e.event = 'first_buy')) as bought,
         count(*) filter (where exists (select 1 from ev e where e.device_id = f.device_id and e.event = 'tutorial_done')) as tutorial,
         count(*) filter (where v2.max_stage >= 2) as stage2,
         count(*) filter (where v2.max_stage >= 4) as stage4,
         count(*) filter (where c.d0 <= today.t - 1) as d1_eligible,
         count(*) filter (where c.r1 and c.d0 <= today.t - 1) as d1
  from (select distinct on (e.device_id) e.device_id, e.props->>'v' as v, e.props->>'os' as os
        from ev e join cohort using (device_id)
        where e.event = 'session_start' and e.d = cohort.d0
        order by e.device_id, e.id) f
  join dev v2 using (device_id) join cohort c using (device_id), today
  where f.v is not null
  group by f.v, f.os
),
active as (
  select count(distinct device_id) as n from ev, today where d > t - p_days
),
features as (
  select event,
         count(distinct device_id) as devices,
         count(*) as events
  from ev, today
  where d > t - p_days and event not in ('session_start', 'session_end')
  group by event
),
sessions as (
  select percentile_cont(0.5) within group (order by (props->>'seconds')::numeric) as median_seconds,
         count(*) as n
  from ev, today
  where event = 'session_end' and d > t - p_days and props->>'seconds' ~ '^[0-9.]+$'
)
select jsonb_build_object(
  'days', p_days,
  'today', (select t from today),
  'active_devices', (select n from active),
  'median_session_seconds', (select median_seconds from sessions),
  'sessions', (select n from sessions),
  'retention', coalesce((select jsonb_agg(r order by week) from retention r), '[]'),
  'funnel', coalesce((select jsonb_agg(f order by stage) from funnel f), '[]'),
  'first_steps', coalesce((select jsonb_agg(s order by v desc, os) from first_steps s), '[]'),
  'features', coalesce((select jsonb_agg(x order by devices desc) from features x), '[]')
);
$$;

revoke all on function admin_metrics(int) from public, anon, authenticated;
grant execute on function admin_metrics(int) to service_role;
