#!/usr/bin/env bash
# Kiểm admin_metrics() trên Postgres tạm (cần `brew install postgresql@16`).
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"
TMP="$(mktemp -d)"; PORT=54398
trap 'pg_ctl -D "$TMP/pg" stop >/dev/null 2>&1 || true; rm -rf "$TMP"' EXIT
initdb -D "$TMP/pg" -U postgres --auth=trust >/dev/null
pg_ctl -D "$TMP/pg" -o "-p $PORT -c unix_socket_directories=''" -l "$TMP/pg.log" start >/dev/null
for _ in $(seq 20); do psql -h 127.0.0.1 -p $PORT -U postgres -c 'select 1' >/dev/null 2>&1 && break; sleep 0.5; done
P() { psql -h 127.0.0.1 -p $PORT -U postgres -v ON_ERROR_STOP=1 -q "$@"; }
P -c 'create role anon; create role authenticated; create role service_role;'
P -f supabase/analytics_schema.sql >/dev/null
P -f supabase/admin_metrics_schema.sql >/dev/null
P <<'SQL'
-- Mốc thời gian theo ngày VN, giữa trưa để không lệch ngày.
create function at_day(n int) returns timestamptz language sql as
  $$ select (((now() at time zone 'Asia/Ho_Chi_Minh')::date - n) + time '12:00') at time zone 'Asia/Ho_Chi_Minh' $$;
-- a: mới 20 ngày trước, quay lại ngày 1 và ngày 8, tới GĐ5, vẫn đang chơi.
insert into analytics_events (device_id, event, props, created_at) values
  ('a', 'session_start', '{"stage":1}', at_day(20)),
  ('a', 'session_start', '{"stage":3}', at_day(19)),
  ('a', 'stage_reached', '{"stage":5}', at_day(12)),
  ('a', 'market_open', '{}', at_day(2)),
  ('a', 'session_end', '{"seconds":100}', at_day(2));
-- b: mới 20 ngày trước, không quay lại, dừng ở GĐ2 → đã bỏ.
insert into analytics_events (device_id, event, props, created_at) values
  ('b', 'session_start', '{"stage":2}', at_day(20)),
  ('b', 'session_end', '{"seconds":300}', at_day(20));
-- c: mới hôm qua, quay lại hôm nay; chưa đủ 13 ngày để tính D7.
insert into analytics_events (device_id, event, props, created_at) values
  ('c', 'session_start', '{"stage":1}', at_day(1)),
  ('c', 'market_open', '{}', at_day(0));
-- d: cũ (60 ngày trước) → không vào cohort/funnel nhưng vẫn tính máy hoạt động.
insert into analytics_events (device_id, event, props, created_at) values
  ('d', 'session_start', '{"stage":9}', at_day(60)),
  ('d', 'session_start', '{"stage":9}', at_day(3));
-- e: mới 5 ngày trước ở 1.0.16 iOS, chạm + mua + lên GĐ2, quay lại hôm sau ở bản mới hơn (vẫn tính theo bản lúc cài).
-- f: cùng bản, chỉ chạm rồi bỏ.
insert into analytics_events (device_id, event, props, created_at) values
  ('e', 'session_start', '{"stage":1,"v":"1.0.16","os":"iOS"}', at_day(5)),
  ('e', 'first_tap', '{"v":"1.0.16","os":"iOS"}', at_day(5)),
  ('e', 'first_buy', '{"v":"1.0.16","os":"iOS"}', at_day(5)),
  ('e', 'stage_reached', '{"stage":2,"v":"1.0.16","os":"iOS"}', at_day(5)),
  ('e', 'session_start', '{"stage":2,"v":"1.0.17","os":"iOS"}', at_day(4)),
  ('f', 'session_start', '{"stage":1,"v":"1.0.16","os":"iOS"}', at_day(5)),
  ('f', 'first_tap', '{"v":"1.0.16","os":"iOS"}', at_day(5));
do $$
declare s jsonb := admin_metrics(30)->'first_steps';
begin
  if s <> '[{"v":"1.0.16","os":"iOS","devices":2,"tapped":2,"bought":1,"tutorial":0,"stage2":1,"stage4":0,"d1_eligible":2,"d1":1}]'::jsonb
    then raise exception 'FAIL first_steps %', s; end if;
end $$;
delete from analytics_events where device_id in ('e', 'f');

do $$
declare m jsonb := admin_metrics(30);
  ret_new int; ret_d1 int; ret_d1e int; ret_d7 int; ret_d7e int;
begin
  select sum((r->>'new_devices')::int), sum((r->>'d1')::int), sum((r->>'d1_eligible')::int),
         sum((r->>'d7')::int), sum((r->>'d7_eligible')::int)
    into ret_new, ret_d1, ret_d1e, ret_d7, ret_d7e
    from jsonb_array_elements(m->'retention') r;
  if ret_new <> 3 then raise exception 'FAIL new_devices %', ret_new; end if;
  if ret_d1e <> 3 or ret_d1 <> 2 then raise exception 'FAIL d1 %/%', ret_d1, ret_d1e; end if;
  if ret_d7e <> 2 or ret_d7 <> 1 then raise exception 'FAIL d7 %/%', ret_d7, ret_d7e; end if;
  if (m->>'active_devices')::int <> 4 then raise exception 'FAIL active %', m->>'active_devices'; end if;
  if m->'funnel' <> '[{"stage":1,"devices":1,"churned":0},{"stage":2,"devices":1,"churned":1},{"stage":5,"devices":1,"churned":0}]'::jsonb
    then raise exception 'FAIL funnel %', m->'funnel'; end if;
  if m->'features' <> '[{"event":"market_open","devices":2,"events":2},{"event":"stage_reached","devices":1,"events":1}]'::jsonb
    then raise exception 'FAIL features %', m->'features'; end if;
  if (m->>'median_session_seconds')::numeric <> 200 then raise exception 'FAIL median %', m->>'median_session_seconds'; end if;
  raise notice 'ADMIN METRICS OK';
end $$;

-- Người chơi (anon/authenticated) không được gọi.
set role anon;
do $$ begin perform admin_metrics(30); raise exception 'FAIL anon called admin_metrics';
exception when insufficient_privilege then null; end $$;
SQL
