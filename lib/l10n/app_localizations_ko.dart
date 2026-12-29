// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '보바 엠파이어';

  @override
  String get tapBrew => '탭해서 만들기';

  @override
  String get coinsSuffix => ' 코인';

  @override
  String incomePerSecond(String amount) {
    return '+$amount / 초';
  }

  @override
  String get instantCashButton => '즉시 현금';

  @override
  String instantCashSnack(String amount) {
    return '즉시 현금! +$amount 코인';
  }

  @override
  String get adNotReadySnack => '광고가 아직 준비되지 않았어요. 잠시 후 다시 시도해 주세요';

  @override
  String stageHeader(String name) {
    return '🏪 $name';
  }

  @override
  String unlockStageButton(String cost) {
    return '$cost 코인으로 해금';
  }

  @override
  String globalBonusChip(int percent) {
    return '🌐 +$percent%';
  }

  @override
  String generatorSubtitle(String amount) {
    return '레벨당 초당 +$amount 코인';
  }

  @override
  String buyButton(String cost) {
    return '$cost 코인';
  }

  @override
  String get buyModeMax => 'MAX';

  @override
  String boostChip(int seconds) {
    return '🔥 x3 · $seconds초';
  }

  @override
  String vipSnack(String cash, int gems) {
    return 'VIP 손님! +$cash 코인, +$gems 💎';
  }

  @override
  String iapGemsSnack(String amount) {
    return '+$amount 💎 획득';
  }

  @override
  String get iapRemoveAdsSnack => '광고가 제거되었어요. 감사합니다!';

  @override
  String iapStarterSnack(String amount) {
    return '스타터 팩: +$amount 💎';
  }

  @override
  String get genTraDen => '홍차';

  @override
  String get genTranChau => '타피오카 펄';

  @override
  String get genThach => '그래스 젤리';

  @override
  String get genPudding => '푸딩';

  @override
  String get genKemNuong => '크렘 브륄레 밀크티';

  @override
  String get genMatcha => '양동이 말차';

  @override
  String get stage1 => '길거리 포장마차';

  @override
  String get stage2 => '작은 키오스크';

  @override
  String get stage3 => '프리미엄 카페 체인';

  @override
  String gemShopTitle(String gems) {
    return '상점 💎 (보유 $gems)';
  }

  @override
  String get gemBoostName => '수입 부스트';

  @override
  String gemBoostDesc(int percent) {
    return '레벨당 영구 수입 +$percent%';
  }

  @override
  String get offlineCapName => '오프라인 냉장고';

  @override
  String offlineCapDesc(int hours) {
    return '레벨당 오프라인 한도 +$hours시간';
  }

  @override
  String gemItemLevel(String name, int level) {
    return '$name  Lv.$level';
  }

  @override
  String gemCost(int cost) {
    return '$cost 💎';
  }

  @override
  String get gemInstantStageName => '단계 즉시 해금';

  @override
  String gemInstantStageDesc(String stage) {
    return '코인 없이 $stage을(를) 지금 해금';
  }

  @override
  String gemStageUnlockedSnack(String stage) {
    return '$stage 해금!';
  }

  @override
  String get gemTimeSkipName => '빨리 감기';

  @override
  String gemTimeSkipDesc(int hours) {
    return '$hours시간 분량의 생산을 즉시 획득';
  }

  @override
  String gemTimeSkipRemaining(int remaining, int max) {
    return '오늘 $remaining/$max 남음';
  }

  @override
  String get iapSectionTitle => '현금으로 구매';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get close => '닫기';

  @override
  String get iapGemsDesc => '상점에서 아이템을 사려면 보석을 충전하세요.';

  @override
  String get iapRemoveAdsTitle => '광고 제거';

  @override
  String get iapRemoveAdsDesc => '모든 광고를 건너뛰어요. 보상은 그대로 받고, 시청은 필요 없어요.';

  @override
  String get iapStarterTitle => '스타터 팩';

  @override
  String get iapStarterDesc => '1회 한정: 보석을 한꺼번에 받아요.';

  @override
  String get prestigeTitle => '프랜차이즈 🏪';

  @override
  String prestigeIntro(String percent) {
    return '⭐ 별 1개당 영구 수입 +$percent%.';
  }

  @override
  String get prestigeStarsNow => '현재 별';

  @override
  String prestigeStarsValue(String stars, String percent) {
    return '$stars ⭐  (+$percent%)';
  }

  @override
  String get prestigeNow => '지금 프랜차이즈';

  @override
  String prestigeGain(String stars) {
    return '+$stars ⭐';
  }

  @override
  String get prestigeTotalBonus => '이후 총 보너스';

  @override
  String prestigeTotalValue(String percent) {
    return '+$percent%';
  }

  @override
  String get prestigeWarning =>
      '⚠️ 코인, 업그레이드 레벨, 단계가 초기화돼요 (별 상점 혜택으로 일부는 유지 가능).';

  @override
  String get cancel => '취소';

  @override
  String prestigeConfirm(String stars) {
    return '프랜차이즈 (+$stars ⭐)';
  }

  @override
  String get prestigeNotEnough => '부족해요';

  @override
  String get prestigeAdConfirm => '광고 시청: 시작 코인 보너스';

  @override
  String prestigeSuccess(String stars) {
    return '프랜차이즈 성공! +$stars ⭐';
  }

  @override
  String get offlineTitle => '다시 오신 걸 환영해요! 🧋';

  @override
  String offlineComeback(int gems) {
    return '🎁 돌아온 것을 환영합니다: +$gems 💎';
  }

  @override
  String get recapTitle => '지난주 요약';

  @override
  String get recapEarned => '획득한 코인';

  @override
  String get recapTaps => '컵 탭 횟수';

  @override
  String get recapBuys => '구매한 업그레이드';

  @override
  String get recapItems => '새 액세서리';

  @override
  String get recapAchievements => '새 업적';

  @override
  String get recapClose => '좋아요!';

  @override
  String offlineBody(String amount) {
    return '자리를 비운 동안에도 가게는 계속 팔렸어요.\n$amount 코인을 벌었어요.';
  }

  @override
  String get offlineClaim => '받기';

  @override
  String get offlineDoubleButton => '광고 보고 ×2';

  @override
  String offlineDoubleSnack(String amount) {
    return '두 배! +$amount 코인';
  }

  @override
  String get howToPlayTitle => '플레이 방법';

  @override
  String get htpTap => '컵을 탭해서 차를 만들고 코인을 벌어요.';

  @override
  String get htpBuy => '업그레이드를 사면 매초 자동으로 수입이 들어와요.';

  @override
  String get htpStage => '코인을 모아 더 멋진 음료가 있는 새 단계를 해금하세요.';

  @override
  String get htpCat => '복고양이를 탭하면 잠시 ×3 골든 러시가 시작돼요.';

  @override
  String get htpVip => 'VIP 손님을 응대하면 보석 💎을 얻어요.';

  @override
  String get htpGems => '상점에서 보석으로 영구 업그레이드를 사요.';

  @override
  String get htpPrestige => '프랜차이즈로 다시 시작하고 별을 얻어요. 영구 수입 보너스예요.';

  @override
  String get htpOffline => '자리를 비워도 가게는 계속 팔려요. 돌아와서 오프라인 현금을 받으세요.';

  @override
  String get htpNumberFormat =>
      '큰 숫자는 약어를 써요: K=천, M=백만, B=십억, T=조, 그다음 aa, bb, cc... — 한 단계마다 1,000배예요.';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '시스템 기본값';

  @override
  String get dailyTitle => '일일 출석';

  @override
  String get dailyPrompt => '오늘의 로그인 선물을 받으세요!';

  @override
  String get adNotReady => '광고가 아직 준비되지 않았어요. 몇 초 뒤에 다시 시도해 주세요.';

  @override
  String get accessoryBat => '밤박쥐';

  @override
  String get accessoryJackOLantern => '잭오랜턴';

  @override
  String get accessoryGhost => '친절한 유령';

  @override
  String get accessoryWitch => '꼬마 마녀';

  @override
  String get accessorySnowman => '눈사람';

  @override
  String get accessoryChristmasTree => '크리스마스 트리';

  @override
  String get accessoryReindeer => '순록';

  @override
  String get accessorySanta => '산타클로스';

  @override
  String get accessoryFirecracker => '폭죽';

  @override
  String get accessoryRedEnvelope => '빨간 봉투';

  @override
  String get accessoryApricotBlossom => '살구꽃';

  @override
  String get accessoryGoldenGoat => '황금 염소';

  @override
  String get festivalHalloween => '할로윈';

  @override
  String get festivalChristmas => '크리스마스';

  @override
  String get festivalTet => '설날';

  @override
  String get festivalSection => '축제 액세서리 (한정)';

  @override
  String festivalPackTitle(String name) {
    return '$name 팩';
  }

  @override
  String festivalPackDesc(int gems) {
    return '팩 1개당 아직 없는 한정 아이템 1개를 얻어요. 축제 기간에만 판매해요. 모두 보유 중이면 대신 $gems 💎을 받아요. 거래 불가.';
  }

  @override
  String get accessoryChampagne => '샴페인 건배';

  @override
  String get accessoryPartyPopper => '파티 폭죽';

  @override
  String get accessoryFireworks => '불꽃놀이';

  @override
  String get accessoryGoldenSparkler => '황금 불꽃';

  @override
  String get accessoryLoveLetter => '러브레터';

  @override
  String get accessoryRose => '빨간 장미';

  @override
  String get accessoryChocolate => '초콜릿';

  @override
  String get accessoryCupidArrow => '큐피드의 화살';

  @override
  String get accessoryTulip => '튤립';

  @override
  String get accessoryBouquet => '꽃다발';

  @override
  String get accessoryLipstick => '립스틱';

  @override
  String get accessoryPrincess => '공주';

  @override
  String get accessoryMooncake => '월병';

  @override
  String get accessoryRabbit => '달토끼';

  @override
  String get accessoryFullMoon => '보름달';

  @override
  String get accessoryLionDance => '사자춤';

  @override
  String get festivalNewYear => '새해';

  @override
  String get festivalValentine => '발렌타인데이';

  @override
  String get festivalWomensDay => '여성의 날';

  @override
  String get festivalMidAutumn => '추석';

  @override
  String get accessoryWaterGun => '물총';

  @override
  String get accessoryHibiscus => '히비스커스';

  @override
  String get accessoryTukTuk => '툭툭';

  @override
  String get accessoryGreatWave => '큰 파도';

  @override
  String get accessoryGreenTea => '녹차';

  @override
  String get accessoryIcedTea => '아이스티';

  @override
  String get accessoryFruitPunch => '과일 펀치';

  @override
  String get accessoryGoldenBoba => '황금 버블티';

  @override
  String get accessoryVolleyball => '배구공';

  @override
  String get accessorySurfer => '서퍼';

  @override
  String get accessoryDolphin => '돌고래';

  @override
  String get accessorySummerSun => '여름 태양';

  @override
  String get festivalSongkran => '송끄란 물 축제';

  @override
  String get festivalTeaDay => '버블티의 날';

  @override
  String get festivalSummer => '여름 축제';

  @override
  String get todoLbReward => '주간 상위 보상이 기다리고 있어요';

  @override
  String get todoDaily => '받을 보상이 있어요';

  @override
  String todoPrestige(String percent) {
    return '지금 프랜차이즈: 수입 +$percent% 영구';
  }

  @override
  String get todoBranch => '지점에 받을 보상이 있어요';

  @override
  String get dailyClaim => '받기';

  @override
  String get accessoryWheelTitle => '액세서리 룰렛';

  @override
  String accessoryWheelAd(int n) {
    return '돌리기: 광고 시청 ($n회 남음)';
  }

  @override
  String accessoryWheelGems(int gems) {
    return '$gems 💎로 돌리기';
  }

  @override
  String get accessoryPackButton => '액세서리 팩';

  @override
  String get accessoryPackTitle => '액세서리 팩';

  @override
  String get accessoryPackBasic => '일반 팩';

  @override
  String get accessoryPackRare => '희귀 팩 (희귀 이상 보장)';

  @override
  String get accessoryPackEpic => '영웅 팩 (영웅 이상 보장)';

  @override
  String get accessoryPackSeason => '시즌 이벤트: 팩 25% 할인, 영웅/전설 확률 ×2!';

  @override
  String get accessoryAdDropButton => '광고 시청: 액세서리 +1';

  @override
  String dailyStreakAtRisk(int days) {
    return '하루를 놓쳤어요 — $days일 연속 출석이 곧 사라져요!';
  }

  @override
  String dailyRestoreGems(int gems) {
    return '연속 출석 지키기 ($gems 💎)';
  }

  @override
  String get dailyRestoreAd => '광고 보고 연속 출석 지키기';

  @override
  String get dailySkipRestore => '건너뛰고 처음부터';

  @override
  String dailyReward(String gems) {
    return '+$gems 💎';
  }

  @override
  String dailyStreak(int days) {
    return '$days일 연속 🔥';
  }

  @override
  String dailyMilestoneBonus(String gems) {
    return '연속 출석 달성 보너스: +$gems 💎';
  }

  @override
  String dailyVipBonus(int percent) {
    return 'VIP 보너스: +$percent% 💎';
  }

  @override
  String get achievementsTitle => '업적';

  @override
  String achEarn(String amount) {
    return '누적 $amount 코인 벌기';
  }

  @override
  String achStage(int n) {
    return '$n단계 도달';
  }

  @override
  String achLevels(int n) {
    return '업그레이드 레벨 합계 $n 보유';
  }

  @override
  String achPrestige(int n) {
    return '프랜차이즈 ($n★ 이상)';
  }

  @override
  String achUnlocked(String gems) {
    return '🏆 업적 달성! +$gems 💎';
  }

  @override
  String get prestigeShopTitle => '별 상점 ⭐';

  @override
  String prestigeShopSpendable(String stars) {
    return '사용 가능한 ⭐ $stars';
  }

  @override
  String get prestigeIncomeName => '메가 수입';

  @override
  String prestigeIncomeDesc(int percent) {
    return '레벨당 영구 수입 +$percent%';
  }

  @override
  String get prestigeTapName => '메가 탭';

  @override
  String prestigeTapDesc(int percent) {
    return '레벨당 탭 수익 +$percent%';
  }

  @override
  String get prestigeOfflineName => '슈퍼 오프라인';

  @override
  String prestigeOfflineDesc(int percent) {
    return '레벨당 부재 중 수입 +$percent%';
  }

  @override
  String get prestigeStartCashName => '시드 머니';

  @override
  String get prestigeStartCashDesc => '프랜차이즈 직후 코인 지급 (레벨이 오를수록 증가)';

  @override
  String get prestigeKeepStageName => '단계 유지';

  @override
  String get prestigeKeepStageDesc => '레벨당 프랜차이즈 후 1단계 더 유지';

  @override
  String get prestigeDiscountName => '대량 구매';

  @override
  String prestigeDiscountDesc(int percent) {
    return '레벨당 업그레이드 비용 -$percent%';
  }

  @override
  String get prestigeAutoBuyName => '자동 구매';

  @override
  String get prestigeAutoBuyDesc => '가성비 최고의 항목을 자동으로 사는 스위치 해금';

  @override
  String get autoBuyLabel => '자동 구매';

  @override
  String prestigeStarCost(String cost) {
    return '$cost ⭐';
  }

  @override
  String questTap(int n) {
    return '$n번 탭해서 만들기';
  }

  @override
  String questBuy(int n) {
    return '업그레이드 $n개 구매';
  }

  @override
  String questRepeatEarn(String amount) {
    return '코인 $amount 더 벌기';
  }

  @override
  String get questClaim => '받기';

  @override
  String get iapDoubleTitle => '수입 x2 (영구)';

  @override
  String get iapDoubleDesc => '모든 자동 수입을 영원히 두 배로';

  @override
  String get iapDoubleSnack => '영구 수입 x2 적용!';

  @override
  String get iapColdStorageTitle => '냉장고 (영구)';

  @override
  String iapColdStorageDesc(Object hours) {
    return '오프라인 수입 한도를 영원히 $hours시간 늘려요';
  }

  @override
  String iapColdStorageSnack(Object hours) {
    return '오프라인 한도가 $hours시간 늘었어요!';
  }

  @override
  String get iapComboTitle => '콤보: 광고 제거 + 수입 x2';

  @override
  String get iapComboDesc => '모든 광고를 없애고 자동 수입을 영원히 두 배로 — 따로 사는 것보다 저렴해요';

  @override
  String get iapComboSnack => '광고가 제거되고 영구 수입 x2가 적용됐어요!';

  @override
  String get topupTitle => '충전 보상 & VIP';

  @override
  String get topupOpen => '👑 충전 보상 & VIP';

  @override
  String topupSummary(Object points) {
    return 'VIP EXP $points';
  }

  @override
  String topupBuff(Object now, Object percent) {
    return 'VIP 레벨마다 수입 +$percent% (현재 +$now%)';
  }

  @override
  String get topupNote =>
      '상점 구매: 1달러당 약 100 EXP (큰 팩은 더 많이). 💎로 EXP를 사면 훨씬 비싸고 한도가 있어요. 보상은 단계마다 한 번만 받아요.';

  @override
  String topupTier(Object points) {
    return '$points EXP';
  }

  @override
  String get topupAccessory => '+ 액세서리';

  @override
  String vipTierPerks(int buff, String daily, String monthly, String weekly) {
    return '매일 +$daily 💎 · 매주 +$weekly 💎 · 매월 +$monthly 💎 (액세서리 포함) · 수입 +$buff%';
  }

  @override
  String get topupClaim => '받기';

  @override
  String get topupClaimed => '받음';

  @override
  String topupClaimSnack(Object gems) {
    return '+$gems 💎 받았어요';
  }

  @override
  String get vipName1 => '단골';

  @override
  String get vipName2 => '차 애호가';

  @override
  String get vipName3 => '차 감별사';

  @override
  String get vipName4 => '귀빈';

  @override
  String get vipName5 => '가게 주인';

  @override
  String get vipName6 => '버블티 억만장자';

  @override
  String get vipName7 => '거물';

  @override
  String get vipName8 => '왕족';

  @override
  String get vipName9 => '전설';

  @override
  String get vipName10 => '버블티 황제';

  @override
  String vipBuyExp(Object exp, Object gems) {
    return '$exp EXP 구매 · $gems 💎';
  }

  @override
  String vipBuyExpSnack(Object exp) {
    return '+$exp VIP EXP';
  }

  @override
  String vipBuyExpCapped(Object cap) {
    return '💎로 산 EXP가 한도($cap)에 도달했어요. 더 높은 레벨은 실제 충전이 필요해요.';
  }

  @override
  String get vipBenefitsTitle => 'VIP 혜택';

  @override
  String get vipBenefitsLocked => 'VIP 1에 도달하면 일일/주간/월간 선물이 열려요.';

  @override
  String get vipDaily => '매일';

  @override
  String get vipWeekly => '매주';

  @override
  String get vipMonthly => '매월';

  @override
  String get vipHowToTitle => 'VIP 가이드';

  @override
  String get vipHtp1 =>
      '👑 VIP는 10레벨이며 레벨마다 칭호가 있어요. 레벨은 리더보드와 길드에서 이름 옆에 \"VIP n\" 태그로 보여요. VIP 5부터는 모든 리더보드에서 이름 아래에 칭호 줄이 붙고, 온라인일 때 초록 점이 뜨며, 접속하면 온라인인 모두에게 배너가 보여요.';

  @override
  String vipHtp2(Object cap, Object exp, Object gems) {
    return '⭐ VIP EXP: 상점에서 실제 결제(1달러당 약 100 EXP, 큰 💎 팩은 추가 지급)하거나 💎로 구매($gems 💎 → $exp EXP, 최대 $cap EXP — 그래서 VIP 7–10은 실제 충전이 필요해요).';
  }

  @override
  String vipHtp3(Object percent) {
    return '📈 혜택: 레벨마다 자동 수입 +$percent%(영구)와 레벨별 1회 보상(💎, 일부 레벨은 액세서리 포함).';
  }

  @override
  String get vipHtp4 =>
      '🎁 일일 / 주간 / 월간 선물: 💎가 레벨에 따라 늘고, 주간·월간에는 액세서리도 줘요. 00:00 UTC에 초기화(주는 월요일 시작, 월은 달력 기준).';

  @override
  String get vipHtp5 =>
      '♻️ 30일 VIP 패스와는 달라요: VIP 패스(광고 제거, 수입 x2…)는 기간제이고, 이 VIP 레벨은 사라지지 않으며 둘은 중복 적용돼요.';

  @override
  String get vipHtp6 => '📍 💎 상점 → 👑 버튼에서 열어요.';

  @override
  String get vipLbTitle => 'VIP 리더보드';

  @override
  String get vipLbEmpty => 'VIP 리더보드에 아직 아무도 없어요.';

  @override
  String get vipLbNoVip => 'VIP 1에 도달하면 VIP 리더보드에 올라요.';

  @override
  String vipLbExp(Object exp) {
    return '$exp EXP';
  }

  @override
  String vipOnlineBanner(Object nickname, Object title) {
    return '👑 $title $nickname 님이 접속했어요!';
  }

  @override
  String get emailGateTitle => '충전하려면 이메일을 연결하세요';

  @override
  String get emailGateBody =>
      '구매 내역이 계정에 연결되어 기기를 바꾸거나 문제가 생겨도 복구할 수 있어요. 먼저 이메일을 연결해 주세요(무료, 약 1분).';

  @override
  String get emailGateOnlineTitle => '온라인으로 즐기려면 이메일을 연결하세요';

  @override
  String get emailGateOnlineBody =>
      '길드, 마켓, 아레나, 리더보드는 이메일이 연결된 계정이 필요해요. 기기를 바꾸거나 다시 설치해도 데이터를 안전하게 복구할 수 있어요. 무료이고 약 1분이면 돼요.';

  @override
  String get emailGateLink => '이메일 연결';

  @override
  String iapGemsFirstSnack(Object amount) {
    return '+$amount 💎 받았어요 — 첫 구매 2배 보너스!';
  }

  @override
  String get iapFirstBuyNote => '🎉 첫 구매: 💎 2배!';

  @override
  String get guildGiftTooltip => '💎 선물하기';

  @override
  String guildGiftTitle(Object nickname) {
    return '$nickname님에게 💎 선물';
  }

  @override
  String guildGiftHint(Object cap, Object days) {
    return '하루 최대 $cap 💎. 받는 사람은 $days일 안에 받아야 해요.';
  }

  @override
  String guildGiftSent(Object amount, Object nickname) {
    return '$nickname님에게 $amount 💎 선물했어요';
  }

  @override
  String guildGiftInboxTitle(Object count) {
    return '🎁 길드원이 보낸 선물 ($count)';
  }

  @override
  String guildGiftFrom(Object amount, Object nickname) {
    return '$nickname · +$amount 💎';
  }

  @override
  String guildGiftClaimed(Object amount) {
    return '+$amount 💎 받았어요';
  }

  @override
  String guildErrGiftLimit(Object receive, Object send) {
    return '오늘 선물 한도에 도달했어요(하루 최대 $send 💎 전송, 한 사람당 하루 최대 $receive 💎 수령).';
  }

  @override
  String get vipTitlePick => '이름 아래에 표시할 칭호';

  @override
  String get vipTitleAuto => '자동(최고)';

  @override
  String get vipTitleHide => '숨기기';

  @override
  String get marketFilterWish => '위시리스트';

  @override
  String get guildErrGemsSpend => '💎가 부족해요.';

  @override
  String guildCreateVipDiscount(Object percent) {
    return 'VIP 혜택: 길드 생성 비용 $percent% 할인';
  }

  @override
  String get guildLbTabVip => 'VIP';

  @override
  String get guildLbVipEmpty => 'VIP 멤버가 있는 길드가 아직 없어요.';

  @override
  String get guildLbVipNote => '멤버의 VIP EXP 합계(닉네임을 정한 멤버만 포함).';

  @override
  String guildVipExpTotal(Object exp) {
    return '$exp EXP';
  }

  @override
  String guildVipBonusLine(Object members, Object pct) {
    return 'VIP 보너스: VIP 멤버 $members명 → 길드 전체 수입 +$pct%';
  }

  @override
  String guildVipBonusHint(Object cap, Object level, Object per) {
    return 'VIP $level+ 멤버 한 명당 길드 전체 수입 +$per% (최대 +$cap%)';
  }

  @override
  String get reminderVipTitle => '👑 VIP 선물이 기다려요';

  @override
  String get reminderVipDailyBody => '오늘의 VIP 선물, 출석 체크, 퀘스트가 준비됐어요. 받으러 오세요!';

  @override
  String get reminderVipWeeklyBody => '주간 VIP 선물(액세서리 포함)이 준비됐어요!';

  @override
  String get reminderVipMonthlyBody => '월간 VIP 선물이 도착했어요. 큰 선물이 기다려요!';

  @override
  String get reminderVipUnclaimedBody => '오늘 아직 받지 않은 VIP 선물이 있어요.';

  @override
  String get dealTitle => '오늘의 특가';

  @override
  String dealResets(Object time) {
    return '00:00 UTC에 바뀌어요 · $time 남음';
  }

  @override
  String get dealClaimed => '오늘 구매 완료, 내일 또 오세요';

  @override
  String dealGotAccessory(Object name) {
    return '$name 획득!';
  }

  @override
  String get dealUnavailable => '지금은 이 특가를 살 수 없어요.';

  @override
  String get guildBossTitle => '길드 주간 보스';

  @override
  String guildBossTier(Object tier) {
    return '$tier단계';
  }

  @override
  String guildBossProgress(Object damage, Object hp) {
    return '피해 $damage / $hp';
  }

  @override
  String guildBossClaim(Object coins, Object gems) {
    return '상자 받기: +$gems 💎 +$coins 길드 코인';
  }

  @override
  String get guildBossClaimedLabel => '상자를 받았어요';

  @override
  String guildBossClaimedSnack(Object coins, Object gems) {
    return '보스 상자: +$gems 💎 +$coins 길드 코인';
  }

  @override
  String get guildBossErrAlive => '보스가 아직 살아 있어요.';

  @override
  String get guildBossName1 => '펄 드래곤';

  @override
  String get guildBossName2 => '빙수 타이탄';

  @override
  String get guildBossName3 => '홍차 크라켄';

  @override
  String get guildBossName4 => '푸딩 곰';

  @override
  String get guildBossName5 => '말차 호랑이';

  @override
  String get guildBossName6 => '치즈폼 불사조';

  @override
  String get accessoryVipWatch => '고급 시계';

  @override
  String get accessoryVipLuggage => '고급 여행 가방';

  @override
  String get accessoryVipBriefcase => '고급 서류 가방';

  @override
  String get accessoryVipTophat => '신사 모자';

  @override
  String get accessoryVipRacecar => '슈퍼카';

  @override
  String get accessoryVipHeli => '헬리콥터';

  @override
  String get accessoryVipYacht => '요트';

  @override
  String get accessoryVipJet => '전용기';

  @override
  String get vipShopOpen => '🛍️ VIP 상점';

  @override
  String get vipShopTitle => 'VIP 상점';

  @override
  String vipCoinsLabel(Object n) {
    return 'VIP 코인: $n';
  }

  @override
  String vipShopLocked(Object level) {
    return 'VIP $level 필요';
  }

  @override
  String get vipShopOwned => '보유 중';

  @override
  String get vipShopNeedCoins => 'VIP 코인이 부족해요';

  @override
  String vipShopBoughtSnack(Object name) {
    return '$name 획득!';
  }

  @override
  String get vipShopHint => '일일·주간·월간 VIP 선물을 받으면 VIP 코인을 얻어요.';

  @override
  String vipBenefitSnack(Object coins, Object gems) {
    return '+$gems 💎 +$coins VIP 코인 받았어요';
  }

  @override
  String get vipItemsTitle => 'VIP 한정';

  @override
  String vipShopPrice(Object n) {
    return '$n VIP 코인';
  }

  @override
  String get vipEntryHint => '충전하면 일일·주간·월간 VIP 선물이 열려요';

  @override
  String get settingsWebsite => '웹사이트';

  @override
  String get settingsLinks => '웹사이트 & SNS';

  @override
  String get settingsWebGuide => '플레이 가이드(웹)';

  @override
  String get guideOnWeb => '웹사이트에서 전체 가이드 보기';

  @override
  String get webOpenFailed => '웹사이트를 열 수 없어요. 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get webBoardOpenTip => '웹에서 이 리더보드 보기';

  @override
  String get webBoardShareTip => '리더보드 링크 공유';

  @override
  String webBoardShareText(Object url) {
    return 'Boba Empire 리더보드를 확인해 보세요: $url';
  }

  @override
  String get settingsShareProfile => '내 순위 프로필 공유';

  @override
  String profileShareText(String name, String url) {
    return 'Boba Empire에서 $name님의 순위를 확인해 보세요: $url';
  }

  @override
  String profileTitle(String name) {
    return '프로필: $name';
  }

  @override
  String get profileBoardIncome => '수입';

  @override
  String get profileBoardPearls => '진주';

  @override
  String get profileBoardCollection => '수집';

  @override
  String get profileBoardSpeed => '스토리 스피드런';

  @override
  String get profileBoardVip => 'VIP';

  @override
  String get profileNoRanks => '아직 어떤 순위에도 없어요.';

  @override
  String get myProfileTitle => '내 프로필';

  @override
  String get myProfileChangeAvatar => '아바타 변경';

  @override
  String get myProfileRemoveAvatar => '사진 삭제';

  @override
  String get myProfileAvatarFail => '사진을 올리지 못했습니다. 네트워크와 이메일 연동 계정이 필요합니다.';

  @override
  String get myProfileAvatarTooBig => '사진이 너무 큽니다. 다른 사진을 선택하세요.';

  @override
  String get myProfileNoNickname => '닉네임이 없습니다. 순위표를 열어 설정하세요.';

  @override
  String get myProfileStatStage => '단계';

  @override
  String get myProfileStatEarned => '누적 수입';

  @override
  String get myProfileStatStars => '별';

  @override
  String get myProfileStatAscend => '승천';

  @override
  String get myProfileStatVip => 'VIP';

  @override
  String get myProfileStatCollection => '수집';

  @override
  String get myProfileStatAchievements => '업적';

  @override
  String get trophyRoomTitle => '명예의 전당';

  @override
  String get trophyFirstBranch => '첫 지점';

  @override
  String get trophyAllBranches => '모든 도시 정복';

  @override
  String get trophyMaxBranch => '최고 레벨 지점';

  @override
  String get trophyMoon => '달의 전설';

  @override
  String get trophyAscend => '첫 번째 시대';

  @override
  String get trophyAscend4 => '네 시대 정복';

  @override
  String get trophyCollector => '수집가';

  @override
  String get trophyFullCollection => '컬렉션 완성';

  @override
  String get trophyAchievements => '모든 업적';

  @override
  String get trophyStory => '스토리 완료';

  @override
  String get trophyVip => '최고 VIP';

  @override
  String get trophyEarned => '달성';

  @override
  String get myProfileRanks => '내 순위 보기';

  @override
  String get myProfileShare => '프로필 공유';

  @override
  String get avatarReport => '사진 신고';

  @override
  String get avatarReportConfirm => '이 아바타를 부적절한 이미지로 신고할까요?';

  @override
  String get avatarReportSent => '신고가 접수되었습니다. 감사합니다!';

  @override
  String get avatarReportFail => '신고를 보내지 못했습니다. 네트워크와 이메일 연동 계정이 필요합니다.';

  @override
  String get titlePickerTitle => '칭호';

  @override
  String get profileGender => '성별';

  @override
  String get profileGenderMale => '남성';

  @override
  String get profileGenderFemale => '여성';

  @override
  String get profileGenderOther => '기타';

  @override
  String get profileGenderHint => '선택 사항이며 공개 프로필에 표시돼요. 다시 누르면 숨겨져요.';

  @override
  String get titlePickerNone => '칭호 없음';

  @override
  String get titlePickerHint =>
      '진행도로 해금됩니다. 선택한 칭호는 공개 프로필에 표시됩니다(이메일 연동 계정 필요).';

  @override
  String get playerTitleTycoon => '체인 사업가';

  @override
  String get playerTitleTycoonHint => '5단계 도달';

  @override
  String get playerTitleMogul => '거물';

  @override
  String get playerTitleMogulHint => '10단계 도달';

  @override
  String get playerTitleLegend => '전설';

  @override
  String get playerTitleLegendHint => '18단계 도달';

  @override
  String get playerTitleTimewalker => '시간 여행자';

  @override
  String get playerTitleTimewalkerHint => '한 번 이상 승천';

  @override
  String get playerTitleStargazer => '별 수집가';

  @override
  String get playerTitleStargazerHint => '별 50개 보유';

  @override
  String get playerTitleCollector => '수집가';

  @override
  String get playerTitleCollectorHint => '액세서리 100개 보유';

  @override
  String get playerTitleVip => 'VIP 귀족';

  @override
  String get playerTitleVipHint => 'VIP 5 달성';

  @override
  String get profileViewButton => '프로필';

  @override
  String get profileOpenWeb => '웹에서 보기';

  @override
  String get refEntry => '👥 친구 초대';

  @override
  String refEntryNote(Object gems) {
    return '친구가 가입할 때마다 $gems 💎';
  }

  @override
  String get refTitle => '친구 초대';

  @override
  String get refYourCode => '내 초대 코드';

  @override
  String get refCopy => '코드 복사';

  @override
  String get refCopied => '코드를 복사했어요';

  @override
  String get refShare => '공유';

  @override
  String refShareText(Object code) {
    return '나랑 Boba Empire 같이 해요! 초대 코드 $code 입력하면 💎 보너스: https://bobaempiregame.com';
  }

  @override
  String refStats(Object invited, Object max, Object reached) {
    return '초대: $invited/$max · 목표 달성: $reached';
  }

  @override
  String refRule(Object gems, Object stage) {
    return '친구가 $stage단계에 도달할 때마다 $gems 💎를 받아요. 친구도 코드를 입력하면 💎를 받아요.';
  }

  @override
  String refClaim(Object gems) {
    return '+$gems 💎 받기';
  }

  @override
  String refClaimedSnack(Object gems) {
    return '+$gems 💎 받았어요';
  }

  @override
  String get refEnterTitle => '친구의 코드가 있나요?';

  @override
  String get refEnterHint => '초대 코드';

  @override
  String get refRedeem => '코드 입력';

  @override
  String refRedeemedSnack(Object gems) {
    return '코드 확인: +$gems 💎';
  }

  @override
  String get refErrEmail => '먼저 이메일을 연결해 주세요.';

  @override
  String get refErrNotFound => '코드를 찾을 수 없어요.';

  @override
  String get refErrInvalid => '이 코드는 사용할 수 없어요.';

  @override
  String get refErrAlready => '이미 초대 코드를 사용했어요.';

  @override
  String get refErrFull => '이 코드는 초대 한도에 도달했어요.';

  @override
  String get refErrNothing => '아직 받을 게 없어요.';

  @override
  String get refErrNetwork => '네트워크 문제예요. 다시 시도해 주세요.';

  @override
  String get vipLbOpen => 'VIP 리더보드';

  @override
  String get rewardsTitle => '더 벌기 🎁';

  @override
  String get dailyHubTitle => '퀘스트 & 보상';

  @override
  String get dailyChip => '퀘스트';

  @override
  String get dailyHubTabDaily => '일일';

  @override
  String get dailyHubTabWeekly => '주간';

  @override
  String get dailyHubTabRewards => '보상 🎁';

  @override
  String get rewardsChip => '더 벌기';

  @override
  String rewardAutoTapName(int m) {
    return '자동 터치 $m분';
  }

  @override
  String rewardAutoTapActive(String t) {
    return '작동 중 · $t 남음';
  }

  @override
  String rewardAutoTapVip(int n) {
    return 'VIP $n+는 자동 터치가 영구 적용돼요';
  }

  @override
  String rewardAutoTapHint(int n) {
    return '광고를 보면 컵을 자동으로 터치해요 (VIP $n+는 영구)';
  }

  @override
  String get rewardAutoTapSnack => '자동 터치 켜짐! 코인만 얻고 길드 점수나 퀘스트에는 반영되지 않아요.';

  @override
  String get rewardX2Name => '24시간 수입 x2';

  @override
  String rewardX2Active(int hours) {
    return '적용 중 · $hours시간 남음';
  }

  @override
  String get rewardX2Snack => '24시간 수입 x2 적용!';

  @override
  String rewardGemsName(int gems) {
    return '$gems 💎 받기';
  }

  @override
  String rewardTimeSkip(int hours) {
    return '$hours시간 빨리 감기';
  }

  @override
  String get watchAd => '광고 보기';

  @override
  String get piggyName => '돼지 저금통';

  @override
  String get piggyBreak => '깨기';

  @override
  String piggySnack(String gems) {
    return '저금통: +$gems 💎';
  }

  @override
  String get iapVipTitle => 'VIP 패스 (30일) 👑';

  @override
  String get iapVipDesc => '광고 없음 + 수입 x2 + 매일 50💎 + 오프라인 한도 증가';

  @override
  String get iapVipSnack => 'VIP 30일 활성화! 👑';

  @override
  String get genDuongDen => '흑당 밀크티';

  @override
  String get genBrulee => '브륄레 밀크티';

  @override
  String get genCheeseFoam => '치즈폼';

  @override
  String get genTraTraiCay => '과일차';

  @override
  String get genBobaVang => '황금 보바';

  @override
  String get genGalaxy => '갤럭시 밀크티';

  @override
  String get genQuantumTea => '양자 밀크티';

  @override
  String get genAiTea => 'AI 밀크티';

  @override
  String get genParallelTea => '평행우주 밀크티';

  @override
  String get genNftTea => 'NFT 밀크티';

  @override
  String get genTimeTea => '시간여행 밀크티';

  @override
  String get genMultidimTea => '다차원 밀크티';

  @override
  String get genBlackholeTea => '블랙홀 밀크티';

  @override
  String get genLightTea => '광속 밀크티';

  @override
  String get genRobotTea => '로봇 밀크티';

  @override
  String get genHologramTea => '홀로그램 밀크티';

  @override
  String get genLegendTea => '전설의 밀크티';

  @override
  String get genEternalTea => '영원의 밀크티';

  @override
  String get stage4 => '브륄레 공방';

  @override
  String get stage5 => '치즈폼 공장';

  @override
  String get stage6 => '글로벌 제국';

  @override
  String get stage7 => '증시 상장(IPO)';

  @override
  String get stage8 => '대기업 그룹';

  @override
  String get stage9 => '글로벌 투자 펀드';

  @override
  String get stage10 => '농장 공급망';

  @override
  String get stage11 => 'AI 테크 제국';

  @override
  String get stage12 => '밀크티 전설';

  @override
  String get stage13 => '밀크티 아카데미';

  @override
  String get stage14 => '밀크티 시티';

  @override
  String get stage15 => '밀크티 왕국';

  @override
  String get stage16 => '세계 연합';

  @override
  String get stage17 => '밀크티 행성';

  @override
  String get stage18 => '밀크티의 진리';

  @override
  String get genAcademyTea => '아카데미 밀크티';

  @override
  String get genScholarTea => '학자 밀크티';

  @override
  String get genCityTea => '도시 밀크티';

  @override
  String get genMetroTea => '대도시 밀크티';

  @override
  String get genNationTea => '국민 밀크티';

  @override
  String get genTreatyTea => '조약 밀크티';

  @override
  String get genUnionTea => '동맹 밀크티';

  @override
  String get genWorldTea => '세계 평화 밀크티';

  @override
  String get genPlanetTea => '행성 밀크티';

  @override
  String get genTerraformTea => '테라포밍 밀크티';

  @override
  String get genTruthTea => '진리의 밀크티';

  @override
  String get genUltimateTea => '궁극의 밀크티';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsSound => '소리';

  @override
  String recipeGroupLocked(String name, int need, int learned) {
    return '🔒 $name — 이전 그룹 레시피 $need개를 익히면 열려요 ($learned/$need)';
  }

  @override
  String recipeGroupLockedFar(String name) {
    return '🔒 $name';
  }

  @override
  String recipeGroupOpened(String name) {
    return '🔓 새 그룹이 열렸어요: $name!';
  }

  @override
  String recipeStreak(int n) {
    return '🔥 복습 연속: $n일';
  }

  @override
  String get recipeStreakToday => '오늘 복습 완료 ✓';

  @override
  String get recipeStreakPending => '오늘은 아직 복습 안 했어요 — 한 번 복습해서 연속을 지키세요';

  @override
  String recipeRescueTitle(int n) {
    return '하루를 놓쳤어요 — $n일 연속이 곧 사라져요!';
  }

  @override
  String recipeRescueGems(int n) {
    return '$n 💎로 살리기';
  }

  @override
  String get recipeRescueAd => '광고 보고 살리기';

  @override
  String get recipeRescued => '연속 기록을 살렸어요!';

  @override
  String get recipeRescueNoGems => '연속을 살리기에 💎가 부족해요.';

  @override
  String recipeStreakGems(int n, int gems) {
    return '🔥 $n일 연속! +$gems 💎';
  }

  @override
  String recipeStreakFeedback(int n) {
    return '🔥 복습 연속: $n일';
  }

  @override
  String get recipeNotifyTitle => '음료 레시피';

  @override
  String recipeNotifyStreak(int n) {
    return '$n일 복습 연속이 곧 끊겨요! 한 번 복습해서 지켜 보세요';
  }

  @override
  String recipeNotifyDue(int n) {
    return '오늘 복습할 레시피 $n개';
  }

  @override
  String get rlbTitle => '레시피 마스터';

  @override
  String get lbrBoardRecipes => '레시피 마스터';

  @override
  String get rlbEmpty => '아직 순위에 아무도 없어요. 첫 번째로 레시피를 마스터해 보세요!';

  @override
  String get rlbNoMastered => '아직 마스터한 레시피가 없어서 순위에 없어요.';

  @override
  String rlbMastered(int n) {
    return '$n개 마스터';
  }

  @override
  String get rlbError => '순위를 불러오지 못했어요. 나중에 다시 시도해 주세요.';

  @override
  String recipeMilestone(int n) {
    return '레시피 $n개 마스터 — 장식품을 받았어요!';
  }

  @override
  String get dqRecipe => '레시피 연습 1회 완료';

  @override
  String wqRecipeSessions(int n) {
    return '레시피 연습 $n회 완료';
  }

  @override
  String wqRecipeLevels(int n) {
    return '레시피 $n개 단계 올리기';
  }

  @override
  String get recipeHint => '힌트 (광고 보기)';

  @override
  String get recipeHintNoCount => '힌트를 사용해서 이 문제는 단계에 반영되지 않아요.';

  @override
  String get recipeDouble => '광고 보고 코인 2배';

  @override
  String get recipeDoubled => '코인 보상이 2배가 됐어요!';

  @override
  String get recipeTitle => '음료 레시피';

  @override
  String get recipeEntryNote => '레시피를 외우고 보상을 받으세요';

  @override
  String get recipeEntryButton => '플레이';

  @override
  String recipeMastered(int n, int total) {
    return '마스터 $n/$total';
  }

  @override
  String recipeDueToday(int n) {
    return '오늘 복습할 레시피 $n개';
  }

  @override
  String get recipeAllDone => '오늘 복습을 모두 마쳤어요! 더 연습할 수 있어요 (단계에는 반영되지 않아요).';

  @override
  String get recipePractice => '연습';

  @override
  String get recipeBox0 => '새로움';

  @override
  String get recipeBox1 => '익숙함';

  @override
  String get recipeBox2 => '암기';

  @override
  String get recipeBox3 => '마스터';

  @override
  String get recipeReviewToday => '복습: 오늘';

  @override
  String recipeReviewIn(int n) {
    return '$n일 후 복습';
  }

  @override
  String recipeQMissing(String name) {
    return '$name에 빠진 재료는 무엇일까요?';
  }

  @override
  String recipeQQuantity(String drink, String ingredient) {
    return '$drink: $ingredient은(는) 얼마나 필요할까요?';
  }

  @override
  String recipeQFull(String name) {
    return '$name의 올바른 레시피는?';
  }

  @override
  String get recipeCorrect => '정답!';

  @override
  String get recipeWrongShort => '아쉬워요 — 정답이 표시되어 있어요.';

  @override
  String recipeLevelUp(String box, String name) {
    return '$name이(가) $box 단계가 됐어요!';
  }

  @override
  String get recipePracticeOnly => '아직 복습 시기가 아니에요 — 연습만 가능하고 단계는 변하지 않아요.';

  @override
  String get recipeNext => '다음';

  @override
  String get recipeSeeResult => '결과 보기';

  @override
  String get recipeResultTitle => '결과';

  @override
  String recipeScore(int correct, int total) {
    return '$correct/$total 정답';
  }

  @override
  String recipeLevelUps(int n) {
    return '레시피 $n개 단계 상승';
  }

  @override
  String recipeRewardCash(String cash) {
    return '보상: +$cash 코인';
  }

  @override
  String recipeRewardBoth(String cash, int gems) {
    return '보상: +$cash 코인, +$gems 💎';
  }

  @override
  String get recipeAgain => '다시 연습';

  @override
  String get recipeDone => '완료';

  @override
  String get recipeDisclaimer => '레시피는 게임 참고용이며 특정 브랜드의 공식 레시피가 아니에요.';

  @override
  String get recipeIngredients => '재료';

  @override
  String walkerTipSnack(String amount) {
    return '손님이 팁으로 +$amount 코인을 줬어요 🧋';
  }

  @override
  String get settingsEffects => '시각 효과';

  @override
  String get settingsEffectsAuto => '자동 (기기에 맞춤)';

  @override
  String get settingsEffectsHigh => '높음';

  @override
  String get settingsEffectsMedium => '보통';

  @override
  String get settingsEffectsLow => '낮음 (배터리 절약)';

  @override
  String get settingsEffectsOff => '끔';

  @override
  String get settingsReset => '게임 초기화';

  @override
  String get settingsResetConfirm => '모든 진행 상황을 지우고 처음부터 시작할까요?';

  @override
  String get navHome => '홈';

  @override
  String get navShop => '상점';

  @override
  String get navPrestige => '프랜차이즈';

  @override
  String get navAchievements => '업적';

  @override
  String get wheelName => '럭키 룰렛 🎡';

  @override
  String get spinFree => '무료 돌리기';

  @override
  String get spinAd => '광고 보고 돌리기';

  @override
  String storyChapterLabel(int n) {
    return '$n장';
  }

  @override
  String get storyContinue => '계속';

  @override
  String get storyChoosePrompt => '길을 선택하세요 — 되돌릴 수 없어요:';

  @override
  String get storyLogTitle => '스토리';

  @override
  String get storyLogLocked => '아직 해금되지 않았어요';

  @override
  String storyUnlockWhen(String cond) {
    return '해금 조건: $cond';
  }

  @override
  String storyUnlockAfter(String chapter) {
    return '$chapter 이후 해금';
  }

  @override
  String storyCondFirst(String name) {
    return '첫 $name';
  }

  @override
  String get storyCondRival => '라이벌 물리치기';

  @override
  String storyCondAscension(int n, String name) {
    return '$name #$n';
  }

  @override
  String storyCondM3(int n, String game) {
    return '$game $n단계 클리어';
  }

  @override
  String get rivalEventTitle => '라이벌의 공격!';

  @override
  String get rivalEventIgnore => '무시하기';

  @override
  String get rivalMeterAhead => '앞서는 중';

  @override
  String get rivalMeterEven => '막상막하';

  @override
  String get rivalMeterBehind => '밀리는 중';

  @override
  String get rivalResolvedSnack => '해결했어요. 라이벌이 물러났어요.';

  @override
  String get rivalIgnoredSnack => '그냥 넘겼어요 — 라이벌이 따라붙었어요.';

  @override
  String get navArena => '아레나';

  @override
  String get navCompete => '대결';

  @override
  String get arenaTitle => '아레나';

  @override
  String get arenaIntro => '1대1 대결, 60초 — 코인을 더 많이 번 쪽이 승리!';

  @override
  String get arenaStartButton => '상대 찾기';

  @override
  String get arenaModeTap => '탭 레이스';

  @override
  String get arenaModeMatch3 => '떨어지는 펄';

  @override
  String get arenaMatch3Intro => '60초 동안 3개를 맞춰요 — 상대보다 높은 점수를 얻으면 승리!';

  @override
  String get arenaMatch3Stuck => '더 이상 움직일 수 없어요!';

  @override
  String get arenaQueueWaiting => '상대를 찾는 중…';

  @override
  String get arenaCancelButton => '취소';

  @override
  String get arenaTapButton => '컵을 탭하세요';

  @override
  String get arenaResolving => '경기를 마무리하는 중…';

  @override
  String arenaTierButton(String cost) {
    return '업그레이드 ×2 ($cost 코인)';
  }

  @override
  String get arenaModeRecipe => '레시피 대결';

  @override
  String get arenaRecipeIntro =>
      '같은 주문 5개를 만들어요 — 총점이 높은 쪽이 승리! 둘 다 일찍 끝나면 바로 종료돼요.';

  @override
  String get arenaRecipeStart => '만들기 시작';

  @override
  String arenaRecipeProgress(int done, int theirs) {
    return '나: $done/5개 · 상대: $theirs/5개';
  }

  @override
  String get arenaRecipeWaiting => '다 만들었어요! 상대를 기다리는 중…';

  @override
  String arenaTimeLeft(int seconds) {
    return '$seconds초 남음';
  }

  @override
  String arenaOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명 접속 중',
    );
    return '$_temp0';
  }

  @override
  String get arenaYourScore => '내 점수';

  @override
  String get arenaOpponentScore => '상대';

  @override
  String get arenaGhostBadge =>
      '👻 고스트 매치: 다른 플레이어의 기록과 대결 중이에요. 보상이 줄고 랭킹에는 반영되지 않아요.';

  @override
  String get arenaResultWin => '승리! 🎉';

  @override
  String get arenaResultLose => '패배';

  @override
  String get arenaResultDraw => '무승부';

  @override
  String arenaResultReward(int gems) {
    return '+$gems 💎';
  }

  @override
  String get arenaCloseButton => '닫기';

  @override
  String get redeemTitle => '선물 코드 입력';

  @override
  String get redeemHint => '코드 입력';

  @override
  String get redeemButton => '사용하기';

  @override
  String redeemSuccess(int gems) {
    return '사용 완료 +$gems 💎!';
  }

  @override
  String get redeemAlreadyClaimed => '이미 사용한 코드예요';

  @override
  String get redeemInvalid => '유효하지 않은 코드예요';

  @override
  String get cloudSaveMenuTitle => '진행 상황 백업';

  @override
  String cloudSaveMenuLinked(String email) {
    return '연결됨: $email';
  }

  @override
  String get cloudSaveMenuUnlinked => '연결 안 됨 — 앱을 삭제하면 진행 상황을 잃을 수 있어요';

  @override
  String get cloudSaveTitle => '진행 상황 백업';

  @override
  String get cloudSaveIntro => '이메일을 연결하면 앱을 삭제하거나 기기를 바꿔도 진행 상황을 복구할 수 있어요.';

  @override
  String get cloudSaveEmailHint => '이메일';

  @override
  String get cloudSaveSendCode => '코드 보내기';

  @override
  String cloudSaveCodeSentTo(String email) {
    return '$email(으)로 인증 코드를 보냈어요';
  }

  @override
  String get cloudSaveCheckSpam => '이메일이 보이지 않나요? 스팸/정크 메일함도 확인해 보세요.';

  @override
  String get cloudSaveCodeHint => '인증 코드';

  @override
  String get cloudSaveVerify => '확인';

  @override
  String get cloudSaveChangeEmail => '다른 이메일 사용';

  @override
  String get cloudSaveResend => '코드 다시 보내기';

  @override
  String cloudSaveResendIn(int seconds) {
    return '코드 다시 보내기 ($seconds초)';
  }

  @override
  String get cloudSaveConflictTitle => '클라우드에서 다른 저장 데이터를 찾았어요';

  @override
  String cloudSaveConflictLocal(String amount) {
    return '이 기기: 누적 $amount 코인';
  }

  @override
  String cloudSaveConflictCloud(String amount) {
    return '클라우드: 누적 $amount 코인';
  }

  @override
  String get cloudSaveRestoreButton => '클라우드에서 복원';

  @override
  String get cloudSaveKeepLocalButton => '이 기기 데이터 유지';

  @override
  String cloudSaveLinkedStatus(String email) {
    return '연결됨: $email';
  }

  @override
  String get cloudSaveDisconnect => '연결 해제';

  @override
  String get cloudSaveRetry => '다시 시도';

  @override
  String get leaderboardMenuTitle => '리더보드';

  @override
  String get leaderboardTitle => '리더보드';

  @override
  String get leaderboardNicknameIntro => '리더보드에 표시할 이름을 정하세요 (나중에 바꿀 수 있어요):';

  @override
  String get leaderboardNicknameHint => '내 이름';

  @override
  String get leaderboardSubmit => '확인';

  @override
  String leaderboardYourRank(int rank) {
    return '내 순위: #$rank';
  }

  @override
  String leaderboardStars(String stars) {
    return '$stars ⭐';
  }

  @override
  String get leaderboardEmpty => '아직 리더보드에 아무도 없어요 — 바로 당신이에요!';

  @override
  String leaderboardRewardSnack(int gems) {
    return '🎉 상위 순위를 지키고 있어요! +$gems 💎';
  }

  @override
  String leaderboardRewardInfo(int top1, int top23, int top410) {
    return '1위: $top1💎 · 2~3위: $top23💎 · 4~10위: $top410💎 — 순위 유지 중 24시간마다 지급';
  }

  @override
  String get leaderboardChangeName => '이름 변경';

  @override
  String get leaderboardRetry => '다시 시도';

  @override
  String get storySpeedrunMenuTitle => '스피드런';

  @override
  String get storySpeedrunTitle => '스피드런 리더보드';

  @override
  String get storySpeedrunNotCompletedYet =>
      '아직 스토리를 완료하지 않았어요 — 18장을 클리어하면 순위에 올라요.';

  @override
  String get storySpeedrunTabMain => '1막';

  @override
  String get storySpeedrunTabExt => '2막';

  @override
  String get storySpeedrunExtNotCompletedYet =>
      '아직 2막을 완료하지 않았어요 — 28장을 클리어하면 순위에 올라요.';

  @override
  String get storySpeedrunTabExt2 => '3막';

  @override
  String get storySpeedrunExt2NotCompletedYet =>
      '아직 3막을 완료하지 않았어요 — 36장을 클리어하면 순위에 올라요.';

  @override
  String get accessoryMenuTitle => '컬렉션';

  @override
  String get collectionChip => '컬렉션';

  @override
  String get accessoryInventoryTitle => '액세서리 컬렉션';

  @override
  String accessoryInventoryOwned(int owned, int total) {
    return '$owned/$total 수집';
  }

  @override
  String get accessoryRarityCommon => '일반';

  @override
  String get accessoryRarityRare => '희귀';

  @override
  String get accessoryRarityEpic => '영웅';

  @override
  String get accessoryRarityLegendary => '전설';

  @override
  String get accessoryLbTitle => '컬렉션 순위';

  @override
  String accessoryLbCount(int n) {
    return '액세서리 $n개';
  }

  @override
  String get accessoryLbTopTitle => '수집가';

  @override
  String get accessoryLbTitleKing => '액세서리 왕';

  @override
  String get accessoryLbTitleMaster => '컬렉션 마스터';

  @override
  String get accessoryLbEmpty => '아직 순위에 아무도 없어요. 액세서리를 모으면 1위는 당신이에요!';

  @override
  String get accessoryLbNoOwned =>
      '아직 모은 게 없어요 — 일일 퀘스트 3개를 모두 완료하면 얻을 기회가 있어요.';

  @override
  String get accessoryLbError => '순위를 불러오지 못했어요. 나중에 다시 시도해 주세요.';

  @override
  String get accessoryMintLeaf => '민트 잎';

  @override
  String get accessoryCupcake => '컵케이크';

  @override
  String get accessoryCookie => '쿠키';

  @override
  String get accessoryPottedPlant => '화분';

  @override
  String get accessoryCandle => '향초';

  @override
  String get accessoryScarf => '목도리';

  @override
  String get accessoryKite => '종이 연';

  @override
  String get accessoryCap => '모자';

  @override
  String get accessorySeashell => '조개껍데기';

  @override
  String get accessoryMask => '가면';

  @override
  String get accessoryDrum => '작은 북';

  @override
  String get accessoryPalette => '팔레트';

  @override
  String get accessoryCrystalBall => '수정구';

  @override
  String get accessoryLantern => '골동품 등불';

  @override
  String get accessoryUnicorn => '아기 유니콘';

  @override
  String get accessoryDragon => '아기 용';

  @override
  String get accessoryBalloon => '풍선';

  @override
  String get accessoryBowtie => '리본';

  @override
  String get accessorySunglasses => '선글라스';

  @override
  String get accessoryUmbrella => '작은 우산';

  @override
  String get accessoryTeapot => '작은 찻주전자';

  @override
  String get accessoryBell => '작은 종';

  @override
  String get accessoryRibbon => '리본 띠';

  @override
  String get accessoryBookmark => '귀여운 책갈피';

  @override
  String get accessoryWindChime => '풍경';

  @override
  String get accessoryClover => '네잎클로버';

  @override
  String get accessoryBubble => '비눗방울';

  @override
  String get accessorySticker => '스티커';

  @override
  String get accessoryYarn => '털실 뭉치';

  @override
  String get accessoryFan => '부채';

  @override
  String get accessoryBasket => '고리버들 바구니';

  @override
  String get accessoryBead => '구슬 팔찌';

  @override
  String get accessoryLadybug => '작은 무당벌레';

  @override
  String get accessoryKey => '골동품 열쇠';

  @override
  String get accessoryDiamondStone => '다이아몬드 원석';

  @override
  String get accessoryMusicNote => '음표';

  @override
  String get accessoryTelescope => '망원경';

  @override
  String get accessoryAnchor => '닻';

  @override
  String get accessoryFeather => '깃털';

  @override
  String get accessoryHourglass => '모래시계';

  @override
  String get accessoryMap => '낡은 지도';

  @override
  String get accessoryRing => '작은 반지';

  @override
  String get accessoryMagicWand => '마법 지팡이';

  @override
  String get accessoryTrident => '삼지창';

  @override
  String get accessoryPeacock => '아기 공작';

  @override
  String get accessoryComet => '혜성';

  @override
  String get accessoryButterfly => '수정 나비';

  @override
  String get accessoryAngelWing => '천사의 날개';

  @override
  String get accessoryPhoenix => '불사조';

  @override
  String get accessoryGalaxy => '은하수';

  @override
  String get accessoryDonut => '도넛';

  @override
  String get accessoryLollipop => '막대사탕';

  @override
  String get accessoryPretzel => '프레첼';

  @override
  String get accessoryIceCream => '아이스크림 콘';

  @override
  String get accessoryStrawberry => '딸기';

  @override
  String get accessoryCherry => '체리';

  @override
  String get accessoryLemon => '레몬';

  @override
  String get accessoryPeach => '복숭아';

  @override
  String get accessoryPopcorn => '팝콘';

  @override
  String get accessoryHoneyPot => '꿀단지';

  @override
  String get accessoryMilkGlass => '우유 한 잔';

  @override
  String get accessoryTangerine => '귤';

  @override
  String get accessoryChestnut => '밤';

  @override
  String get accessoryMapleLeaf => '단풍잎';

  @override
  String get accessoryCompass => '나침반';

  @override
  String get accessoryRocket => '로켓';

  @override
  String get accessoryViolin => '바이올린';

  @override
  String get accessoryScroll => '고대 두루마리';

  @override
  String get accessoryMicrophone => '마이크';

  @override
  String get accessoryLotus => '연꽃';

  @override
  String get accessoryJellyfish => '해파리';

  @override
  String get accessoryCamera => '카메라';

  @override
  String get accessoryShield => '방패';

  @override
  String get accessoryAmphora => '고대 항아리';

  @override
  String get accessoryRainbow => '무지개';

  @override
  String get accessoryFairy => '요정';

  @override
  String get accessoryDiscoBall => '디스코볼';

  @override
  String get accessoryShiningStar => '빛나는 별';

  @override
  String get accessoryKraken => '크라켄';

  @override
  String get accessoryThunderbolt => '신의 번개';

  @override
  String get accessoryIceCube => '얼음 조각';

  @override
  String get accessoryCroissant => '크루아상';

  @override
  String get accessoryPancakes => '팬케이크';

  @override
  String get accessoryWaffle => '와플';

  @override
  String get accessoryBagel => '베이글';

  @override
  String get accessoryCakeSlice => '케이크 조각';

  @override
  String get accessoryPie => '파이';

  @override
  String get accessoryCandy => '사탕';

  @override
  String get accessoryGrapes => '포도';

  @override
  String get accessoryWatermelon => '수박';

  @override
  String get accessoryPineapple => '파인애플';

  @override
  String get accessoryMango => '망고';

  @override
  String get accessoryKiwi => '키위';

  @override
  String get accessoryBanana => '바나나';

  @override
  String get accessoryApple => '사과';

  @override
  String get accessoryTeddy => '곰 인형';

  @override
  String get accessoryCrayon => '크레용';

  @override
  String get accessoryBucket => '양동이';

  @override
  String get accessoryGuitar => '기타';

  @override
  String get accessoryTrumpet => '트럼펫';

  @override
  String get accessoryPiano => '피아노';

  @override
  String get accessorySaxophone => '색소폰';

  @override
  String get accessoryBanjo => '밴조';

  @override
  String get accessoryMicroscope => '현미경';

  @override
  String get accessoryRingedPlanet => '고리 행성';

  @override
  String get accessoryCrescentMoon => '초승달';

  @override
  String get accessoryBowArrow => '활과 화살';

  @override
  String get accessoryMirror => '거울';

  @override
  String get accessoryFerrisWheel => '대관람차';

  @override
  String get accessoryCarousel => '회전목마';

  @override
  String get accessorySwan => '백조';

  @override
  String get accessoryFlamingo => '홍학';

  @override
  String get accessoryOwl => '부엉이';

  @override
  String get accessoryWhale => '고래';

  @override
  String get accessoryCrown => '왕관';

  @override
  String get accessoryCircusTent => '서커스 텐트';

  @override
  String get accessoryPinata => '피냐타';

  @override
  String get accessoryCastle => '성';

  @override
  String get accessoryGenie => '지니';

  @override
  String get accessoryVolcano => '화산';

  @override
  String get accessoryCarrot => '당근';

  @override
  String get accessoryCorn => '옥수수';

  @override
  String get accessoryTomato => '토마토';

  @override
  String get accessoryAvocado => '아보카도';

  @override
  String get accessoryCoconut => '코코넛';

  @override
  String get accessoryBlueberries => '블루베리';

  @override
  String get accessoryPear => '배';

  @override
  String get accessoryRiceBall => '주먹밥';

  @override
  String get accessoryDumpling => '만두';

  @override
  String get accessorySushi => '초밥';

  @override
  String get accessoryRamen => '라멘';

  @override
  String get accessoryTaco => '타코';

  @override
  String get accessoryPizza => '피자';

  @override
  String get accessoryHotDog => '핫도그';

  @override
  String get accessoryFries => '감자튀김';

  @override
  String get accessoryEgg => '달걀';

  @override
  String get accessoryBread => '식빵';

  @override
  String get accessoryButter => '버터';

  @override
  String get accessoryPuzzle => '퍼즐 조각';

  @override
  String get accessoryDice => '주사위';

  @override
  String get accessoryChessPawn => '체스 폰';

  @override
  String get accessoryDart => '다트판';

  @override
  String get accessoryBowling => '볼링';

  @override
  String get accessoryYoYo => '요요';

  @override
  String get accessoryRollerSkate => '롤러스케이트';

  @override
  String get accessorySkateboard => '스케이트보드';

  @override
  String get accessorySatellite => '인공위성';

  @override
  String get accessoryAlembic => '증류기';

  @override
  String get accessoryDna => 'DNA';

  @override
  String get accessoryTrophy => '트로피';

  @override
  String get accessoryLeopard => '표범';

  @override
  String get accessoryElephant => '코끼리';

  @override
  String get accessoryPanda => '판다';

  @override
  String get accessoryGiraffe => '기린';

  @override
  String get accessoryTurtle => '거북이';

  @override
  String get accessoryKoala => '코알라';

  @override
  String get accessoryPenguin => '펭귄';

  @override
  String get accessorySauropod => '용각류';

  @override
  String get accessoryMermaid => '인어';

  @override
  String get accessoryEagle => '독수리';

  @override
  String get marketTitle => '액세서리 마켓';

  @override
  String get marketTabBrowse => '마켓';

  @override
  String get marketTabMine => '내 아이템';

  @override
  String get marketRecentSalesHeader => '최근 판매';

  @override
  String get marketMerchantTitle => '주간 상인';

  @override
  String get marketFilterAll => '전체';

  @override
  String get marketFilterMissing => '미보유';

  @override
  String get marketSortPriceAsc => '낮은 가격순';

  @override
  String get marketBadgeNew => 'NEW';

  @override
  String marketNeedMore(int n) {
    return '마켓 코인 $n개가 더 필요해요';
  }

  @override
  String get marketNoFilterResults => '필터에 맞는 아이템이 없어요.';

  @override
  String accessoryRevealNew(String name) {
    return '새 액세서리: $name!';
  }

  @override
  String accessoryRevealDuplicate(String name, int gems) {
    return '중복된 $name: +$gems 💎, 마켓에서 팔 수 있는 여분 1개';
  }

  @override
  String accessoryEquipHint(int n, int max) {
    return '전시 $n/$max — 가진 아이템을 탭하면 컵 주위에 전시돼요';
  }

  @override
  String accessoryEquipFull(int max) {
    return '전시 공간이 가득 찼어요 ($max) — 먼저 하나를 빼 주세요';
  }

  @override
  String get accessoryFlairHint => '아이템을 길게 누르면 리더보드 배지로 사용해요';

  @override
  String accessoryFlairSet(String name) {
    return '$name이(가) 리더보드 배지로 설정됐어요';
  }

  @override
  String get accessoryFlairCleared => '리더보드 배지를 해제했어요';

  @override
  String get accessoryFlairFailed => '배지를 설정하지 못했어요 — 아직 동기화되지 않았거나 오프라인이에요';

  @override
  String get marketStarterTitle => '마켓 스타터 팩';

  @override
  String get marketStarterBody =>
      '일반 액세서리 1개 + 판매용 여분 1개 + 마켓 코인 10개를 받아요. 1회 한정.';

  @override
  String get marketStarterClaim => '받기';

  @override
  String get marketStarterDone => '스타터 팩을 받았어요! 컬렉션을 확인해 보세요.';

  @override
  String get marketStarterErrCap => '오늘의 선물이 서버 전체에서 모두 소진됐어요 — 내일 다시 오세요.';

  @override
  String get marketStarterErrNet => '받지 못했어요 — 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get marketIntroTitle => '마켓에 오신 걸 환영해요!';

  @override
  String get marketIntroStep1 =>
      '1. 💎이나 코인을 마켓 코인으로 바꾸세요 (변환 버튼). 마켓에서만 쓸 수 있고 다시 바꿀 수 없어요.';

  @override
  String get marketIntroStep2 => '2. 다른 플레이어가 올린 액세서리를 사서 컬렉션을 완성하세요.';

  @override
  String get marketIntroStep3 => '3. 내 아이템 탭에서 여분을 팔 수 있어요. 수수료는 1%뿐이에요.';

  @override
  String get marketIntroOk => '확인';

  @override
  String get collectionTitle10 => '수집가';

  @override
  String get collectionTitle25 => '감정가';

  @override
  String get collectionTitle40 => '전문 수집가';

  @override
  String get collectionTitle50 => '수집의 전설';

  @override
  String get collectionTitle80 => '마스터 수집가';

  @override
  String get collectionTitle100 => '위대한 수집가';

  @override
  String get collectionTitle120 => '수집의 왕';

  @override
  String get collectionTitle140 => '수집의 현자';

  @override
  String get collectionTitle160 => '수집의 신';

  @override
  String collectionTitleLabel(String title) {
    return '칭호: $title';
  }

  @override
  String collectionMilestoneClaim(int coins) {
    return '+$coins 받기';
  }

  @override
  String collectionMilestoneLocked(int count, int coins) {
    return '$count개 · 마켓 코인 $coins개';
  }

  @override
  String collectionMilestoneDone(int coins) {
    return '마켓 코인 $coins개와 새 칭호를 받았어요!';
  }

  @override
  String get collectionMilestoneErrNet => '받지 못했어요 — 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get collectionSetsTitle => '컬렉션 세트';

  @override
  String get seasonTitle => '시즌 패스';

  @override
  String seasonEntrySub(int days, int tier) {
    return '$days일 남음 · $tier/30단계';
  }

  @override
  String seasonTierLine(int max, int tier) {
    return '$tier/$max단계';
  }

  @override
  String seasonDaysLeft(int days) {
    return '$days일 남음';
  }

  @override
  String seasonHint(int cap) {
    return '퀘스트, 미니게임, 길드 던전, 아레나에서 XP를 얻어요(하루 최대 $cap XP). 시즌이 바뀌면 진행이 초기화되니 보상을 꼭 받으세요!';
  }

  @override
  String get seasonFreeTrack => '무료';

  @override
  String get seasonPremiumTrack => '프리미엄';

  @override
  String seasonBuyPremium(int gems) {
    return '프리미엄 해제 · $gems 💎';
  }

  @override
  String get seasonPremiumOwned => '✓ 프리미엄 해제됨';

  @override
  String get seasonPremiumBought => '프리미엄이 해제됐어요!';

  @override
  String get seasonNotEnoughGems => '💎가 부족해요';

  @override
  String get seasonLbTitle => '시즌 패스 순위';

  @override
  String get friendsTitle => '친구';

  @override
  String get friendsTabList => '친구';

  @override
  String get friendsTabRequests => '요청';

  @override
  String get friendsTabAdd => '친구 추가';

  @override
  String get friendsTabRank => '순위';

  @override
  String get friendsEmpty => '아직 친구가 없어요. 친구 추가 탭에서 닉네임으로 찾아보세요.';

  @override
  String get friendsGiftSend => '🎁 선물 보내기';

  @override
  String get friendsGiftSentToday => '오늘 보냄';

  @override
  String friendsGiftSentSnack(String xu) {
    return '선물 전송! +$xu 코인을 받았어요';
  }

  @override
  String friendsGiftWaiting(int n) {
    return '친구가 보낸 선물 $n개가 기다려요';
  }

  @override
  String get friendsGiftClaim => '받기';

  @override
  String friendsGiftClaimedSnack(int n, String xu) {
    return '선물 $n개 수령: +$xu 코인';
  }

  @override
  String get friendsRemove => '친구 삭제';

  @override
  String friendsRemoveConfirm(String name) {
    return '$name님을 친구에서 삭제할까요?';
  }

  @override
  String get friendsRequestsEmpty => '요청이 없어요.';

  @override
  String get friendsAccept => '수락';

  @override
  String get friendsDecline => '거절';

  @override
  String friendsAccepted(String name) {
    return '$name님과 친구가 되었어요';
  }

  @override
  String get friendsSearchHint => '정확한 닉네임을 입력하세요';

  @override
  String get friendsSearchButton => '검색';

  @override
  String get friendsSearchEmpty =>
      '해당 닉네임을 찾을 수 없어요. 닉네임이 정확히 같아야 하고(대소문자 구분 없음) 이메일을 연동한 플레이어여야 해요.';

  @override
  String get friendsAddButton => '친구 추가';

  @override
  String get friendsRequestSent => '요청을 보냈어요';

  @override
  String get friendsAlready => '이미 친구예요';

  @override
  String friendsStage(int n) {
    return '$n단계';
  }

  @override
  String get friendsErrLimit => '친구 목록 또는 요청이 가득 찼어요 (친구 최대 50명, 대기 요청 30개).';

  @override
  String get friendsErrNotFound => '플레이어를 찾을 수 없어요.';

  @override
  String get friendsErrAlreadySent => '오늘은 이미 이 친구에게 선물을 보냈어요.';

  @override
  String get friendsErrNetwork => '연결할 수 없어요. 잠시 후 다시 시도하세요.';

  @override
  String get friendsRetry => '다시 시도';

  @override
  String get friendsRankIncome => '수입';

  @override
  String get friendsRankSeason => '시즌 패스';

  @override
  String get friendsRankOrders => '주문 제조';

  @override
  String get friendsRankMe => '(나)';

  @override
  String get friendsRankEmpty => '친구를 추가해 겨뤄 보세요.';

  @override
  String friendShopTitle(String name) {
    return '$name의 가게';
  }

  @override
  String get friendShopDisplay => '전시 중';

  @override
  String get friendShopDisplayEmpty => '아직 전시한 아이템이 없어요.';

  @override
  String get friendShopDecor => '가게 꾸미기';

  @override
  String get friendShopCollection => '컬렉션';

  @override
  String get friendShopProfile => '프로필';

  @override
  String get worldBossTitle => '월드 보스';

  @override
  String get worldBossHow =>
      '주간 보스는 일요일(UTC)에만 나타나지만 보상이 아주 커요. 그날의 터치, 오프라인 시간, 레시피 점수가 모두 피해가 돼요. 체력 20%를 깰 때마다 모두에게 보상(💎 + 코인)이 열리고, 처치하면 액세서리 상자를 받아요!';

  @override
  String worldBossHp(String cur, String max) {
    return '$cur / $max 체력';
  }

  @override
  String worldBossMine(String dmg) {
    return '내 피해: $dmg';
  }

  @override
  String worldBossRank(int rank) {
    return '#$rank위';
  }

  @override
  String worldBossPlayers(int n) {
    return '$n명 참전 중';
  }

  @override
  String worldBossEndsIn(String time) {
    return '보스는 $time 후 떠나요';
  }

  @override
  String worldBossOpensIn(String time) {
    return '보스는 $time 후 나타나요(일요일)';
  }

  @override
  String get worldBossGuideTitle => '안내';

  @override
  String get worldBossGuideClose => '닫기';

  @override
  String get worldBossTabRewards => '보상';

  @override
  String worldBossGuideSources(
    int tap,
    int off,
    int rec,
    int ad,
    int adMax,
    int auto,
  ) {
    return '피해 획득처:\n👆 보스 또는 컵 터치: 터치당 $tap\n💤 오프라인 시간: $off초당 피해 1\n📖 레시피 점수: 점당 $rec\n📺 광고 시청: +$ad (하루 최대 $adMax회)\n⚡ 자동 공격: 시간당 +$auto';
  }

  @override
  String worldBossGuideRules(int n) {
    return '보상을 받으려면 최소 $n 피해가 필요해요. 모든 공격은 일일 보스와 주간 보스에 함께 적용되며, 주간 보스는 일요일(UTC)에만 열리고 일일 보스는 UTC 0시에 바뀌어요.';
  }

  @override
  String worldBossPhase(int pct) {
    return '체력 $pct% 달성';
  }

  @override
  String get worldBossClaim => '받기';

  @override
  String get worldBossClaimed => '받음';

  @override
  String get worldBossLocked => '미달성';

  @override
  String worldBossNeedDamage(int dmg) {
    return '보상을 받으려면 최소 $dmg 피해가 필요해요';
  }

  @override
  String get worldBossBoard => '최고 피해';

  @override
  String get worldBossBoardEmpty => '아직 공격한 사람이 없어요. 첫 번째가 되어 보세요!';

  @override
  String worldBossClaimedSnack(int gems) {
    return '월드 보스에서 $gems 💎 획득!';
  }

  @override
  String get worldBossHit => '공격!';

  @override
  String get worldBossDefeated => '보스를 처치했어요! 🎉';

  @override
  String get worldBossAutoTitle => '🤖 자동 공격';

  @override
  String worldBossAutoDesc(int n) {
    return '주가 끝날 때까지 매시간 자동으로 공격해요(시간당 +$n 피해). 앱을 닫아도 동작해요.';
  }

  @override
  String worldBossAutoBuy(int gems) {
    return '이번 주 켜기 · 💎 $gems';
  }

  @override
  String get worldBossAutoOn => '주가 끝날 때까지 켜짐 ✓';

  @override
  String get worldBossAutoSnack => '이번 주 자동 공격을 켰어요!';

  @override
  String get worldBossNotEnoughGems => '💎가 부족해요.';

  @override
  String worldBossAdButton(int dmg, int left, int max) {
    return '📺 광고 보고 피해 +$dmg ($left/$max)';
  }

  @override
  String worldBossAdSnack(int dmg) {
    return '보스에게 피해 +$dmg! 💥';
  }

  @override
  String get worldBossAdNone => '오늘은 광고 시청 횟수를 모두 썼어요.';

  @override
  String get worldBossDailyName => '🧟 프랑켄슈타인의 괴물';

  @override
  String get worldBossTabDay => '일일 보스';

  @override
  String get worldBossTabWeek => '주간 보스';

  @override
  String worldBossDayXu(int min) {
    return '수입 $min분';
  }

  @override
  String get worldBossDayHow =>
      '일일 보스는 더 작고 매일(UTC 0시) 바뀌어요. 가한 피해는 일일·주간 보스 모두에 적용돼요. 단계를 깨면 수입, 처치하면 💎를 받아요.';

  @override
  String worldBossDayClaimedSnack(String xu) {
    return '일일 보스에서 $xu 코인 획득!';
  }

  @override
  String get worldBossName0 => '🐺 진주 늑대';

  @override
  String get worldBossName1 => '🐺 흑당 늑대';

  @override
  String get worldBossName2 => '🐺 말차 늑대';

  @override
  String get worldBossName3 => '🐺 쓴 차 늑대';

  @override
  String get worldBossName4 => '🐺 우유 늑대';

  @override
  String get worldBossName5 => '🐺 코코넛 젤리 늑대';

  @override
  String get worldBossName6 => '🐺 고추 불 늑대';

  @override
  String get worldBossName7 => '🐺 보바 왕 늑대';

  @override
  String get branchTitle => '지점';

  @override
  String get branchIntro =>
      '세계 여러 도시에 지점을 열어 보세요. 지점은 본점 수입의 일부를 스스로 모아요(오프라인 포함 최대 8시간). 수령을 누르면 받고, 가끔 피크 타임 ×3이 터져요!';

  @override
  String get branchCollectAll => '수령';

  @override
  String branchPendingTotal(String xu) {
    return '대기 중: $xu 코인';
  }

  @override
  String branchCollected(String xu) {
    return '지점에서 $xu 코인을 수령했어요!';
  }

  @override
  String branchRush(int n) {
    return '$n개 지점에서 피크 타임 ×3! 🔥';
  }

  @override
  String get branchSetsTitle => '지점 컬렉션';

  @override
  String get branchSetsHint =>
      '한 대륙의 모든 지점을 열고 전부 최대 레벨로 올리세요(보상 2배). 단계별로 한 번씩 받을 수 있어요.';

  @override
  String get branchSetAll => '전 세계';

  @override
  String get branchSetTier1 => '모두 오픈';

  @override
  String get branchSetTier2 => '최대 레벨';

  @override
  String branchSetReward(int gems, String hours) {
    return '$gems 💎 + $hours시간 수익';
  }

  @override
  String get branchSetClaim => '받기';

  @override
  String branchSetClaimed(int gems) {
    return '$gems 💎 수령!';
  }

  @override
  String get branchManagerTitle => '지점 매니저';

  @override
  String branchManagerDesc(int mins, int hours) {
    return '플레이 중 $mins분마다 모든 지점을 자동 수거하고, 자리를 비우면 최대 $hours시간까지 보관해요.';
  }

  @override
  String branchManagerActive(int days) {
    return '계약이 약 $days일 남았어요.';
  }

  @override
  String get branchManagerNone => '고용한 매니저가 없어요.';

  @override
  String branchManagerHire(int days, int gems) {
    return '$days일 고용 · $gems 💎';
  }

  @override
  String get branchManagerFail => '💎가 부족하거나 계약이 이미 최대 30일이에요.';

  @override
  String get branchEvent0 => '축제';

  @override
  String get branchEvent1 => '단체 관광객';

  @override
  String get branchEvent2 => '스타 방문';

  @override
  String branchEventBody(String type, String hours) {
    return '$type! 수익 $hours시간분을 받으세요 (몇 시간 뒤 종료).';
  }

  @override
  String get branchEventClaim => '받기';

  @override
  String branchEventClaimed(String xu) {
    return '이벤트로 $xu 코인 획득!';
  }

  @override
  String get branchSpecTitle => '전문 분야 (최대 레벨)';

  @override
  String get branchSpecExport => '🚢 수출: 수거 +25%';

  @override
  String get branchSpecTourism => '🧳 관광: 피크 확률 +20%';

  @override
  String branchSpecRespec(int gems) {
    return '첫 선택은 무료, 변경에는 $gems 💎가 들어요.';
  }

  @override
  String get branchSpecFail => '전문 분야를 바꾸기에 💎가 부족해요.';

  @override
  String get branchSkinTitle => '지도 테마';

  @override
  String get branchSkin0 => '클래식';

  @override
  String get branchSkin1 => '겨울';

  @override
  String get branchSkin2 => '설날';

  @override
  String get branchSkin3 => '벚꽃';

  @override
  String get branchQuestTitle => '지점 퀘스트';

  @override
  String get branchQuestHint => '매일 초기화(UTC 0시). 매니저 자동 수거는 수거 퀘스트에 포함되지 않아요.';

  @override
  String branchQuest0(int n) {
    return '수익 $n회 수거';
  }

  @override
  String branchQuest1(int n) {
    return '피크 타임 $n회 달성';
  }

  @override
  String branchQuest2(int n) {
    return '지점 $n회 업그레이드';
  }

  @override
  String branchQuest3(int n) {
    return '지점 이벤트 $n회 수령';
  }

  @override
  String get branchQuestAll => '퀘스트 4개 모두 완료';

  @override
  String branchEmpireBonus(int lvl, String pct) {
    return '지점 총 레벨 $lvl → 본점 수익 +$pct% (프랜차이즈 후에도 유지)';
  }

  @override
  String prestigeBranchKept(int lvl, String pct) {
    return '✅ 지점은 그대로 유지돼요 (레벨 $lvl → 본점 수익 +$pct%).';
  }

  @override
  String branchStallsTitle(int pct) {
    return '가판대 (레벨당 수익 +$pct%)';
  }

  @override
  String get branchStall0 => '차 가판대';

  @override
  String get branchStall1 => '토핑 가판대';

  @override
  String get branchStall2 => '배달';

  @override
  String branchStallLocked(int lvl) {
    return '지점 레벨 $lvl 필요';
  }

  @override
  String get branchLbTitle => '지점 랭킹';

  @override
  String get branchLbEmpty =>
      '아직 지점 랭킹에 아무도 없어요. 첫 지점을 열고 다시 열면 등록돼요 (이메일 연동 계정 필요).';

  @override
  String branchLbRow(int lvl, int open, int total) {
    return '$lvl레벨 · $open/$total곳';
  }

  @override
  String branchRouteBtn(int n) {
    return '무역로 ($n)';
  }

  @override
  String get branchRouteTitle => '무역로';

  @override
  String branchRouteDesc(int same, int cross, int max) {
    return '열린 지점 2곳을 연결하면 둘 다 레벨당 수익 +$same% (대륙이 다르면 +$cross%, 가격 2배). 지점당 최대 $max개 노선.';
  }

  @override
  String get branchRouteNone => '아직 노선이 없어요.';

  @override
  String branchRouteLevel(int level, int max, int pct) {
    return '레벨 $level/$max · 양쪽 수익 +$pct%';
  }

  @override
  String get branchRouteNewTitle => '새 노선 열기';

  @override
  String get branchRoutePickA => '출발';

  @override
  String get branchRoutePickB => '도착';

  @override
  String branchRouteOpen(String cost) {
    return '노선 열기 · $cost 코인';
  }

  @override
  String branchRouteUpgrade(String cost) {
    return '강화 · $cost 코인';
  }

  @override
  String get branchRouteMax => '최대';

  @override
  String get branchRouteFail => '코인이 부족하거나 연결할 수 없어요.';

  @override
  String get branchNothing => '아직 수령할 게 없어요.';

  @override
  String branchLevel(int lvl, int max) {
    return '$lvl/$max레벨';
  }

  @override
  String branchRate(String pct) {
    return '초당 수입 +$pct%';
  }

  @override
  String branchPending(String xu) {
    return '대기: $xu 코인';
  }

  @override
  String get branchFull => '가득 찼어요. 낭비 전에 수령하세요!';

  @override
  String branchOpen(String cost) {
    return '개점 · $cost';
  }

  @override
  String branchUpgrade(String cost) {
    return '업그레이드 · $cost';
  }

  @override
  String branchPayback(String time) {
    return '투자 회수 ~$time';
  }

  @override
  String get branchMaxed => '최대';

  @override
  String branchNeedStage(int stage) {
    return '$stage단계 달성 시 개점';
  }

  @override
  String branchGala(String xu) {
    return '그랜드 오픈! $xu 코인 선물 🎉';
  }

  @override
  String get branchNotEnough => '코인이 부족해요.';

  @override
  String get branchCitySaigon => '사이공';

  @override
  String get branchCityHanoi => '하노이';

  @override
  String get branchCityTokyo => '도쿄';

  @override
  String get branchCitySeoul => '서울';

  @override
  String get branchCityBangkok => '방콕';

  @override
  String get branchCityParis => '파리';

  @override
  String get branchCityNewyork => '뉴욕';

  @override
  String get branchCityDubai => '두바이';

  @override
  String get branchCityDanang => '다낭';

  @override
  String get branchCitySingapore => '싱가포르';

  @override
  String get branchCityHongkong => '홍콩';

  @override
  String get branchCitySydney => '시드니';

  @override
  String get branchCityIstanbul => '이스탄불';

  @override
  String get branchCityLondon => '런던';

  @override
  String get branchCityRio => '리우데자네이루';

  @override
  String get branchCityCairo => '카이로';

  @override
  String get branchCityMoon => '달';

  @override
  String branchCount(int n, int total) {
    return '지점 $n/$total개 오픈';
  }

  @override
  String branchPerkCap(String v) {
    return '보관함 +$v시간';
  }

  @override
  String branchPerkRush(String v) {
    return '피크 타임 확률 +$v%';
  }

  @override
  String branchPerkCollect(String v) {
    return '수령 코인 +$v%';
  }

  @override
  String branchPerkDiscount(String v) {
    return '지점 가격 −$v%';
  }

  @override
  String branchPerkRate(String v) {
    return '모든 지점 수익 +$v%';
  }

  @override
  String get branchPerkMax => '최대 레벨 시';

  @override
  String get branchPerkHint =>
      '지점마다 고유한 시그니처 효과가 있고 레벨에 따라 강해지며(10레벨에서 최대) 도시끼리 합산돼요.';

  @override
  String get branchViewMap => '지도';

  @override
  String get branchViewList => '목록';

  @override
  String get branchContAsia => '아시아';

  @override
  String get branchContEurope => '유럽';

  @override
  String get branchContAfrica => '아프리카';

  @override
  String get branchContNorthAmerica => '북아메리카';

  @override
  String get branchContSouthAmerica => '남아메리카';

  @override
  String get branchContOceania => '오세아니아';

  @override
  String get raidTab => '습격';

  @override
  String raidIntro(int n) {
    return '친구 가게에 습격대를 보내세요! 결과는 가게 전투력(전시 아이템 + 단계)과 운으로 정해져요. 코인을 잃는 사람은 없어요. 이기면 큰 보상, 막히면 방어자가 보상을 받아요. 하루 $n회, 친구당 1회.';
  }

  @override
  String raidLeft(int n) {
    return '오늘 $n회 남음';
  }

  @override
  String get raidButton => '습격';

  @override
  String raidPower(int n) {
    return '가게 전투력: $n';
  }

  @override
  String raidChance(int pct) {
    return '승률 ~$pct%';
  }

  @override
  String raidWin(String xu) {
    return '습격 성공! 🎉 +$xu 코인';
  }

  @override
  String raidBlocked(String xu) {
    return '막혔어요! 🛡️ 위로 보상 +$xu 코인';
  }

  @override
  String raidLogWin(String name) {
    return '$name님이 가게 습격에 성공했어요';
  }

  @override
  String raidLogBlocked(String name) {
    return '$name님을 막아 냈어요! 🛡️';
  }

  @override
  String get raidLogEmpty => '아직 가게를 습격한 사람이 없어요.';

  @override
  String raidClaimDefense(int n) {
    return '방어 보상 받기 ($n)';
  }

  @override
  String raidDefenseSnack(String xu) {
    return '방어 보상 $xu 코인 획득!';
  }

  @override
  String get friendsErrRaidLimit => '오늘 습격 횟수를 모두 썼어요.';

  @override
  String get friendsErrRaidAlready => '오늘 이미 이 가게를 습격했어요.';

  @override
  String get seasonLbEmpty =>
      '이번 시즌 순위에 아직 아무도 없습니다. 시즌 패스 XP를 얻고 다시 열면 등록됩니다(이메일 연동 계정 필요).';

  @override
  String get playerTitleChampion => '시즌 챔피언';

  @override
  String get playerTitleChampionHint => '시즌 패스 순위 3위 이내 보상 수령';

  @override
  String get seasonRewardTitle => '지난 시즌 보상';

  @override
  String seasonRewardLine(int rank) {
    return '지난 시즌 패스 순위 #$rank위를 달성했습니다!';
  }

  @override
  String seasonRewardClaim(int gems) {
    return '$gems 💎 받기';
  }

  @override
  String seasonRewardGot(int gems) {
    return '시즌 보상 $gems 💎 획득!';
  }

  @override
  String get seasonRewardFail => '보상을 받지 못했습니다. 나중에 다시 시도하세요.';

  @override
  String get seasonItemsTitle => '시즌 패스 한정 (20단계 무료 · 30단계 프리미엄)';

  @override
  String get accessorySeasonSakura => '시즌 벚꽃';

  @override
  String get accessorySeasonPaperLantern => '시즌 종이등';

  @override
  String get accessorySeasonSunflower => '시즌 해바라기';

  @override
  String get accessorySeasonIsland => '시즌 열대섬';

  @override
  String get accessorySeasonAutumnLeaf => '시즌 가을 낙엽';

  @override
  String get accessorySeasonMoonView => '시즌 달맞이';

  @override
  String get accessorySeasonSnowflake => '시즌 눈송이';

  @override
  String get accessorySeasonMountain => '시즌 정상';

  @override
  String seasonGot(String text) {
    return '$text 획득';
  }

  @override
  String get dailyItemTitle => '오늘의 아이템';

  @override
  String get dailyItemNew => '컬렉션에 없는 아이템';

  @override
  String get dailyItemOwned => '이미 보유 — 여분을 받아요';

  @override
  String collectionSetDone(int coins) {
    return '세트 완성! 마켓 코인 $coins개를 받았어요!';
  }

  @override
  String marketPriceLast(int n) {
    return '최근 판매가: $n';
  }

  @override
  String marketPriceLowest(int n) {
    return '최저 등록가: $n';
  }

  @override
  String marketPriceAvg(int n) {
    return '7일 평균: $n';
  }

  @override
  String get marketWishAdd => '위시리스트에 추가';

  @override
  String get marketWishRemove => '위시리스트에서 제거';

  @override
  String marketWishFull(int max) {
    return '위시리스트가 가득 찼어요 (최대 $max개)';
  }

  @override
  String marketFeeFreeNote(int proceeds) {
    return '주말에는 무료: 마켓 코인 $proceeds개를 전액 받아요';
  }

  @override
  String get marketWeekendBanner => '🎉 주말: 마켓 수수료 0% & 희귀 액세서리 드롭 확률 UP!';

  @override
  String collectionPeekTitle(String name) {
    return '$name님의 컬렉션';
  }

  @override
  String get collectionPeekError => '컬렉션을 불러오지 못했어요 — 나중에 다시 시도해 주세요.';

  @override
  String get collectionShareTooltip => '컬렉션 자랑하기';

  @override
  String collectionShareText(int owned, int total, String items) {
    return '보바 엠파이어에서 액세서리 $owned/$total개를 모았어요! $items';
  }

  @override
  String get collectionShareCopied => '복사했어요 — 채팅에 붙여넣어 자랑해 보세요!';

  @override
  String get collectionCardTitle => '컬렉션 카드';

  @override
  String get collectionShareImage => '이미지 공유';

  @override
  String get collectionShareCopy => '텍스트 복사';

  @override
  String get collectionShareFailed => '공유하지 못했어요 — 텍스트를 복사해 보세요.';

  @override
  String whatsNewTitle(String version) {
    return '$version 새로운 기능';
  }

  @override
  String get whatsNewTodo => '👉 홈 화면이 지금 하면 가장 좋은 일을 알려 주고, 탭 한 번으로 이동해요';

  @override
  String get whatsNewStage4 => '⭐ 4단계 비용이 5분의 1로 줄고, 프랜차이즈할 때가 되면 알려 드려요';

  @override
  String get whatsNewFestivals =>
      '🎉 한정 액세서리 12종과 함께 새 축제 3개가 찾아와요: 송끄란, 버블티의 날, 여름 축제';

  @override
  String get whatsNewLater => '나중에';

  @override
  String get whatsNewOpen => '해보기';

  @override
  String marketWallet(int n) {
    return '마켓 코인 $n개';
  }

  @override
  String get marketError => '마켓을 불러오지 못했어요. 나중에 다시 시도해 주세요.';

  @override
  String get marketEmptyBrowse => '아직 등록된 물건이 없어요.';

  @override
  String get marketBuyButton => '구매';

  @override
  String get marketBoughtToast => '구매 완료!';

  @override
  String marketConfirmBuy(int price) {
    return '마켓 코인 $price개로 구매할까요?';
  }

  @override
  String marketPriceTag(int price) {
    return '마켓 코인 $price개';
  }

  @override
  String get marketMyListingsHeader => '내 등록 목록';

  @override
  String get marketEmptyMine => '아직 등록한 물건이 없어요.';

  @override
  String marketExpiresIn(String t) {
    return '$t 후 만료';
  }

  @override
  String marketListExpiryNote(int days) {
    return '등록은 최대 $days일 유지돼요. 만료되면 아이템이 보관함으로 돌아와요.';
  }

  @override
  String marketExpiredToast(int n) {
    return '만료된 등록 $n개가 보관함으로 돌아왔어요.';
  }

  @override
  String get swapTab => '교환';

  @override
  String get swapCreate => '제안 만들기';

  @override
  String get swapCreateOk => '제안 올리기';

  @override
  String swapIntro(int days) {
    return '다른 플레이어와 아이템을 맞교환해요. 마켓 코인이 필요 없어요. 내 아이템은 누군가 받을 때까지 보관되고 (최대 $days일), 만료되면 보관함으로 돌아와요.';
  }

  @override
  String get swapEmpty => '아직 교환 제안이 없어요. 첫 제안을 만들어 보세요!';

  @override
  String get swapMine => '내 교환 제안';

  @override
  String get swapMineEmpty => '올린 제안이 없어요.';

  @override
  String get swapGive => '줄 것';

  @override
  String get swapWant => '원하는 것';

  @override
  String get swapAccept => '교환';

  @override
  String get swapNeedItem => '필요한 아이템 없음';

  @override
  String get swapCancel => '취소';

  @override
  String get swapPickGive => '줄 아이템 고르기';

  @override
  String get swapPickWant => '원하는 아이템 고르기';

  @override
  String get swapPickSearch => '이름으로 검색';

  @override
  String get swapPickNone => '아이템이 없어요.';

  @override
  String swapMaxNote(int n) {
    return '동시에 최대 $n개까지 올릴 수 있어요.';
  }

  @override
  String get swapConfirmTitle => '교환 확인';

  @override
  String swapConfirmBody(String give, String want) {
    return '$give을(를) 받고 $want을(를) 줄까요?';
  }

  @override
  String get swapCreatedToast => '교환 제안을 올렸어요!';

  @override
  String swapDoneToast(String name) {
    return '교환 완료! $name을(를) 받았어요.';
  }

  @override
  String get swapCancelledToast => '제안을 취소했고 아이템이 보관함으로 돌아왔어요.';

  @override
  String swapCollectedToast(int n) {
    return '교환 아이템 $n개가 보관함으로 돌아왔어요.';
  }

  @override
  String get swapErrNotOwned => '이 아이템이 없어요 (마켓을 다시 열어 동기화해 보세요).';

  @override
  String get swapErrNotOwnedWant => '상대가 원하는 아이템이 없어요.';

  @override
  String swapErrTooMany(int n) {
    return '열린 제안이 너무 많아요 (최대 $n개).';
  }

  @override
  String get swapErrNotOpen => '이 제안은 방금 수락되었거나 취소되었어요. 목록을 갱신했어요.';

  @override
  String get swapErrOwn => '내 제안은 직접 수락할 수 없어요.';

  @override
  String get swapErrInvalid => '올바르지 않은 제안이에요.';

  @override
  String get swapErrNetwork => '연결할 수 없어요. 잠시 후 다시 시도해 주세요.';

  @override
  String get marketCancelButton => '등록 취소';

  @override
  String get marketCancelledToast => '등록을 취소했어요.';

  @override
  String marketExtendButton(int days) {
    return '$days일 연장 (광고 시청)';
  }

  @override
  String get marketExtendedToast => '등록 기간을 연장했어요.';

  @override
  String essenceEarned(int n) {
    return '+$n 🧪 정수';
  }

  @override
  String get masteryTitle => '숙련';

  @override
  String masteryEssence(int n) {
    return '🧪 정수 $n';
  }

  @override
  String get masteryHint =>
      '미니게임에서 정수를 모아 숙련을 올리면 단계별 수입이 늘어납니다. 프랜차이즈 후에도 유지됩니다.';

  @override
  String masteryBonus(String pct) {
    return '수입 +$pct%';
  }

  @override
  String masteryBuy(int cost) {
    return '강화 · $cost 🧪';
  }

  @override
  String get masteryMaxed => '최대';

  @override
  String get guildDungeonTitle => '길드 던전';

  @override
  String guildDungeonCardSub(int cleared) {
    return '$cleared/3 단계 클리어';
  }

  @override
  String guildDungeonStage(int n) {
    return '$n/3 단계';
  }

  @override
  String get guildDungeonBarTap => '터치';

  @override
  String get guildDungeonBarOff => '야간 경비';

  @override
  String get guildDungeonBarRec => '레시피';

  @override
  String get guildDungeonRoleTap => '터치 담당';

  @override
  String get guildDungeonRoleOff => '야간 경비병';

  @override
  String get guildDungeonRoleRec => '요리사';

  @override
  String get guildDungeonRoleHeader => '이번 주 역할';

  @override
  String get guildDungeonRoleHint =>
      '자기 역할의 기여는 ×1.5로 계산돼요. 역할은 주 1회 바꿀 수 있어요.';

  @override
  String get guildDungeonRoleLockedNote => '이번 주 역할 변경을 이미 사용했어요.';

  @override
  String get guildDungeonNoRole => '아직 역할이 없어요 — 고르면 ×1.5!';

  @override
  String get guildDungeonHint =>
      '세 게이지가 모두 차야 단계를 클리어해요. 한 게이지가 넘쳐도 다른 게이지를 채우지 않아요.';

  @override
  String guildDungeonHours(String n) {
    return '$n시간';
  }

  @override
  String get guildDungeonCleared => '클리어';

  @override
  String guildDungeonClaim(int coins) {
    return '수령 · 길드 코인 $coins';
  }

  @override
  String guildDungeonClaimFinal(int coins, int gems) {
    return '수령 · 길드 코인 $coins + 💎 $gems + 상자';
  }

  @override
  String get guildDungeonClaimed => '수령 완료';

  @override
  String get guildDungeonNeedMin => '보상을 받으려면 조금이라도 기여하세요 (터치, 오프라인, 레시피).';

  @override
  String guildDungeonClaimedSnack(int coins, int gems) {
    return '단계 보상: 길드 코인 +$coins, 💎 +$gems';
  }

  @override
  String guildDungeonClaimedSnackChest(int coins, int gems, String item) {
    return '단계 보상: 길드 코인 +$coins, 💎 +$gems, $item';
  }

  @override
  String get guildDungeonBoard => '길드원 기여도';

  @override
  String get guildDungeonErrLocked => '길드가 아직 이 단계를 클리어하지 못했어요.';

  @override
  String get guildDungeonErrRoleLocked => '이번 주에는 이미 역할을 한 번 바꿨어요.';

  @override
  String get guildDungeonNudgeTooltip => '채팅으로 알리기';

  @override
  String guildDungeonNudge(String bar) {
    return '$bar 게이지가 부족해요, 도와주세요!';
  }

  @override
  String get refineTooltip => '정련';

  @override
  String get refineButton => '정련';

  @override
  String refineLevelLabel(int level, int max) {
    return '$level/$max레벨';
  }

  @override
  String refinePoints(String from, String to) {
    return '장착 점수: $from → $to';
  }

  @override
  String refineCostSpares(int have, int need) {
    return '이 아이템의 여분: $have/$need';
  }

  @override
  String refineCostEssence(int have, int need) {
    return '🧪 정수: $have/$need';
  }

  @override
  String get refineMaxed => '최대 레벨 달성';

  @override
  String refineDone(int level) {
    return '$level레벨로 정련 완료';
  }

  @override
  String get refineNote =>
      '레벨마다 장착 점수가 25% 늘어나지만 계열 상한은 오르지 않아요. 판매·교환 시 레벨은 넘어가지 않아요.';

  @override
  String get refineErrSpares => '이 아이템의 여분이 부족해요.';

  @override
  String get refineErrEssence => '정수가 부족해요.';

  @override
  String get loadoutTitle => '장비 세트';

  @override
  String get loadoutHint =>
      '계열마다 효과가 하나씩 있어요: 🔥 탭 · ✨ 수입 · 🌿 오프라인 · 💎 업그레이드 비용. 같은 계열을 여러 개 착용하면 콤보!';

  @override
  String get loadoutEmpty => '아직 효과가 없어요. 컬렉션에서 아이템을 눌러 착용해 보세요.';

  @override
  String loadoutBuffTap(String pct) {
    return '🔥 탭 +$pct%';
  }

  @override
  String loadoutBuffIncome(String pct) {
    return '✨ 수입 +$pct%';
  }

  @override
  String loadoutBuffOffline(String pct) {
    return '🌿 오프라인 +$pct%';
  }

  @override
  String loadoutBuffDiscount(String pct) {
    return '💎 업그레이드 비용 −$pct%';
  }

  @override
  String loadoutComboSuffix(String mult) {
    return ' · 콤보 ×$mult';
  }

  @override
  String loadoutLockNote(int minutes) {
    return '🔒 교체 잠금: $minutes분 남음';
  }

  @override
  String get loadoutLockedTitle => '장비가 잠겨 있어요';

  @override
  String loadoutLockedBody(int minutes) {
    return '방금 장비를 바꿨어요. 해제/교체까지 $minutes분 남았어요(빈 칸 채우기는 언제나 가능). 지금 잠금을 풀까요?';
  }

  @override
  String get loadoutUnlockAd => '광고 보고 잠금 해제';

  @override
  String get loadoutUnlockFree => '잠금 해제';

  @override
  String get loadoutUnlockedToast => '잠금 해제! 마음껏 바꾸세요.';

  @override
  String loadoutRemoveTitle(String name) {
    return '$name을(를) 해제할까요?';
  }

  @override
  String loadoutRemoveBody(int minutes) {
    return '해제하면 $minutes분 동안 다른 아이템을 해제/교체할 수 없어요(빈 칸 채우기는 가능).';
  }

  @override
  String get loadoutRemoveConfirm => '해제';

  @override
  String get loadoutFamilyTap => '열정 · 탭 가치 증가';

  @override
  String get loadoutFamilyIncome => '반짝임 · 자동 수입 증가';

  @override
  String get loadoutFamilyOffline => '평온 · 오프라인 수입 증가';

  @override
  String get loadoutFamilyDiscount => '세련 · 업그레이드 할인';

  @override
  String get marketSellableHeader => '판매 가능한 액세서리';

  @override
  String get marketEmptySellable => '아직 판매할 액세서리가 없어요.';

  @override
  String get marketListedToast => '등록 완료!';

  @override
  String get marketListButton => '판매 등록';

  @override
  String get marketPriceLabel => '가격 (마켓 코인)';

  @override
  String marketListFeeNote(int proceeds, int fee) {
    return '수수료 1%(−$fee)를 제외하고 마켓 코인 $proceeds개를 받아요';
  }

  @override
  String get marketConvertButton => '변환';

  @override
  String get marketConvertTitle => '마켓 코인으로 변환';

  @override
  String get marketConvertAmountLabel => '필요한 마켓 코인';

  @override
  String marketConvertCostGems(String cost) {
    return '비용: $cost 💎';
  }

  @override
  String marketConvertCostMoney(String cost) {
    return '비용: $cost 💰';
  }

  @override
  String get marketConvertSuccessToast => '변환 완료!';

  @override
  String get marketConvertFailToast => '변환에 실패했어요 — 잔액이 부족하거나 네트워크 오류예요.';

  @override
  String get storySpeedrunEmpty => '아직 스토리를 완료한 사람이 없어요 — 첫 번째가 되어 보세요!';

  @override
  String get arenaLeaderboardMenuTitle => 'PK 리더보드';

  @override
  String get arenaLeaderboardTitle => 'PK 리더보드';

  @override
  String get arenaLeaderboardNotPlayedYet =>
      '아직 아레나 경기를 하지 않았어요 — 한 번 이기면 여기에 표시돼요.';

  @override
  String arenaLeaderboardRecord(int wins, int losses) {
    return '$wins승 - $losses패';
  }

  @override
  String get ascensionTitle => '승천';

  @override
  String get ascensionOpen => '승천 ⏳';

  @override
  String get ascensionIntro =>
      '모든 별과 별 상점 혜택을 ⏳ 승천 포인트로 바꿔 더 강력한 영구 혜택을 얻어요. 처음부터 다시 시작해요.';

  @override
  String ascensionProgress(int percent) {
    return '해금까지 진행도: $percent%';
  }

  @override
  String get ascensionPointsNow => '보유 포인트';

  @override
  String get ascensionPointsGain => '승천 시 획득';

  @override
  String ascensionPointsValue(int points) {
    return '$points ⏳';
  }

  @override
  String get ascensionWarning =>
      '⚠️ 별, 별 상점 혜택 전부, 코인, 업그레이드 레벨, 단계가 초기화돼요. 💎, 업적, 스토리는 유지돼요. 리더보드 별은 0이 돼요 (누적 수입 기준 순위는 그대로).';

  @override
  String ascensionConfirm(int points) {
    return '승천 (+$points ⏳)';
  }

  @override
  String get ascensionNotEnough => '아직 이용할 수 없어요';

  @override
  String ascensionSuccess(int points) {
    return '새로운 시대가 시작돼요! +$points ⏳';
  }

  @override
  String get ascensionShopTitle => '승천 혜택 ⏳';

  @override
  String ascensionShopSpendable(int points) {
    return '사용 가능한 ⏳ $points';
  }

  @override
  String ascensionCost(int cost) {
    return '$cost ⏳';
  }

  @override
  String get ascensionMaxed => '최대';

  @override
  String get ascensionIncomeName => '동력원';

  @override
  String ascensionIncomeDesc(int percent) {
    return '레벨당 수입 +$percent%';
  }

  @override
  String get ascensionStarBonusName => '빛나는 별';

  @override
  String ascensionStarBonusDesc(int percent) {
    return '레벨당 별 1개의 효과 +$percent%';
  }

  @override
  String get ascensionStarGainName => '풍성한 별';

  @override
  String ascensionStarGainDesc(int percent) {
    return '레벨당 별 획득률 +$percent%';
  }

  @override
  String get achAscend => '처음으로 승천하기';

  @override
  String get dailyQuestsTitle => '일일 퀘스트';

  @override
  String get dailyQuestsChip => '퀘스트';

  @override
  String get chHeader => '🔥 도전 과제 (어려움 — 큰 보상)';

  @override
  String chCat(int n) {
    return '황금 비 고양이 $n마리 잡기';
  }

  @override
  String chVip(int n) {
    return 'VIP 손님 $n명 응대';
  }

  @override
  String get chBonusLabel => '도전 과제 2개 모두 완료';

  @override
  String get lbrTitle => '주간 TOP 보상';

  @override
  String lbrIntro(int first, int second, int third) {
    return '매주 누적 순위(수입, 진주 낙하, 수집, VIP, 레시피 마스터, 주문대로 만들기) 각각의 TOP 3가 $first / $second / $third 💎를 받아요. 순위는 주 초(월요일, UTC)에 확정되고 보상은 한 주 더 받을 수 있어요.';
  }

  @override
  String get lbrEmpty => '아직 보상이 없어요 — 순위 TOP 3에 올라보세요!';

  @override
  String lbrRow(String board, String week) {
    return '$board · $week 주';
  }

  @override
  String lbrClaim(int n) {
    return '$n 💎 받기';
  }

  @override
  String lbrGot(int n) {
    return '주간 TOP 보상 $n 💎를 받았어요!';
  }

  @override
  String get lbrErrGone => '이 보상은 만료되었거나 더는 받을 수 없어요.';

  @override
  String get lbrBoardIncome => '수입';

  @override
  String get lbrBoardPearls => '진주 낙하';

  @override
  String get lbrBoardCollection => '수집';

  @override
  String get lbrBoardVip => 'VIP';

  @override
  String get dailyQuestsBonusLabel => '퀘스트 3개 모두 완료';

  @override
  String dailyQuestsResetsIn(Object time) {
    return '$time 후 새 퀘스트';
  }

  @override
  String get dailyQuestClaimed => '수령 완료';

  @override
  String dqTap(int n) {
    return '컵을 $n번 탭하기';
  }

  @override
  String dqBuy(int n) {
    return '업그레이드 $n개 구매';
  }

  @override
  String dqEarn(Object amount) {
    return '코인 $amount 벌기';
  }

  @override
  String get dqCat => '황금 고양이 잡기';

  @override
  String get dqVip => 'VIP 손님 응대하기';

  @override
  String get dqSpin => '럭키 룰렛 돌리기';

  @override
  String get weeklyQuestsTitle => '주간 퀘스트';

  @override
  String get weeklyQuestsOpen => '주간 퀘스트 🗓️';

  @override
  String wqPrestige(int n) {
    return '프레스티지 $n회';
  }

  @override
  String wqM3Win(int n) {
    return '떨어지는 진주 $n판 승리';
  }

  @override
  String wqTrade(int n) {
    return '마켓 거래 $n회 (등록 또는 구매)';
  }

  @override
  String wqDailyDone(int n) {
    return '일일 퀘스트 보상 $n개 수령';
  }

  @override
  String wqSpin(int n) {
    return '룰렛 $n회 돌리기';
  }

  @override
  String wqBuy(int n) {
    return '업그레이드 $n회 구매';
  }

  @override
  String get weeklyChestLabel => '주간 상자: 3개 모두 완료 → 레어 이상 액세서리 +1';

  @override
  String get monthlyTitle => '월간 도전';

  @override
  String mcTap(int target) {
    return '컵을 $target번 탭하세요';
  }

  @override
  String mcBuy(int target) {
    return '업그레이드 $target번 구매';
  }

  @override
  String mcCollect(int target) {
    return '액세서리 $target개 더 모으기';
  }

  @override
  String get monthlyChestLabel => '월간 상자: 3개 모두 완료 → 에픽 이상 액세서리 +1';

  @override
  String weeklyResetsIn(String time) {
    return '$time 후 초기화';
  }

  @override
  String get notifyOfflineFullTitle => '코인 창고가 가득 찼어요! 🧋';

  @override
  String get notifyOfflineFullBody => '가게에 코인이 더 쌓이지 않아요 — 와서 받고 새 근무를 시작하세요.';

  @override
  String get notifyDailyTitle => '새로운 하루, 새로운 퀘스트 📋';

  @override
  String get notifyDailyBody => '일일 출석, 무료 룰렛, 퀘스트 3개가 기다리고 있어요.';

  @override
  String get notifyD3Title => '가게가 당신을 기다려요 🧋';

  @override
  String get notifyD3Body => '3일이 지났어요 — 코인 창고는 진작 가득 찼어요. 와서 받아 가세요.';

  @override
  String notifyD3GiftBody(int gems) {
    return '돌아오면 +$gems 💎 환영 선물이 기다려요 — 코인과 함께 받아 가세요.';
  }

  @override
  String notifyD7GiftBody(int gems) {
    return '+$gems 💎 환영 선물, 승천, 새로운 콘텐츠가 기다리고 있어요.';
  }

  @override
  String get notifyD7Title => '벌써 일주일이에요! 🧋';

  @override
  String get notifyD7Body => '승천, 떨어지는 펄 등 새로운 콘텐츠가 기다리고 있어요.';

  @override
  String eventBannerLabel(String mult, String timeLeft) {
    return '🎉 이벤트: 수입 ×$mult! $timeLeft 남음';
  }

  @override
  String get navMatch3 => '게임';

  @override
  String get m3Title => '떨어지는 펄';

  @override
  String m3Level(int n) {
    return '$n단계';
  }

  @override
  String get m3Locked => '잠김';

  @override
  String m3MovesLeft(int n) {
    return '$n번 남음';
  }

  @override
  String get m3Score => '점수';

  @override
  String get m3Win => '단계 클리어!';

  @override
  String get m3Lose => '목표 미달성';

  @override
  String get m3Retry => '다시 도전';

  @override
  String get m3Next => '다음 단계';

  @override
  String get m3Back => '단계 목록';

  @override
  String get m3Reward => '보상';

  @override
  String get m3NoReward => '이 단계의 보상은 이미 받았어요';

  @override
  String get m3LeaveTitle => '이 게임을 나갈까요?';

  @override
  String get m3LeaveBody => '앱을 종료하기 전까지 진행 중인 게임이 유지됩니다.';

  @override
  String get m3LeaveStay => '계속하기';

  @override
  String get m3LeaveConfirm => '나가기';

  @override
  String get accessoryHowToTitle => '수집 가이드';

  @override
  String get accessoryHowToButton => '가이드';

  @override
  String get accessoryHtp1 =>
      '🎯 목표: 모든 아이템을 모으세요. 컵 주위에 착용한 아이템은 계열에 따라 작은 효과를 줘요(🔥 탭 · ✨ 수입 · 🌿 오프라인 · 💎 업그레이드 비용). 같은 계열을 여러 개 착용하면 콤보! 해제/교체에는 대기 시간이 있고, 광고를 보면 바로 풀 수 있어요. 자랑하고 컬렉션 순위를 올려 보세요.';

  @override
  String get accessoryHtp2 =>
      '🎁 얻는 방법: 일일 퀘스트 3개 완료 · 떨어지는 진주 이정표 레벨(10/30/60) 클리어 · 기본 룰렛의 상자 칸 · 승천할 때마다 · 💎로 액세서리 팩 구매.';

  @override
  String get accessoryHtp3 =>
      '🎰 액세서리 룰렛: 1회마다 광고 1번 시청 또는 💎가 필요해요. 광고 회전은 하루 횟수 제한이 있어요.';

  @override
  String get accessoryHtp4 =>
      '✨ 희귀도: 일반 → 희귀 → 영웅 → 전설. 주말과 기념일에는 영웅/전설 확률이 올라가고, 희귀/영웅 팩은 최소 희귀도를 보장하며, 기념일에는 한정 아이템이 든 축제 팩이 열려요.';

  @override
  String accessoryHtp5(int gems) {
    return '♻️ 중복으로 나오면 $gems 💎와 시장에서 팔 수 있는 여분 1개를 받아요.';
  }

  @override
  String get accessoryHtp6 =>
      '🏬 시장: 여분을 팔아 시장 코인을 얻고, 부족한 아이템은 다른 플레이어에게서 사세요(수수료 1%). 시장 코인은 코인이나 💎로 충전하며 되돌릴 수 없어요.';

  @override
  String get accessoryHtp7 =>
      '🏅 컬렉션 이정표(10/25/40/50/80/100/120/140/160개)는 시장 코인을 줘요. 원하는 아이템은 위시리스트에 담고, 순위는 서로 다른 아이템 수로 계산해요.';

  @override
  String get accessoryHtp8 => '👆 보유한 아이템을 탭하면 메인 화면의 컵 주위에 장식돼요.';

  @override
  String m3AdMoves(int n) {
    return '광고 시청: $n번 추가';
  }

  @override
  String get m3KeepPlaying => '계속 플레이';

  @override
  String get m3Pause => '잠시 쉬기';

  @override
  String get m3GoalReached => '목표 달성!';

  @override
  String m3NeedScore(String n, int star) {
    return '$star★까지 $n점 더';
  }

  @override
  String m3NeedCollect(int n, String icon, int star) {
    return '$star★까지 $icon $n개 더';
  }

  @override
  String get m3HowToTitle => '떨어지는 펄 플레이 방법';

  @override
  String get m3HtpSwap =>
      '🔄 인접한 두 타일을 바꿔서 (하나를 탭한 뒤 다른 하나를 탭하거나 스와이프) 같은 종류 3개 이상을 한 줄로 맞춰요. 줄이 만들어지지 않는 교환은 인정되지 않아요.';

  @override
  String get m3HtpGoal =>
      '🎯 단계마다 목표가 하나 있어요: 점수에 도달하거나 한 종류의 타일을 충분히 모으기. 목표는 위쪽 바에 표시돼요.';

  @override
  String get m3HtpMoves =>
      '👣 이동 횟수는 제한되어 있어요. 다 쓰면 단계가 끝나니, 더 많은 타일을 지우는 교환을 우선하세요.';

  @override
  String get m3HtpChain =>
      '⛓️ 지워진 타일 위의 타일이 떨어지고, 새 줄이 만들어지면 연쇄가 일어나요 — 뒤로 갈수록 점수가 훨씬 커요.';

  @override
  String get m3HtpSpecial =>
      '💥 4개를 맞추면 십자 폭탄(가로줄과 세로줄 전체 삭제)이 생겨요. 5개 이상을 맞추면 컬러 폭탄 🌈(해당 종류 타일 전부 삭제)이 생겨요. 일반 타일처럼 맞춰서 터뜨리세요.';

  @override
  String get m3HtpStars =>
      '⭐ 바의 별 세 개는 세 단계예요. 첫 번째에 도달하면 클리어이고, \"계속 플레이\"를 누르면 남은 이동 횟수로 더 많은 별에 도전할 수 있어요.';

  @override
  String get m3HtpReward =>
      '🎁 보상은 각 별 단계에 처음 도달할 때만 지급돼요. 연습으로 다시 플레이해도 추가 보상은 없어요.';

  @override
  String get m3LbTitle => '떨어지는 펄 순위';

  @override
  String m3LbStars(int n) {
    return '$n ⭐';
  }

  @override
  String get m3LbEmpty => '아직 순위에 아무도 없어요. 몇 단계를 클리어하면 1위는 당신이에요!';

  @override
  String get m3LbNoStars => '아직 별이 없어요 — 한 단계를 클리어하면 순위에 올라요.';

  @override
  String m3LbLevels(int n) {
    return '$n단계';
  }

  @override
  String get m3LbError => '순위를 불러오지 못했어요. 나중에 다시 시도해 주세요.';

  @override
  String eventBanner(String name) {
    return '🎉 $name 이벤트';
  }

  @override
  String eventTitle(String name) {
    return '$name 이벤트';
  }

  @override
  String eventEndsIn(String time) {
    return '$time 후 종료';
  }

  @override
  String eventPoints(int n) {
    return '이벤트 포인트: $n';
  }

  @override
  String get eventRedeemHint =>
      '퀘스트를 완료해 포인트를 모으고 한정 아이템을 무료로 교환하세요. 포인트로 전체 세트는 못 얻으니 마음에 드는 것을 고르세요!';

  @override
  String eventRedeemCost(int cost) {
    return '$cost점';
  }

  @override
  String get eventLbTitle => '이벤트 랭킹';

  @override
  String get eventLbEmpty => '아직 아무도 없어요. 몇 번만 탭하면 1등!';

  @override
  String get eventLbNoScore => '아직 점수가 없어요. 컵을 탭하고, 고양이를 잡고, VIP를 응대해 보세요.';

  @override
  String eventLbMyScore(int n) {
    return '내 점수: $n';
  }

  @override
  String eventLbScore(int n) {
    return '$n점';
  }

  @override
  String eventBuff(String mult) {
    return '이벤트 기간 동안 수익 ×$mult';
  }

  @override
  String get guildTitle => '길드';

  @override
  String get communityTitle => '커뮤니티';

  @override
  String get decorTitle => '가게 꾸미기';

  @override
  String get decorHint =>
      '칸을 눌러 배치하거나 구매하세요. 아이템당 수익 +0.5%, 같은 테마 3개 +2%, 5개 +6%.';

  @override
  String get decorBonus => '꾸미기 수익';

  @override
  String get decorTheme0 => '레트로';

  @override
  String get decorTheme1 => '젠';

  @override
  String get decorTheme2 => '열대';

  @override
  String get decorTheme3 => '네온';

  @override
  String get decorSlotSign => '간판';

  @override
  String get decorSlotWall => '벽 장식';

  @override
  String get decorSlotCounter => '카운터';

  @override
  String get decorSlotFloor => '바닥';

  @override
  String get decorPlace => '배치';

  @override
  String get decorRemove => '제거';

  @override
  String get vipPerksTitle => 'VIP 혜택';

  @override
  String get vipPerksOpen => 'VIP 단계별 혜택 보기';

  @override
  String vipPerksNext(String exp, String name) {
    return '$name까지 $exp EXP 남음';
  }

  @override
  String get vipPerksMax => '최고 VIP 단계에 도달했습니다 👑';

  @override
  String get vipPerksUnlocks => '해금';

  @override
  String get vipPerksTitleTag => '순위표 칭호';

  @override
  String get statsTitle => '내 통계';

  @override
  String get statsOpen => '통계 & 자랑 이미지';

  @override
  String get statsDays => '플레이 일수';

  @override
  String get statsLifetime => '총 획득 코인';

  @override
  String get statsTaps => '터치 횟수';

  @override
  String get statsBuys => '구매한 업그레이드';

  @override
  String get statsAscensions => '승천 횟수';

  @override
  String get statsChapter => '스토리 챕터';

  @override
  String get statsItems => '수집한 액세서리';

  @override
  String get statsVip => 'VIP 단계';

  @override
  String get statsBestStreak => '최장 레시피 연속 기록';

  @override
  String statsShareText(int days, String lifetime) {
    return 'Boba Empire를 $days일 플레이하고 총 $lifetime 코인을 벌었어요! 🧋';
  }

  @override
  String get legacyTitle => '유산';

  @override
  String get legacyLocked => '4번째 승천 후 해금';

  @override
  String get legacyIncomeName => '수입 유산';

  @override
  String legacyIncomeDesc(int pct) {
    return '레벨당 수입 +$pct%, 사실상 무제한';
  }

  @override
  String get legacyTapName => '터치 유산';

  @override
  String legacyTapDesc(int pct) {
    return '레벨당 터치 코인 +$pct%';
  }

  @override
  String get deliveryTitle => '날씨 & 배달';

  @override
  String get weatherName0 => '더움';

  @override
  String get weatherName1 => '비';

  @override
  String get weatherName2 => '추움';

  @override
  String get weatherName3 => '선선함';

  @override
  String get weatherMenu0 => '아이스티';

  @override
  String get weatherMenu1 => '따뜻한 차';

  @override
  String get weatherMenu2 => '따뜻한 우유';

  @override
  String get weatherMenu3 => '과일차';

  @override
  String get weatherHint => '날씨에 맞는 메뉴를 고르면 더 큰 보상! (3시간마다 한 번)';

  @override
  String weatherChanges(String time) {
    return '$time 후 변경';
  }

  @override
  String get weatherPicked => '이번 시간대는 이미 선택함';

  @override
  String weatherRight(String xu) {
    return '완벽한 궁합! +$xu 🪙';
  }

  @override
  String weatherWrong(String xu) {
    return '그래도 팔렸어요, +$xu 🪙';
  }

  @override
  String get deliveryHint =>
      '배달 주문을 받으세요: 코인을 걸고 몇 시간 후 완료됩니다. 성공하면 더 많이 받고, 실패하면 건 코인을 잃습니다.';

  @override
  String deliveryTierHours(int hours) {
    return '$hours시간';
  }

  @override
  String deliveryStart(String stake) {
    return '수락 · 베팅 $stake 🪙';
  }

  @override
  String deliveryRunning(String time) {
    return '배달 중… $time 남음';
  }

  @override
  String get deliveryReady => '배달 완료! 눌러서 결과 확인';

  @override
  String deliveryWin(String xu) {
    return '배달 성공! +$xu 🪙';
  }

  @override
  String get deliveryLose => '배달 실패, 베팅 손실';

  @override
  String get regularsTitle => '단골손님';

  @override
  String get regularsIntro =>
      '단골손님이 매일 찾아옵니다. 좋아하는 음료를 대접하면 친밀도가 올라가고, 레벨마다 수입이 늘고 💎를 받습니다.';

  @override
  String get regularsVisiting => '오늘 방문';

  @override
  String get regularsServed => '대접 완료';

  @override
  String regularsWants(String drink) {
    return '좋아함: $drink';
  }

  @override
  String get regularsUnknown => '좋아하는 음료 아직 모름';

  @override
  String regularsGain(int points) {
    return '+$points 친밀도';
  }

  @override
  String get regularsFav => '취향 저격! ✨';

  @override
  String regularsLevelUp(int level) {
    return '레벨 $level! 🎉';
  }

  @override
  String regularsPick(String cost, String name) {
    return '$name에게 줄 음료 선택 · $cost 🪙';
  }

  @override
  String get regularsNoMoney => '코인이 부족합니다';

  @override
  String get myShopTitle => '내 가게';

  @override
  String get weeklyEventsTitle => '주간 이벤트';

  @override
  String get auctionTitle => '주말 경매';

  @override
  String get auctionIntro =>
      '매주 한정 아이템 1개. 금요일부터 일요일까지 💎로 입찰하며, 종료 시 최고가 입찰자가 획득합니다. 추월당하면 💎를 돌려받습니다.';

  @override
  String get auctionClosed => '아직 열리지 않음 — 금요일에 다시 오세요';

  @override
  String auctionTop(int bid) {
    return '최고가: $bid 💎';
  }

  @override
  String get auctionNoBids => '아직 입찰 없음';

  @override
  String get auctionLeadYou => '현재 1위입니다';

  @override
  String auctionLead(String nick) {
    return '1위: $nick';
  }

  @override
  String auctionBid(int gems) {
    return '입찰 · $gems 💎';
  }

  @override
  String auctionEnds(String time) {
    return '$time 후 종료';
  }

  @override
  String get auctionLow => '현재 가격보다 높아야 합니다';

  @override
  String get auctionNeedGems => '💎가 부족합니다';

  @override
  String get auctionError => '입찰하지 못했습니다. 나중에 다시 시도하세요';

  @override
  String get petTitle => '마스코트';

  @override
  String get petIntro => '마스코트를 입양하면 코인을 모아 줍니다. 돌아와서 수령하세요 (최대 2시간).';

  @override
  String petAdopt(int gems) {
    return '입양 · $gems 💎';
  }

  @override
  String petCollect(String xu) {
    return '$xu 🪙 수령';
  }

  @override
  String get staffTitle => '직원';

  @override
  String get staffRole0 => '바리스타 (단계 1-3)';

  @override
  String get staffRole1 => '믹솔로지스트 (단계 4-6)';

  @override
  String get staffRole2 => '캐셔 (단계 7-9)';

  @override
  String get staffRole3 => '교대 책임자 (단계 10-12)';

  @override
  String get staffRole4 => '슈퍼바이저 (단계 13-15)';

  @override
  String get staffRole5 => '수석 셰프 (단계 16-18)';

  @override
  String staffDesc(int pct) {
    return '담당 수입원 수입 +$pct%';
  }

  @override
  String staffHire(int gems) {
    return '고용 · $gems 💎';
  }

  @override
  String get guildIntro => '길드를 만들거나 가입해 함께 주간 목표를 달성하고 보상을 받으세요.';

  @override
  String get guildCreate => '길드 만들기';

  @override
  String get guildJoin => '가입';

  @override
  String guildMembersCount(int n, int max) {
    return '$n/$max명';
  }

  @override
  String guildWeekTotal(int n) {
    return '이번 주: $n점';
  }

  @override
  String get guildNameLabel => '길드 이름 (3-20자)';

  @override
  String get guildTagLabel => '태그 (영문/숫자 2-4자)';

  @override
  String get guildLeave => '길드 탈퇴';

  @override
  String get guildLeaveConfirm => '이 길드를 탈퇴할까요? 이번 주 내 점수는 더 이상 반영되지 않아요.';

  @override
  String get guildKick => '내보내기';

  @override
  String guildKickConfirm(String name) {
    return '$name님을 길드에서 내보낼까요?';
  }

  @override
  String get guildReport => '길드 신고';

  @override
  String get guildReportSent => '신고가 접수되었어요. 감사합니다.';

  @override
  String get guildGoalTitle => '주간 목표';

  @override
  String get guildClaim => '받기';

  @override
  String get guildHowToTitle => '길드 포인트 얻는 법';

  @override
  String guildHowTo(int n) {
    return '⭐ 길드 포인트는 이번 주 나의 활동으로 쌓여요: 컵 터치 +1, 고양이 잡기 +50, VIP 손님 응대 +50.\n🎯 모두의 포인트가 합쳐져 단계 보상이 열리고, 매주 월요일 00:00 UTC에 초기화돼요.\n🎁 단계 보상을 받으려면 개인 포인트를 ≥$n 기여해야 해요.';
  }

  @override
  String guildNeedPoints(int n) {
    return '받으려면 ≥$n점 기여 필요';
  }

  @override
  String guildYourPoints(int n) {
    return '내 기여: $n점';
  }

  @override
  String get guildOwner => '길드장';

  @override
  String get guildEmpty => '공개 길드가 아직 없어요. 첫 길드를 만들어 보세요!';

  @override
  String get guildErrNameTaken => '이미 사용 중인 길드 이름이에요.';

  @override
  String get guildErrFull => '길드 인원이 가득 찼어요.';

  @override
  String guildExpandButton(int cost, int max) {
    return '$max명으로 확장 · $cost 💎';
  }

  @override
  String guildExpandConfirm(int cost, int max) {
    return '$cost 💎로 길드를 $max명까지 확장할까요?';
  }

  @override
  String get guildExpandAction => '확장';

  @override
  String guildExpandDone(int max) {
    return '이제 길드에 최대 $max명이 들어갈 수 있어요!';
  }

  @override
  String get guildExpandMaxed => '길드가 이미 최대 인원이에요.';

  @override
  String get guildErrAlready => '이미 길드에 가입되어 있어요.';

  @override
  String get guildErrInvalid => '이름 또는 태그가 올바르지 않아요.';

  @override
  String get guildErrNotFound => '길드를 찾을 수 없어요 (폐쇄되었을 수 있어요).';

  @override
  String get guildErrContribution => '이번 주에 더 기여해야 해요.';

  @override
  String get guildErrNetwork => '연결할 수 없어요. 다시 시도해 주세요.';

  @override
  String get guildLbTitle => '길드 랭킹';

  @override
  String get guildLbEmpty => '이번 주 점수가 있는 길드가 아직 없어요.';

  @override
  String guildRewardGot(int gems) {
    return '+$gems 💎 획득';
  }

  @override
  String guildRewardGotAccessory(int gems, String name) {
    return '+$gems 💎 와 $name 획득';
  }

  @override
  String guildPoints(int n) {
    return '$n점';
  }

  @override
  String guildCreateCost(int n) {
    return '길드 생성 비용: $n 💎';
  }

  @override
  String guildErrGems(int n) {
    return '길드를 만들려면 $n 💎가 필요해요.';
  }

  @override
  String get guildApprovalSwitch => '가입 신청은 길드장이 승인';

  @override
  String get guildRequestJoin => '신청';

  @override
  String get guildRequestSent => '신청을 보냈어요. 길드장의 승인을 기다려 주세요.';

  @override
  String get guildRequestPending => '승인 대기';

  @override
  String guildRequestsTitle(int n) {
    return '가입 신청 ($n)';
  }

  @override
  String get guildAccept => '승인';

  @override
  String get guildReject => '거절';

  @override
  String get guildErrApproval => '이 길드는 길드장 승인이 필요해요. \"신청\"을 눌러 주세요.';

  @override
  String get guildErrNicknameTaken => '이 길드에 이미 같은 이름이 있어요. 다른 이름을 골라주세요.';

  @override
  String get guildErrRequestsFull => '이 길드에 대기 중인 신청이 너무 많아요.';

  @override
  String cloudSaveConflictGems(String local, String cloud) {
    return '💎 이 기기: $local · 클라우드: $cloud';
  }

  @override
  String get cloudRemindTitle => '진행 상황을 보호하세요';

  @override
  String get cloudRemindBody =>
      '이메일을 연결하지 않았어요. 기기를 바꾸거나 게임을 다시 설치하면 진행 상황(코인, 💎, 액세서리, 마켓 코인)이 모두 사라져요. 연결은 1분이면 되고 무료예요.';

  @override
  String get cloudRemindLink => '지금 연결';

  @override
  String get cloudRemindLater => '나중에';

  @override
  String get ftueTap => '컵을 탭해서 차를 만들고 코인을 모아요!';

  @override
  String get ftueBuy => '코인이 충분해요! 첫 업그레이드를 구매하면 코인이 매초 들어와요.';

  @override
  String ftueExplain(String cost, String stage) {
    return '좋아요! 이제 앱을 꺼도 코인이 매초 늘어나요. 계속 업그레이드해서 더 빨리 벌고, $cost 코인을 모아 $stage(을)를 여세요!';
  }

  @override
  String get ftueOk => '알겠어요';

  @override
  String get ftueSkip => '건너뛰기';

  @override
  String get accessoryGuildFlag => '길드 깃발';

  @override
  String get accessoryGuildCastle => '길드 성';

  @override
  String get accessoryGuildWolf => '길드 늑대';

  @override
  String get accessoryGuildDragon => '길드 용';

  @override
  String get accessoryGuildFox => '길드 여우';

  @override
  String get accessoryGuildTiger => '길드 호랑이';

  @override
  String get accessoryGuildShark => '길드 상어';

  @override
  String get accessoryGuildTrex => '길드 티라노';

  @override
  String get accessoryGuildBoar => '길드 멧돼지';

  @override
  String get accessoryGuildBear => '길드 곰';

  @override
  String get accessoryGuildScorpion => '길드 전갈';

  @override
  String get accessoryGuildMoai => '길드 모아이';

  @override
  String get guildChatTitle => '길드 채팅';

  @override
  String get guildChatEmpty => '아직 메시지가 없어요. 첫 마디를 남겨 보세요!';

  @override
  String get guildChatHint => '길드에 메시지 보내기…';

  @override
  String get guildChatAttach => '사진 보내기';

  @override
  String get guildChatImageTooBig =>
      '사진이 너무 큽니다 (압축 후 최대 350KB). 다른 사진을 선택하세요.';

  @override
  String get guildChatSend => '보내기';

  @override
  String get guildChatPinned => '공지';

  @override
  String get guildChatPin => '고정';

  @override
  String get guildChatUnpin => '고정 해제';

  @override
  String get guildChatDelete => '메시지 삭제';

  @override
  String get guildChatReport => '메시지 신고';

  @override
  String get guildChatReported => '메시지를 신고했어요. 이 메시지는 더 이상 보이지 않아요.';

  @override
  String get guildMembersHeader => '멤버';

  @override
  String get guildMemberSearchHint => '멤버 검색';

  @override
  String get guildMemberNoMatch => '일치하는 멤버가 없어요.';

  @override
  String get guildRoleOwner => '길드장';

  @override
  String get guildRoleOfficer => '부길드장';

  @override
  String get guildRoleMember => '멤버';

  @override
  String get guildMemberMention => '채팅에서 멘션';

  @override
  String get guildMemberProfile => '프로필 보기';

  @override
  String get guildQuestsSection => '길드 퀘스트';

  @override
  String get guildQuestsSectionHint => '매주 월요일 00:00 UTC 초기화 · 길드 코인 보상';

  @override
  String get guildManage => '관리';

  @override
  String get guildPromote => '부길드장 임명';

  @override
  String get guildDemote => '부길드장 해임';

  @override
  String get guildTransfer => '길드장 위임';

  @override
  String get guildTeamTitle => '이번 주 팀 퀘스트';

  @override
  String guildTeamProgress(int active, int need) {
    return '$active / $need명 달성';
  }

  @override
  String guildTeamHint(int n) {
    return '길드원 절반(최소 2명)이 주간 $n점에 도달하면 달성한 모두가 보상을 받아요. 함께 해요!';
  }

  @override
  String guildTeamClaim(int n) {
    return '길드 코인 $n개 받기';
  }

  @override
  String guildTeamGot(int n) {
    return '팀 퀘스트로 길드 코인 $n개를 받았어요!';
  }

  @override
  String get guildErrTeamNotReached => '아직 점수에 도달한 길드원이 부족해요.';

  @override
  String guildErrTeamLow(int n) {
    return '보상을 받으려면 주간 $n점 이상이 필요해요.';
  }

  @override
  String get guildFundTitle => '이번 주 길드 기금';

  @override
  String guildFundMine(int n) {
    return '내가 기부한 💎 $n개';
  }

  @override
  String guildFundClaim(int n) {
    return '길드 코인 $n개 받기';
  }

  @override
  String guildFundHint(int min) {
    return '모두 함께 💎를 기부해 목표를 달성하세요(멤버 수에 따라 늘어나요). 보상을 받으려면 각자 최소 💎 $min개를 기부해야 해요.';
  }

  @override
  String guildFundGot(int n) {
    return '기금에서 길드 코인 $n개를 받았어요!';
  }

  @override
  String get guildErrFundNotReached => '길드 기금이 아직 목표에 도달하지 못했어요.';

  @override
  String guildErrFundLow(int n) {
    return '보상을 받으려면 기금에 최소 💎 $n개를 기부해야 해요.';
  }

  @override
  String guildFundProgress(int progress, int target) {
    return '$progress / $target 💎';
  }

  @override
  String guildTransferConfirm(String name) {
    return '$name 님에게 길드장을 위임할까요? 일반 멤버가 됩니다.';
  }

  @override
  String get guildErrNotAllowed => '이 멤버에 대한 권한이 없어요.';

  @override
  String guildErrOfficersFull(int n) {
    return '부길드장이 이미 $n명이에요.';
  }

  @override
  String get guildActivityTitle => '길드 기록';

  @override
  String get guildActivityEmpty => '아직 활동이 없어요.';

  @override
  String guildEvJoined(String name) {
    return '$name 님이 길드에 가입했어요';
  }

  @override
  String guildEvLeft(String name) {
    return '$name 님이 길드를 떠났어요';
  }

  @override
  String guildEvKicked(String actor, String target) {
    return '$actor 님이 $target 님을 내보냈어요';
  }

  @override
  String guildEvPromoted(String actor, String target) {
    return '$actor 님이 $target 님을 부길드장으로 임명했어요';
  }

  @override
  String guildEvDemoted(String actor, String target) {
    return '$actor 님이 $target 님의 부길드장을 해임했어요';
  }

  @override
  String guildEvTransferred(String actor, String target) {
    return '$actor 님이 $target 님에게 길드장을 위임했어요';
  }

  @override
  String get guildErrChatRate => '너무 빨리 보내고 있어요. 잠시 기다려 주세요.';

  @override
  String get guildErrTextBlocked => '금지된 단어가 포함되어 있어요.';

  @override
  String guildErrDailyLimit(int n) {
    return '오늘은 최대 $n 💎까지 이미 기부했어요.';
  }

  @override
  String get guildErrCoins => '길드 코인이 부족해요.';

  @override
  String get guildErrOwned => '이미 가지고 있는 아이템이에요.';

  @override
  String get guildErrBuffMaxed => '길드 버프가 최대예요. 잠시 후에 다시 시도하세요.';

  @override
  String get guildErrClaimed => '이미 받은 보상이에요.';

  @override
  String get guildErrInvalidInput => '올바르지 않은 동작이에요.';

  @override
  String get guildShopButton => '길드 상점';

  @override
  String get guildShopTitle => '길드 상점';

  @override
  String guildCoinsLabel(int n) {
    return '길드 코인: $n';
  }

  @override
  String get guildDonateTitle => '💎 기부하고 길드 코인 받기';

  @override
  String guildDonateHint(int used, int cap) {
    return '오늘: $used/$cap 💎 · 1 💎 = 길드 코인 1';
  }

  @override
  String guildDonateGems(int n) {
    return '$n 💎';
  }

  @override
  String guildDonated(int n) {
    return '기부 완료! 길드 코인 +$n';
  }

  @override
  String get guildQuestsTitle => '이번 주 길드 퀘스트';

  @override
  String guildQuestProgress(int have, int need) {
    return '이번 주 $need점 기여 ($have/$need)';
  }

  @override
  String guildQuestReward(int n) {
    return '길드 코인 +$n';
  }

  @override
  String guildQuestGot(int n) {
    return '길드 코인 +$n 획득';
  }

  @override
  String get guildItemsTitle => '길드 전용 액세서리';

  @override
  String guildItemPrice(int n) {
    return '$n 코인';
  }

  @override
  String get guildItemOwned => '보유 중';

  @override
  String get guildItemBought => '교환 완료! 액세서리는 컬렉션에 있어요.';

  @override
  String get guildBuffTitle => '길드 수익 버프';

  @override
  String guildBuffDesc(int pct, int hours) {
    return '모든 멤버에게 $hours시간 동안 코인 +$pct% (오프라인에는 적용 안 됨)';
  }

  @override
  String guildBuffLeft(String time) {
    return '$time 남음';
  }

  @override
  String get guildBuffBought => '길드 버프가 활성화되었어요!';

  @override
  String guildStreakLine(int n) {
    return '🔥 3개 목표를 $n주 연속 달성';
  }

  @override
  String guildBuffLine(int pct, String time) {
    return '⚡ 길드 버프 +$pct% · $time 남음';
  }

  @override
  String get guildLbTabTotal => '합계';

  @override
  String get guildLbTabAvg => '평균';

  @override
  String get guildLbTabStreak => '연속';

  @override
  String guildLbAvgNote(int n) {
    return '멤버 $n명 이상인 길드만 순위에 올라요';
  }

  @override
  String guildAvgPerMember(int n) {
    return '인당 $n';
  }

  @override
  String guildStreakWeeks(int n) {
    return '$n주';
  }

  @override
  String get guildLbStreakNote => '길드가 3개 목표를 연속으로 달성한 주 수';

  @override
  String get guildLbStreakEmpty => '아직 연속 기록이 있는 길드가 없어요.';

  @override
  String get guildLbAvgEmpty => '평균 순위 조건을 충족한 길드가 아직 없어요.';

  @override
  String get recipeOrderOrders => '주문대로 만들기';

  @override
  String recipeOrderAsk(String drink) {
    return '손님 주문: $drink';
  }

  @override
  String get recipeOrderGuideFull => '레시피 예시';

  @override
  String get recipeOrderGuideNames => '사용할 재료 (양은 기억해 보세요)';

  @override
  String recipeOrderGuideCount(int n) {
    return '이 음료에는 재료가 $n가지 들어가요. 기억해 보세요!';
  }

  @override
  String get recipeOrderGuideNone => '힌트 없음 — 기억으로 만들어요!';

  @override
  String get recipeOrderTray => '재료 트레이 — 컵으로 끌어 놓거나 눌러서 선택';

  @override
  String get recipeOrderCupEmpty => '컵이 비어 있어요';

  @override
  String recipeOrderSetAmount(String name) {
    return '$name 양';
  }

  @override
  String get recipeOrderPour => '컵에 넣기';

  @override
  String get recipeOrderRemove => '빼기';

  @override
  String get recipeOrderPreparing => '제조 중…';

  @override
  String get recipeOrderSending => '전송 중…';

  @override
  String get recipeOrderConfirmed => '확인 완료';

  @override
  String get recipeOrderUnconfirmed => '미확인';

  @override
  String get recipeOrderServe => '서빙';

  @override
  String get recipeOrderPerfect => '완벽해요! 모든 양이 정확해요';

  @override
  String get recipeOrderGood => '통과 — 양이 조금 달라요';

  @override
  String get recipeOrderFail => '음료가 맞지 않아요';

  @override
  String recipeOrderMissing(String amount, String name) {
    return '$name 부족 ($amount)';
  }

  @override
  String recipeOrderExtra(String name) {
    return '$name 초과 — 레시피에 없어요';
  }

  @override
  String recipeOrderOff(String mine, String name, String right) {
    return '$name: $mine 넣었어요, 정답은 $right';
  }

  @override
  String get recipeOrderHint => '팁: 넣은 재료를 눌러 양을 바꿀 수 있어요';

  @override
  String get rlbTabQuiz => '퀴즈';

  @override
  String get rlbOrderEmpty =>
      '아직 순위에 아무도 없어요. 레시피 예시 없이 음료를 완벽하게 만든 첫 번째 사람이 되어 보세요!';

  @override
  String get rlbNoPerfect => '레시피 예시 없이 완벽하게 만든 음료가 아직 없어서 순위에 이름이 없어요.';

  @override
  String rlbPerfect(int n) {
    return '완벽 $n잔';
  }

  @override
  String get recipeOrderHold => '누르고 있으면 따라요';

  @override
  String get recipeOrderPourAgain => '다시 따르기';

  @override
  String recipeOrderCombo(int n) {
    return '🔥 콤보 ×$n';
  }

  @override
  String recipeOrderComboTip(String cash, int combo) {
    return '콤보 ×$combo: 팁 +$cash 코인!';
  }

  @override
  String get rlbTabDaily => '오늘';

  @override
  String get rlbDailyEmpty => '오늘 점수를 올린 사람이 아직 없어요. 도전해서 첫 번째가 되어 보세요!';

  @override
  String get rlbNoDaily => '오늘의 도전을 하면 순위에 이름이 올라가요.';

  @override
  String rlbDailyScore(Object n) {
    return '$n점';
  }

  @override
  String get recipeDailyTitle => '오늘의 도전';

  @override
  String get recipeDailyOpen => '어려운 주문 3개, 힌트 없음 — 하루 한 번';

  @override
  String recipeDailyDone(Object score) {
    return '오늘 점수: $score/300';
  }

  @override
  String recipeDailyOrderScore(Object n) {
    return '이번 주문: $n/100';
  }

  @override
  String recipeDailyTotal(Object n) {
    return '$n/300점';
  }

  @override
  String get recipeDailyAlready => '오늘의 도전을 이미 했어요. 내일 새 주문으로 만나요!';

  @override
  String get recipeDailyBoard => '오늘의 순위 보기';

  @override
  String get recipeDailyIntro =>
      '모두 같은 주문, 힌트 없음, 양이 정확해야 해요. 하루에 한 번만 도전할 수 있어요.';

  @override
  String get recipeOrderRush => '러시 아워';

  @override
  String get recipeOrderRushSub =>
      '손님은 오래 기다리지 않아요. 제때 완벽하게 서빙하면 팁을 더 받아요. 시간이 다 되면 지금 컵 상태로 채점돼요.';

  @override
  String get recipeOrderTimeUp => '⏰ 시간 초과! 손님이 떠났고 컵은 현재 상태로 채점돼요.';

  @override
  String recipeOrderRushTip(String cash) {
    return '⏱ 제때 서빙! 팁 +$cash 코인!';
  }

  @override
  String recipeOrderFestival(String name) {
    return '축제 주문: $name';
  }

  @override
  String recipeOrderFestivalTip(String cash) {
    return '🎁 완벽한 축제 주문! 팁 +$cash 코인!';
  }

  @override
  String get recipeOrderShare => '이 컵 자랑하기';

  @override
  String get cupShareTitle => '완벽한 컵';

  @override
  String get cupSharePerfect => '완벽한 제조!';

  @override
  String cupShareText(String name) {
    return 'Boba Empire에서 $name을(를) 완벽하게 만들었어요! 🧋';
  }

  @override
  String recipeCounterNext(int count) {
    return '레시피 $count개를 마스터하면 진열 칸이 1개 늘어요';
  }

  @override
  String get lbrBoardOrders => '주문대로 만들기';

  @override
  String get storySpeedrunTabExt3 => '4막';

  @override
  String get storySpeedrunExt3NotCompletedYet =>
      '아직 4막을 완료하지 않았어요 — 46장을 클리어하면 순위에 올라요.';

  @override
  String storyCondRecipes(int n, String game) {
    return '$game에서 레시피 $n개 마스터';
  }

  @override
  String storyCondOrders(int n, String game) {
    return '$game에서 완벽한 음료 $n잔 만들기';
  }

  @override
  String storyCondDaily(int n, String game) {
    return '$game을(를) $n일 완료';
  }

  @override
  String get lbrBoardDaily => '일일 도전';

  @override
  String get lbrBoardArena => '아레나 토너먼트';

  @override
  String lbrDailyNote(int rest) {
    return '일일 도전: 지난주 총점 TOP 10도 보상을 받아요. 1~3위는 위와 같고 4~10위는 $rest 💎를 받아요.';
  }

  @override
  String get rlbDailyWeeklyHint =>
      '매주 일일 도전 한 주 총점 TOP 10이 💎를 받아요 (다음 주 초 UTC에 확정).';

  @override
  String get howToTooltip => '플레이 방법';

  @override
  String get howToRecipesTitle => '플레이 방법: 레시피';

  @override
  String get howToRecipes1 =>
      '간격 반복으로 레시피를 익혀요. 매일 복습할 음료가 나오고 몇 가지 질문에 답하면 돼요.';

  @override
  String howToRecipes2(int a, int b, int c) {
    return '음료마다 4단계가 있어요: 새로움 → 익숙 → 암기 → 숙련. 맞히면 단계가 오르고 $a / $b / $c일 뒤에 복습하며, 틀리면 한 단계 내려가 바로 다시 나와요.';
  }

  @override
  String get howToRecipes3 =>
      '단계가 오를수록 문제가 어려워져요. 새로움은 빠진 재료 채우기, 익숙은 양 맞히기, 암기/숙련은 올바른 전체 레시피 고르기예요.';

  @override
  String get howToRecipes4 =>
      '복습 시기가 아닌 음료는 연습일 뿐이라 단계도 보상도 없어요. 광고를 보면 힌트를 받을 수 있어요(그 문제는 단계에 반영되지 않아요).';

  @override
  String get howToRecipes5 =>
      '각 단계를 처음 달성하면 코인을, 처음 숙련에 오르면 💎도 받아요. 숙련 음료 수 목표(5, 10, 20…)를 채우면 액세서리 상자를 받아요.';

  @override
  String howToRecipes6(int n) {
    return '매일 복습하면 🔥 연속 기록이 이어지고 3 / 7 / 14 / 30일마다 💎를 받아요. 끊긴 기록은 💎로 살릴 수 있어요. 한 그룹에서 $n개를 익히면 다음 그룹이 열려요.';
  }

  @override
  String get howToOrdersTitle => '플레이 방법: 주문대로 만들기';

  @override
  String get howToOrders1 => '손님이 음료를 주문해요. 쟁반의 재료를 컵으로 끌어다 놓거나 탭한 뒤 양을 정해요.';

  @override
  String get howToOrders2 =>
      '양 선택 창에서 눈금을 탭하거나 따르기 버튼을 꾹 누르면 양이 늘어나요. 낮은 단계에는 안내 눈금이 보여요.';

  @override
  String get howToOrders3 =>
      '서빙을 누르면 컵에 뚜껑을 덮고 흔든 뒤 재료마다 채점해요. 정확, 한 단계 차이, 양 오류, 빠짐, 초과로 나뉘어요.';

  @override
  String get howToOrders4 =>
      '익숙해질수록 힌트가 줄어요. 새로움은 예시 레시피와 초록 눈금, 익숙은 재료 이름만, 암기는 개수만, 숙련은 힌트 없음. 새로움/익숙은 한 단계 오차까지 허용하고 암기/숙련은 정확해야 해요.';

  @override
  String get howToOrders5 =>
      '결과는 퀴즈 답처럼 음료 단계에 반영돼요. 광고를 보면 예시 레시피를 볼 수 있어요(그 주문은 단계에 반영되지 않아요).';

  @override
  String get howToOrders6 =>
      '힌트 없이 완벽한 주문을 연속으로 만들면 🔥 콤보와 코인 팁을 받아요(복습 시기가 된 음료만).';

  @override
  String get howToOrders7 =>
      '첫 주문에서 ⏱ 러시 아워를 켤 수 있어요. 손님은 오래 기다리지 않아요. 제때 완벽하게 서빙하면 팁을 더 받고, 시간이 다 되면 지금 컵 상태로 채점돼요.';

  @override
  String get howToOrders8 =>
      '축제 기간에는 마지막에 축제 주문이 하나 더 나와요(팁이 더 커요). 완벽하게 만들면 “이 컵 자랑하기”로 컵 사진을 공유할 수 있어요. 예시 레시피 없이 완벽하게 만든 음료 수가 순위에 반영돼요.';

  @override
  String get howToDailyTitle => '플레이 방법: 일일 도전';

  @override
  String get howToDaily1 => '매일 어려운 주문 3건이 나오고, 전 세계 모든 플레이어에게 똑같아요.';

  @override
  String get howToDaily2 =>
      '힌트가 없고 헷갈리는 재료가 많으며 모든 양이 정확해야 해요. 음료 단계에는 반영되지 않아요.';

  @override
  String howToDaily3(int max) {
    return '주문 하나당 최대 100점이에요(정확 1, 한 단계 차이 절반, 빠짐 0, 초과는 감점). 총점은 최대 $max점이에요.';
  }

  @override
  String howToDaily4(int gems) {
    return '하루에 딱 한 번만 도전할 수 있어요. 끝나면 $gems 💎와 점수에 따른 코인을 받고, 제출한 점수는 바꿀 수 없어요.';
  }

  @override
  String get howToDaily5 =>
      '순위의 “오늘” 탭은 오늘 점수 순이에요. 매주 한 주 총점 TOP 10이 💎를 받아요(이메일 연결 필요).';

  @override
  String get notifyAskTitle => '금고가 가득 차면 알려 드릴까요?';

  @override
  String get notifyAskBody =>
      '자리를 비워도 가게는 계속 장사하지만 보관할 수 있는 코인에는 한도가 있어요. 알림을 켜고 제때 받아 가세요. 하루에 몇 번만 알려 드려요.';

  @override
  String get notifyAskYes => '알림 받기';

  @override
  String coachPick(String name) {
    return '쟁반에서 $name 재료를 눌러 컵에 넣으세요';
  }

  @override
  String coachFix(String name, String amount) {
    return '$name의 양이 맞지 않아요. 눌러서 $amount(으)로 바꾸세요';
  }

  @override
  String coachRemove(String name) {
    return '이 음료에는 $name 재료가 들어가지 않아요. 누른 뒤 ‘빼기’를 누르세요';
  }

  @override
  String get coachServe => '다 됐어요! ‘서빙’을 눌러 손님에게 건네세요';

  @override
  String coachPour(String amount) {
    return '$amount까지 ‘누르고 있으면 따라요’ 버튼을 누르고 있으세요';
  }

  @override
  String coachPourOk(String amount) {
    return '$amount 완료! ‘컵에 넣기’를 누르세요';
  }

  @override
  String coachPourOver(String amount) {
    return '조금 많아요. 슬라이더를 $amount까지 되돌리세요';
  }

  @override
  String unlockNeed(String cost, String stage) {
    return '$stage 오픈까지 $cost 코인';
  }
}
