// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Boba Empire';

  @override
  String get tapBrew => 'Ketuk untuk menyeduh';

  @override
  String get coinsSuffix => ' Koin';

  @override
  String incomePerSecond(String amount) {
    return '+$amount / dtk';
  }

  @override
  String get instantCashButton => 'Uang instan';

  @override
  String instantCashSnack(String amount) {
    return 'Uang instan! +$amount Koin';
  }

  @override
  String get adNotReadySnack => 'Iklan belum siap, coba lagi sebentar lagi';

  @override
  String stageHeader(String name) {
    return '🏪 $name';
  }

  @override
  String unlockStageButton(String cost) {
    return 'Buka $cost Koin';
  }

  @override
  String globalBonusChip(int percent) {
    return '🌐 +$percent%';
  }

  @override
  String generatorSubtitle(String amount) {
    return '+$amount Koin/dtk per level';
  }

  @override
  String buyButton(String cost) {
    return '$cost Koin';
  }

  @override
  String get buyModeMax => 'MAX';

  @override
  String boostChip(int seconds) {
    return '🔥 x3 · ${seconds}s';
  }

  @override
  String vipSnack(String cash, int gems) {
    return 'Pelanggan VIP! +$cash Koin, +$gems 💎';
  }

  @override
  String iapGemsSnack(String amount) {
    return 'Menerima +$amount 💎';
  }

  @override
  String get iapRemoveAdsSnack => 'Iklan dihapus. Terima kasih!';

  @override
  String iapStarterSnack(String amount) {
    return 'Paket awal: +$amount 💎';
  }

  @override
  String get genTraDen => 'Teh Hitam';

  @override
  String get genTranChau => 'Mutiara Boba';

  @override
  String get genThach => 'Cincau';

  @override
  String get genPudding => 'Puding';

  @override
  String get genKemNuong => 'Teh Susu Crème Brûlée';

  @override
  String get genMatcha => 'Matcha Seember';

  @override
  String get stage1 => 'Gerobak Kaki Lima';

  @override
  String get stage2 => 'Kios Kecil';

  @override
  String get stage3 => 'Jaringan Kafe Mewah';

  @override
  String gemShopTitle(String gems) {
    return 'Toko 💎 (punya $gems)';
  }

  @override
  String get gemBoostName => 'Peningkatan pendapatan';

  @override
  String gemBoostDesc(int percent) {
    return '+$percent% pendapatan permanen per level';
  }

  @override
  String get offlineCapName => 'Pendingin offline';

  @override
  String offlineCapDesc(int hours) {
    return '+$hours jam batas offline per level';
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
  String get gemInstantStageName => 'Buka tahap instan';

  @override
  String gemInstantStageDesc(String stage) {
    return 'Buka $stage sekarang, lewati biaya Koin';
  }

  @override
  String gemStageUnlockedSnack(String stage) {
    return '$stage terbuka!';
  }

  @override
  String get gemTimeSkipName => 'Percepat';

  @override
  String gemTimeSkipDesc(int hours) {
    return 'Dapat $hours jam produksi seketika';
  }

  @override
  String gemTimeSkipRemaining(int remaining, int max) {
    return 'Tersisa $remaining/$max hari ini';
  }

  @override
  String get iapSectionTitle => 'Beli dengan uang asli';

  @override
  String get restorePurchases => 'Pulihkan pembelian';

  @override
  String get close => 'Tutup';

  @override
  String get iapGemsDesc => 'Isi Permata untuk membeli item di Toko.';

  @override
  String get iapRemoveAdsTitle => 'Hapus iklan';

  @override
  String get iapRemoveAdsDesc =>
      'Lewati semua iklan — kamu tetap dapat semua hadiah tanpa menonton.';

  @override
  String get iapStarterTitle => 'Paket awal';

  @override
  String get iapStarterDesc =>
      'Sekali saja: langsung dapat sekantong besar Permata.';

  @override
  String get prestigeTitle => 'Waralaba 🏪';

  @override
  String prestigeIntro(String percent) {
    return 'Setiap ⭐ Bintang memberi +$percent% pendapatan permanen.';
  }

  @override
  String get prestigeStarsNow => 'Bintang saat ini';

  @override
  String prestigeStarsValue(String stars, String percent) {
    return '$stars ⭐  (+$percent%)';
  }

  @override
  String get prestigeNow => 'Waralabakan sekarang';

  @override
  String prestigeGain(String stars) {
    return '+$stars ⭐';
  }

  @override
  String get prestigeTotalBonus => 'Total bonus setelahnya';

  @override
  String prestigeTotalValue(String percent) {
    return '+$percent%';
  }

  @override
  String get prestigeWarning =>
      '⚠️ Reset Koin, level upgrade, dan tahap (perk Bintang bisa menyimpan sebagian).';

  @override
  String get cancel => 'Batal';

  @override
  String prestigeConfirm(String stars) {
    return 'Waralabakan (+$stars ⭐)';
  }

  @override
  String get prestigeNotEnough => 'Tidak cukup';

  @override
  String get prestigeAdConfirm => 'Tonton iklan: bonus Koin awal';

  @override
  String prestigeSuccess(String stars) {
    return 'Waralaba berhasil! +$stars ⭐';
  }

  @override
  String get offlineTitle => 'Selamat datang kembali! 🧋';

  @override
  String offlineComeback(int gems) {
    return '🎁 Hadiah selamat datang kembali: +$gems 💎';
  }

  @override
  String get recapTitle => 'Rekap minggu ini';

  @override
  String get recapEarned => 'Koin didapat';

  @override
  String get recapTaps => 'Ketukan gelas';

  @override
  String get recapBuys => 'Peningkatan dibeli';

  @override
  String get recapItems => 'Aksesori baru';

  @override
  String get recapAchievements => 'Pencapaian baru';

  @override
  String get recapClose => 'Keren!';

  @override
  String offlineBody(String amount) {
    return 'Toko tetap berjualan saat kamu pergi.\nKamu mendapat $amount Koin.';
  }

  @override
  String get offlineClaim => 'Ambil';

  @override
  String get offlineDoubleButton => 'Tonton iklan ×2';

  @override
  String offlineDoubleSnack(String amount) {
    return 'Digandakan! +$amount Koin';
  }

  @override
  String get howToPlayTitle => 'Cara bermain';

  @override
  String get htpTap => 'Ketuk gelas untuk menyeduh teh dan mendapatkan Koin.';

  @override
  String get htpBuy =>
      'Beli peningkatan untuk pendapatan otomatis setiap detik.';

  @override
  String get htpStage =>
      'Kumpulkan Koin untuk membuka tahap baru dengan minuman lebih mewah.';

  @override
  String get htpCat => 'Ketuk kucing keberuntungan untuk Hujan Emas ×3 sesaat.';

  @override
  String get htpVip => 'Layani pelanggan VIP untuk mendapatkan Permata 💎.';

  @override
  String get htpGems => 'Gunakan Permata di Toko untuk peningkatan permanen.';

  @override
  String get htpPrestige =>
      'Waralabakan untuk mengulang dan dapat Bintang — bonus pendapatan permanen.';

  @override
  String get htpOffline =>
      'Toko tetap berjualan saat kamu pergi — kembali untuk mengambil uang offline.';

  @override
  String get htpNumberFormat =>
      'Angka besar pakai singkatan: K=ribu, M=juta, B=miliar, T=triliun, lalu aa, bb, cc... — tiap tingkat 1.000× dari sebelumnya.';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Bawaan sistem';

  @override
  String get dailyTitle => 'Check-in harian';

  @override
  String get dailyPrompt => 'Ambil hadiah login hari ini!';

  @override
  String get adNotReady => 'Iklan belum siap, coba lagi beberapa detik lagi.';

  @override
  String get accessoryBat => 'Kelelawar malam';

  @override
  String get accessoryJackOLantern => 'Labu Halloween';

  @override
  String get accessoryGhost => 'Hantu ramah';

  @override
  String get accessoryWitch => 'Penyihir kecil';

  @override
  String get accessorySnowman => 'Manusia salju';

  @override
  String get accessoryChristmasTree => 'Pohon Natal';

  @override
  String get accessoryReindeer => 'Rusa kutub';

  @override
  String get accessorySanta => 'Sinterklas';

  @override
  String get accessoryFirecracker => 'Petasan';

  @override
  String get accessoryRedEnvelope => 'Angpao';

  @override
  String get accessoryApricotBlossom => 'Bunga aprikot';

  @override
  String get accessoryGoldenGoat => 'Kambing emas';

  @override
  String get festivalHalloween => 'Halloween';

  @override
  String get festivalChristmas => 'Natal';

  @override
  String get festivalTet => 'Tahun Baru Imlek';

  @override
  String get festivalSection => 'Aksesori festival (eksklusif)';

  @override
  String festivalPackTitle(String name) {
    return 'Paket $name';
  }

  @override
  String festivalPackDesc(int gems) {
    return 'Tiap paket memberi 1 item eksklusif yang belum kamu punya, hanya dijual saat festival. Jika sudah lengkap, kamu mendapat $gems 💎. Tidak bisa diperdagangkan.';
  }

  @override
  String get accessoryChampagne => 'Bersulang sampanye';

  @override
  String get accessoryPartyPopper => 'Konfeti pesta';

  @override
  String get accessoryFireworks => 'Kembang api';

  @override
  String get accessoryGoldenSparkler => 'Kembang api emas';

  @override
  String get accessoryLoveLetter => 'Surat cinta';

  @override
  String get accessoryRose => 'Mawar merah';

  @override
  String get accessoryChocolate => 'Cokelat';

  @override
  String get accessoryCupidArrow => 'Panah Cupid';

  @override
  String get accessoryTulip => 'Tulip';

  @override
  String get accessoryBouquet => 'Buket bunga';

  @override
  String get accessoryLipstick => 'Lipstik';

  @override
  String get accessoryPrincess => 'Putri';

  @override
  String get accessoryMooncake => 'Kue bulan';

  @override
  String get accessoryRabbit => 'Kelinci bulan';

  @override
  String get accessoryFullMoon => 'Bulan purnama';

  @override
  String get accessoryLionDance => 'Barongsai';

  @override
  String get festivalNewYear => 'Tahun Baru';

  @override
  String get festivalValentine => 'Hari Valentine';

  @override
  String get festivalWomensDay => 'Hari Perempuan Internasional';

  @override
  String get festivalMidAutumn => 'Festival Pertengahan Musim Gugur';

  @override
  String get accessoryWaterGun => 'Pistol Air';

  @override
  String get accessoryHibiscus => 'Kembang Sepatu';

  @override
  String get accessoryTukTuk => 'Tuk-tuk';

  @override
  String get accessoryGreatWave => 'Ombak Besar';

  @override
  String get accessoryGreenTea => 'Teh Hijau';

  @override
  String get accessoryIcedTea => 'Es Teh';

  @override
  String get accessoryFruitPunch => 'Es Buah';

  @override
  String get accessoryGoldenBoba => 'Boba Emas';

  @override
  String get accessoryVolleyball => 'Bola Voli';

  @override
  String get accessorySurfer => 'Peselancar';

  @override
  String get accessoryDolphin => 'Lumba-lumba';

  @override
  String get accessorySummerSun => 'Matahari Musim Panas';

  @override
  String get festivalSongkran => 'Festival Air Songkran';

  @override
  String get festivalTeaDay => 'Hari Bubble Tea';

  @override
  String get festivalSummer => 'Festival Musim Panas';

  @override
  String get todoLbReward => 'Hadiah top mingguan menunggu';

  @override
  String get todoDaily => 'Ada hadiah untuk diambil';

  @override
  String todoPrestige(String percent) {
    return 'Prestise sekarang: +$percent% pendapatan permanen';
  }

  @override
  String get todoBranch => 'Cabangmu punya hadiah untuk diambil';

  @override
  String get dailyClaim => 'Ambil';

  @override
  String get accessoryWheelTitle => 'Roda aksesori';

  @override
  String accessoryWheelAd(int n) {
    return 'Putar: tonton iklan (sisa $n)';
  }

  @override
  String accessoryWheelGems(int gems) {
    return 'Putar $gems 💎';
  }

  @override
  String get accessoryPackButton => 'Paket aksesori';

  @override
  String get accessoryPackTitle => 'Paket aksesori';

  @override
  String get accessoryPackBasic => 'Paket Biasa';

  @override
  String get accessoryPackRare => 'Paket Langka (Langka atau lebih)';

  @override
  String get accessoryPackEpic => 'Paket Epik (Epik atau lebih)';

  @override
  String get accessoryPackSeason =>
      'Event musiman: diskon 25% dan peluang Epik/Legendaris ×2!';

  @override
  String get accessoryAdDropButton => 'Tonton iklan: +1 aksesori';

  @override
  String dailyStreakAtRisk(int days) {
    return 'Kamu melewatkan 1 hari — streak $days hari hampir hilang!';
  }

  @override
  String dailyRestoreGems(int gems) {
    return 'Selamatkan streak ($gems 💎)';
  }

  @override
  String get dailyRestoreAd => 'Tonton iklan untuk menyelamatkan streak';

  @override
  String get dailySkipRestore => 'Lewati, mulai ulang';

  @override
  String dailyReward(String gems) {
    return '+$gems 💎';
  }

  @override
  String dailyStreak(int days) {
    return 'Streak $days hari 🔥';
  }

  @override
  String dailyMilestoneBonus(String gems) {
    return 'Bonus tonggak streak: +$gems 💎';
  }

  @override
  String dailyVipBonus(int percent) {
    return 'Bonus VIP: +$percent% 💎';
  }

  @override
  String get achievementsTitle => 'Pencapaian';

  @override
  String achEarn(String amount) {
    return 'Kumpulkan total $amount Koin';
  }

  @override
  String achStage(int n) {
    return 'Capai tahap $n';
  }

  @override
  String achLevels(int n) {
    return 'Miliki total $n level peningkatan';
  }

  @override
  String achPrestige(int n) {
    return 'Waralaba ($n★ atau lebih)';
  }

  @override
  String achUnlocked(String gems) {
    return '🏆 Pencapaian terbuka! +$gems 💎';
  }

  @override
  String get prestigeShopTitle => 'Toko Bintang ⭐';

  @override
  String prestigeShopSpendable(String stars) {
    return '$stars ⭐ untuk dibelanjakan';
  }

  @override
  String get prestigeIncomeName => 'Mega pendapatan';

  @override
  String prestigeIncomeDesc(int percent) {
    return '+$percent% pendapatan permanen per level';
  }

  @override
  String get prestigeTapName => 'Mega ketuk';

  @override
  String prestigeTapDesc(int percent) {
    return '+$percent% nilai ketukan per level';
  }

  @override
  String get prestigeOfflineName => 'Super offline';

  @override
  String prestigeOfflineDesc(int percent) {
    return '+$percent% penghasilan saat pergi per level';
  }

  @override
  String get prestigeStartCashName => 'Modal awal';

  @override
  String get prestigeStartCashDesc =>
      'Dapat Koin langsung setelah Waralaba (naik per level)';

  @override
  String get prestigeKeepStageName => 'Simpan tahap';

  @override
  String get prestigeKeepStageDesc =>
      'Simpan 1 tahap lagi setelah Waralaba per level';

  @override
  String get prestigeDiscountName => 'Beli borongan';

  @override
  String prestigeDiscountDesc(int percent) {
    return '-$percent% biaya upgrade per level';
  }

  @override
  String get prestigeAutoBuyName => 'Beli otomatis';

  @override
  String get prestigeAutoBuyDesc =>
      'Buka sakelar yang otomatis beli sumber terbaik';

  @override
  String get autoBuyLabel => 'Otomatis';

  @override
  String prestigeStarCost(String cost) {
    return '$cost ⭐';
  }

  @override
  String questTap(int n) {
    return 'Ketuk untuk menyeduh $n kali';
  }

  @override
  String questBuy(int n) {
    return 'Beli $n peningkatan';
  }

  @override
  String questRepeatEarn(String amount) {
    return 'Dapatkan $amount Koin lagi';
  }

  @override
  String get questClaim => 'Ambil';

  @override
  String get iapDoubleTitle => 'x2 Pendapatan (permanen)';

  @override
  String get iapDoubleDesc => 'Gandakan semua pendapatan pasif, selamanya';

  @override
  String get iapDoubleSnack => 'x2 pendapatan permanen aktif!';

  @override
  String get iapColdStorageTitle => 'Gudang dingin (permanen)';

  @override
  String iapColdStorageDesc(Object hours) {
    return 'Menambah $hours jam pada batas pendapatan offline, selamanya';
  }

  @override
  String iapColdStorageSnack(Object hours) {
    return 'Batas offline bertambah $hours jam!';
  }

  @override
  String get iapComboTitle => 'Kombo: Tanpa iklan + x2 pendapatan';

  @override
  String get iapComboDesc =>
      'Hapus semua iklan dan gandakan pendapatan pasif selamanya, lebih murah daripada beli terpisah';

  @override
  String get iapComboSnack => 'Iklan dihapus dan x2 pendapatan permanen aktif!';

  @override
  String get topupTitle => 'Hadiah top-up & VIP';

  @override
  String get topupOpen => '👑 Top-up & VIP';

  @override
  String topupSummary(Object points) {
    return '$points EXP VIP';
  }

  @override
  String topupBuff(Object now, Object percent) {
    return 'Tiap level VIP: +$percent% pendapatan (sekarang +$now%)';
  }

  @override
  String get topupNote =>
      'Pembelian di toko: ~100 EXP per USD (paket besar lebih banyak). Membeli EXP dengan 💎 jauh lebih mahal dan dibatasi. Tiap hadiah diklaim sekali.';

  @override
  String topupTier(Object points) {
    return '$points EXP';
  }

  @override
  String get topupAccessory => '+ aksesori';

  @override
  String vipTierPerks(int buff, String daily, String monthly, String weekly) {
    return 'Harian +$daily 💎 · mingguan +$weekly 💎 · bulanan +$monthly 💎 (plus aksesori) · +$buff% pendapatan';
  }

  @override
  String get topupClaim => 'Klaim';

  @override
  String get topupClaimed => 'Diklaim';

  @override
  String topupClaimSnack(Object gems) {
    return 'Diklaim +$gems 💎';
  }

  @override
  String get vipName1 => 'Pelanggan setia';

  @override
  String get vipName2 => 'Pencinta teh';

  @override
  String get vipName3 => 'Ahli teh';

  @override
  String get vipName4 => 'Tamu kehormatan';

  @override
  String get vipName5 => 'Pemilik toko';

  @override
  String get vipName6 => 'Miliarder boba';

  @override
  String get vipName7 => 'Taipan';

  @override
  String get vipName8 => 'Bangsawan';

  @override
  String get vipName9 => 'Legenda';

  @override
  String get vipName10 => 'Kaisar boba';

  @override
  String vipBuyExp(Object exp, Object gems) {
    return 'Beli $exp EXP · $gems 💎';
  }

  @override
  String vipBuyExpSnack(Object exp) {
    return '+$exp EXP VIP';
  }

  @override
  String vipBuyExpCapped(Object cap) {
    return 'EXP yang dibeli dengan 💎 mencapai batas ($cap). Level lebih tinggi butuh top-up asli.';
  }

  @override
  String get vipBenefitsTitle => 'Keuntungan VIP';

  @override
  String get vipBenefitsLocked =>
      'Capai VIP 1 untuk membuka hadiah harian/mingguan/bulanan.';

  @override
  String get vipDaily => 'Harian';

  @override
  String get vipWeekly => 'Mingguan';

  @override
  String get vipMonthly => 'Bulanan';

  @override
  String get vipHowToTitle => 'Panduan VIP';

  @override
  String get vipHtp1 =>
      '👑 VIP punya 10 level, masing-masing dengan gelar. Level kamu tampil sebagai label \"VIP n\" di samping namamu di papan peringkat dan di Guild. Mulai VIP 5, namamu mendapat baris gelar di semua papan peringkat, titik hijau saat online, dan semua yang online melihat banner saat kamu masuk.';

  @override
  String vipHtp2(Object cap, Object exp, Object gems) {
    return '⭐ EXP VIP: pembelian uang asli di toko (~100 EXP per USD, paket 💎 besar memberi tambahan) atau beli dengan 💎 ($gems 💎 → $exp EXP, maksimal $cap EXP — jadi VIP 7–10 butuh top-up asli).';
  }

  @override
  String vipHtp3(Object percent) {
    return '📈 Keuntungan: +$percent% pendapatan pasif per level (permanen) dan hadiah sekali untuk tiap level (💎, plus aksesori di beberapa level).';
  }

  @override
  String get vipHtp4 =>
      '🎁 Hadiah harian / mingguan / bulanan: 💎 naik sesuai level; hadiah mingguan dan bulanan menambah aksesori. Periode ganti pukul 00:00 UTC (minggu mulai Senin, bulan sesuai kalender).';

  @override
  String get vipHtp5 =>
      '♻️ Berbeda dengan VIP Pass 30 hari: VIP Pass (tanpa iklan, x2 pendapatan…) bersifat sementara; level VIP ini tidak pernah hilang dan keduanya digabung.';

  @override
  String get vipHtp6 => '📍 Buka dari Toko 💎 → tombol 👑.';

  @override
  String get vipLbTitle => 'Papan peringkat VIP';

  @override
  String get vipLbEmpty => 'Belum ada siapa pun di papan peringkat VIP.';

  @override
  String get vipLbNoVip => 'Capai VIP 1 untuk masuk papan peringkat VIP.';

  @override
  String vipLbExp(Object exp) {
    return '$exp EXP';
  }

  @override
  String vipOnlineBanner(Object nickname, Object title) {
    return '👑 $title $nickname baru saja online!';
  }

  @override
  String get emailGateTitle => 'Tautkan email untuk top-up';

  @override
  String get emailGateBody =>
      'Pembelian dikaitkan dengan akunmu agar bisa dipulihkan jika ganti ponsel atau terjadi masalah. Tautkan email dulu (gratis, sekitar satu menit).';

  @override
  String get emailGateOnlineTitle => 'Tautkan email untuk main online';

  @override
  String get emailGateOnlineBody =>
      'Guild, Pasar, Arena, dan papan peringkat memerlukan akun yang terhubung ke email agar datamu aman dan bisa dipulihkan saat ganti ponsel atau instal ulang. Gratis dan hanya sekitar satu menit.';

  @override
  String get emailGateLink => 'Tautkan email';

  @override
  String iapGemsFirstSnack(Object amount) {
    return 'Diterima +$amount 💎 — bonus ganda pembelian pertama!';
  }

  @override
  String get iapFirstBuyNote => '🎉 Pembelian pertama: 💎 dobel!';

  @override
  String get guildGiftTooltip => 'Hadiahkan 💎';

  @override
  String guildGiftTitle(Object nickname) {
    return 'Hadiahkan 💎 ke $nickname';
  }

  @override
  String guildGiftHint(Object cap, Object days) {
    return 'Maksimal $cap 💎 per hari. Penerima punya $days hari untuk mengklaim.';
  }

  @override
  String guildGiftSent(Object amount, Object nickname) {
    return 'Mengirim $amount 💎 ke $nickname';
  }

  @override
  String guildGiftInboxTitle(Object count) {
    return '🎁 Hadiah dari anggota guild ($count)';
  }

  @override
  String guildGiftFrom(Object amount, Object nickname) {
    return '$nickname · +$amount 💎';
  }

  @override
  String guildGiftClaimed(Object amount) {
    return 'Diklaim +$amount 💎';
  }

  @override
  String guildErrGiftLimit(Object receive, Object send) {
    return 'Batas hadiah hari ini tercapai (kamu bisa kirim maks $send 💎/hari; satu orang bisa menerima maks $receive 💎/hari).';
  }

  @override
  String get vipTitlePick => 'Gelar di bawah namamu';

  @override
  String get vipTitleAuto => 'Otomatis (tertinggi)';

  @override
  String get vipTitleHide => 'Sembunyikan';

  @override
  String get marketFilterWish => 'Wishlist';

  @override
  String get guildErrGemsSpend => '💎 tidak cukup.';

  @override
  String guildCreateVipDiscount(Object percent) {
    return 'Keuntungan VIP: diskon $percent% biaya membuat guild';
  }

  @override
  String get guildLbTabVip => 'VIP';

  @override
  String get guildLbVipEmpty => 'Belum ada guild dengan anggota VIP di papan.';

  @override
  String get guildLbVipNote =>
      'Total EXP VIP anggota (hanya yang sudah punya nama panggilan).';

  @override
  String guildVipExpTotal(Object exp) {
    return '$exp EXP';
  }

  @override
  String guildVipBonusLine(Object members, Object pct) {
    return 'Bonus VIP: $members anggota VIP → +$pct% pendapatan seluruh guild';
  }

  @override
  String guildVipBonusHint(Object cap, Object level, Object per) {
    return 'Tiap anggota VIP $level+ menambah +$per% pendapatan seluruh guild (maks +$cap%)';
  }

  @override
  String get reminderVipTitle => '👑 Hadiah VIP-mu menunggu';

  @override
  String get reminderVipDailyBody =>
      'Hadiah VIP harian, absen, dan misimu siap — ayo klaim!';

  @override
  String get reminderVipWeeklyBody =>
      'Hadiah VIP mingguanmu (dengan aksesori) siap!';

  @override
  String get reminderVipMonthlyBody =>
      'Hadiah VIP bulananmu tiba — hadiah besar menunggu!';

  @override
  String get reminderVipUnclaimedBody =>
      'Kamu masih punya hadiah VIP yang belum diklaim hari ini.';

  @override
  String get dealTitle => 'Penawaran hari ini';

  @override
  String dealResets(Object time) {
    return 'Berganti pukul 00:00 UTC · sisa $time';
  }

  @override
  String get dealClaimed => 'Sudah dibeli hari ini — kembali besok';

  @override
  String dealGotAccessory(Object name) {
    return 'Mendapat $name!';
  }

  @override
  String get dealUnavailable => 'Penawaran ini belum bisa dibeli sekarang.';

  @override
  String get guildBossTitle => 'Bos mingguan guild';

  @override
  String guildBossTier(Object tier) {
    return 'Tingkat $tier';
  }

  @override
  String guildBossProgress(Object damage, Object hp) {
    return '$damage / $hp damage';
  }

  @override
  String guildBossClaim(Object coins, Object gems) {
    return 'Klaim peti: +$gems 💎 +$coins Koin Guild';
  }

  @override
  String get guildBossClaimedLabel => 'Peti diklaim';

  @override
  String guildBossClaimedSnack(Object coins, Object gems) {
    return 'Peti bos: +$gems 💎 +$coins Koin Guild';
  }

  @override
  String get guildBossErrAlive => 'Bos masih hidup.';

  @override
  String get guildBossName1 => 'Naga Mutiara';

  @override
  String get guildBossName2 => 'Titan Es Serut';

  @override
  String get guildBossName3 => 'Kraken Teh Hitam';

  @override
  String get guildBossName4 => 'Beruang Puding';

  @override
  String get guildBossName5 => 'Harimau Matcha';

  @override
  String get guildBossName6 => 'Phoenix Busa Keju';

  @override
  String get accessoryVipWatch => 'Jam tangan mewah';

  @override
  String get accessoryVipLuggage => 'Koper mewah';

  @override
  String get accessoryVipBriefcase => 'Tas kerja eksekutif';

  @override
  String get accessoryVipTophat => 'Topi tinggi';

  @override
  String get accessoryVipRacecar => 'Mobil super';

  @override
  String get accessoryVipHeli => 'Helikopter';

  @override
  String get accessoryVipYacht => 'Kapal pesiar';

  @override
  String get accessoryVipJet => 'Jet pribadi';

  @override
  String get vipShopOpen => '🛍️ Toko VIP';

  @override
  String get vipShopTitle => 'Toko VIP';

  @override
  String vipCoinsLabel(Object n) {
    return 'Koin VIP: $n';
  }

  @override
  String vipShopLocked(Object level) {
    return 'Butuh VIP $level';
  }

  @override
  String get vipShopOwned => 'Dimiliki';

  @override
  String get vipShopNeedCoins => 'Koin VIP tidak cukup';

  @override
  String vipShopBoughtSnack(Object name) {
    return 'Mendapat $name!';
  }

  @override
  String get vipShopHint =>
      'Dapatkan Koin VIP dengan mengklaim hadiah VIP harian, mingguan, dan bulanan.';

  @override
  String vipBenefitSnack(Object coins, Object gems) {
    return 'Diklaim +$gems 💎 +$coins Koin VIP';
  }

  @override
  String get vipItemsTitle => 'Eksklusif VIP';

  @override
  String vipShopPrice(Object n) {
    return '$n Koin VIP';
  }

  @override
  String get vipEntryHint =>
      'Top up untuk membuka hadiah VIP harian, mingguan, dan bulanan';

  @override
  String get settingsWebsite => 'Situs web';

  @override
  String get settingsLinks => 'Situs & sosial';

  @override
  String get settingsWebGuide => 'Panduan bermain (web)';

  @override
  String get guideOnWeb => 'Panduan lengkap di situs web';

  @override
  String get webOpenFailed =>
      'Tidak bisa membuka situs web. Periksa koneksi dan coba lagi.';

  @override
  String get webBoardOpenTip => 'Lihat papan peringkat ini di web';

  @override
  String get webBoardShareTip => 'Bagikan tautan papan peringkat';

  @override
  String webBoardShareText(Object url) {
    return 'Lihat papan peringkat Boba Empire: $url';
  }

  @override
  String get settingsShareProfile => 'Bagikan profil peringkat saya';

  @override
  String profileShareText(String name, String url) {
    return 'Lihat peringkat $name di Boba Empire: $url';
  }

  @override
  String profileTitle(String name) {
    return 'Profil: $name';
  }

  @override
  String get profileBoardIncome => 'Pendapatan';

  @override
  String get profileBoardPearls => 'Mutiara';

  @override
  String get profileBoardCollection => 'Koleksi';

  @override
  String get profileBoardSpeed => 'Speedrun cerita';

  @override
  String get profileBoardVip => 'VIP';

  @override
  String get profileNoRanks => 'Belum ada di peringkat mana pun.';

  @override
  String get myProfileTitle => 'Profil saya';

  @override
  String get myProfileChangeAvatar => 'Ganti avatar';

  @override
  String get myProfileRemoveAvatar => 'Hapus foto';

  @override
  String get myProfileAvatarFail =>
      'Gagal mengunggah foto. Perlu koneksi dan akun yang terhubung email.';

  @override
  String get myProfileAvatarTooBig => 'Foto terlalu besar, pilih yang lain.';

  @override
  String get myProfileNoNickname =>
      'Belum ada nama panggilan. Buka papan peringkat untuk mengisinya.';

  @override
  String get myProfileStatStage => 'Tahap';

  @override
  String get myProfileStatEarned => 'Total pendapatan';

  @override
  String get myProfileStatStars => 'Bintang';

  @override
  String get myProfileStatAscend => 'Ascension';

  @override
  String get myProfileStatVip => 'VIP';

  @override
  String get myProfileStatCollection => 'Koleksi';

  @override
  String get myProfileStatAchievements => 'Pencapaian';

  @override
  String get trophyRoomTitle => 'Hall of fame';

  @override
  String get trophyFirstBranch => 'Cabang pertama';

  @override
  String get trophyAllBranches => 'Semua kota terjangkau';

  @override
  String get trophyMaxBranch => 'Cabang level maksimal';

  @override
  String get trophyMoon => 'Legenda Bulan';

  @override
  String get trophyAscend => 'Era pertama';

  @override
  String get trophyAscend4 => 'Empat Era ditaklukkan';

  @override
  String get trophyCollector => 'Kolektor';

  @override
  String get trophyFullCollection => 'Koleksi lengkap';

  @override
  String get trophyAchievements => 'Semua pencapaian';

  @override
  String get trophyStory => 'Cerita tamat';

  @override
  String get trophyVip => 'VIP tertinggi';

  @override
  String get trophyEarned => 'Diraih';

  @override
  String get myProfileRanks => 'Lihat peringkat saya';

  @override
  String get myProfileShare => 'Bagikan profil';

  @override
  String get avatarReport => 'Laporkan foto';

  @override
  String get avatarReportConfirm => 'Laporkan avatar ini sebagai tidak pantas?';

  @override
  String get avatarReportSent => 'Laporan terkirim. Terima kasih!';

  @override
  String get avatarReportFail =>
      'Gagal mengirim laporan. Perlu koneksi dan akun yang terhubung email.';

  @override
  String get titlePickerTitle => 'Gelar';

  @override
  String get profileGender => 'Jenis kelamin';

  @override
  String get profileGenderMale => 'Pria';

  @override
  String get profileGenderFemale => 'Wanita';

  @override
  String get profileGenderOther => 'Lainnya';

  @override
  String get profileGenderHint =>
      'Opsional, tampil di profil publik. Ketuk lagi untuk menyembunyikan.';

  @override
  String get titlePickerNone => 'Tanpa gelar';

  @override
  String get titlePickerHint =>
      'Buka lewat progres. Gelar yang dipilih tampil di profil publik (perlu akun yang terhubung email).';

  @override
  String get playerTitleTycoon => 'Bos Jaringan';

  @override
  String get playerTitleTycoonHint => 'Capai tahap 5';

  @override
  String get playerTitleMogul => 'Konglomerat';

  @override
  String get playerTitleMogulHint => 'Capai tahap 10';

  @override
  String get playerTitleLegend => 'Legenda';

  @override
  String get playerTitleLegendHint => 'Capai tahap 18';

  @override
  String get playerTitleTimewalker => 'Pengembara Waktu';

  @override
  String get playerTitleTimewalkerHint => 'Ascend minimal sekali';

  @override
  String get playerTitleStargazer => 'Pemburu Bintang';

  @override
  String get playerTitleStargazerHint => 'Miliki 50 bintang';

  @override
  String get playerTitleCollector => 'Kolektor';

  @override
  String get playerTitleCollectorHint => 'Miliki 100 aksesori';

  @override
  String get playerTitleVip => 'Bangsawan VIP';

  @override
  String get playerTitleVipHint => 'Capai VIP 5';

  @override
  String get profileViewButton => 'Profil';

  @override
  String get profileOpenWeb => 'Lihat di web';

  @override
  String get refEntry => '👥 Undang teman';

  @override
  String refEntryNote(Object gems) {
    return 'Dapatkan $gems 💎 untuk setiap teman yang bergabung';
  }

  @override
  String get refTitle => 'Undang teman';

  @override
  String get refYourCode => 'Kode undanganmu';

  @override
  String get refCopy => 'Salin kode';

  @override
  String get refCopied => 'Kode disalin';

  @override
  String get refShare => 'Bagikan';

  @override
  String refShareText(Object code) {
    return 'Main Boba Empire bareng aku! Pakai kode undangan $code untuk bonus 💎: https://bobaempiregame.com';
  }

  @override
  String refStats(Object invited, Object max, Object reached) {
    return 'Diundang: $invited/$max · mencapai target: $reached';
  }

  @override
  String refRule(Object gems, Object stage) {
    return 'Kamu dapat $gems 💎 untuk setiap teman yang mencapai tahap $stage. Temanmu juga dapat 💎 saat memasukkan kodemu.';
  }

  @override
  String refClaim(Object gems) {
    return 'Klaim +$gems 💎';
  }

  @override
  String refClaimedSnack(Object gems) {
    return 'Diklaim +$gems 💎';
  }

  @override
  String get refEnterTitle => 'Punya kode teman?';

  @override
  String get refEnterHint => 'Kode undangan';

  @override
  String get refRedeem => 'Tukar';

  @override
  String refRedeemedSnack(Object gems) {
    return 'Kode diterima: +$gems 💎';
  }

  @override
  String get refErrEmail => 'Tautkan email dulu.';

  @override
  String get refErrNotFound => 'Kode tidak ditemukan.';

  @override
  String get refErrInvalid => 'Kamu tidak bisa memakai kode ini.';

  @override
  String get refErrAlready => 'Kamu sudah memakai kode undangan.';

  @override
  String get refErrFull => 'Kode ini sudah mencapai batas undangan.';

  @override
  String get refErrNothing => 'Belum ada yang bisa diklaim.';

  @override
  String get refErrNetwork => 'Masalah jaringan, coba lagi.';

  @override
  String get vipLbOpen => 'Papan peringkat VIP';

  @override
  String get rewardsTitle => 'Dapat lebih 🎁';

  @override
  String get dailyHubTitle => 'Misi & Hadiah';

  @override
  String get dailyChip => 'Misi';

  @override
  String get dailyHubTabDaily => 'Harian';

  @override
  String get dailyHubTabWeekly => 'Mingguan';

  @override
  String get dailyHubTabRewards => 'Hadiah 🎁';

  @override
  String get rewardsChip => 'Dapat lebih';

  @override
  String rewardAutoTapName(int m) {
    return 'Ketuk otomatis $m menit';
  }

  @override
  String rewardAutoTapActive(String t) {
    return 'Aktif · sisa $t';
  }

  @override
  String rewardAutoTapVip(int n) {
    return 'VIP $n+ dapat ketuk otomatis permanen';
  }

  @override
  String rewardAutoTapHint(int n) {
    return 'Tonton iklan untuk mengetuk gelas otomatis (VIP $n+ membukanya selamanya)';
  }

  @override
  String get rewardAutoTapSnack =>
      'Ketuk otomatis aktif! Hanya menambah koin, tanpa poin Guild atau misi.';

  @override
  String get rewardX2Name => 'x2 pendapatan 24 jam';

  @override
  String rewardX2Active(int hours) {
    return 'Aktif · sisa ${hours}j';
  }

  @override
  String get rewardX2Snack => 'x2 pendapatan 24 jam aktif!';

  @override
  String rewardGemsName(int gems) {
    return 'Dapatkan $gems 💎';
  }

  @override
  String rewardTimeSkip(int hours) {
    return 'Percepat $hours jam';
  }

  @override
  String get watchAd => 'Tonton iklan';

  @override
  String get piggyName => 'Celengan';

  @override
  String get piggyBreak => 'Pecahkan';

  @override
  String piggySnack(String gems) {
    return 'Celengan: +$gems 💎';
  }

  @override
  String get iapVipTitle => 'VIP Pass (30 hari) 👑';

  @override
  String get iapVipDesc =>
      'Tanpa iklan + x2 pendapatan + 50💎/hari + batas offline+';

  @override
  String get iapVipSnack => 'VIP aktif 30 hari! 👑';

  @override
  String get genDuongDen => 'Susu Gula Aren';

  @override
  String get genBrulee => 'Teh Susu Brûlée';

  @override
  String get genCheeseFoam => 'Cheese Foam';

  @override
  String get genTraTraiCay => 'Teh Buah';

  @override
  String get genBobaVang => 'Boba Emas';

  @override
  String get genGalaxy => 'Teh Susu Galaksi';

  @override
  String get genQuantumTea => 'Teh Susu Kuantum';

  @override
  String get genAiTea => 'Teh Susu AI';

  @override
  String get genParallelTea => 'Teh Susu Alam Semesta Paralel';

  @override
  String get genNftTea => 'Teh Susu NFT';

  @override
  String get genTimeTea => 'Teh Susu Lintas Waktu';

  @override
  String get genMultidimTea => 'Teh Susu Multidimensi';

  @override
  String get genBlackholeTea => 'Teh Susu Lubang Hitam';

  @override
  String get genLightTea => 'Teh Susu Kecepatan Cahaya';

  @override
  String get genRobotTea => 'Teh Susu Robot';

  @override
  String get genHologramTea => 'Teh Susu Hologram';

  @override
  String get genLegendTea => 'Teh Susu Legendaris';

  @override
  String get genEternalTea => 'Teh Susu Abadi';

  @override
  String get stage4 => 'Bengkel Brûlée';

  @override
  String get stage5 => 'Pabrik Cheese Foam';

  @override
  String get stage6 => 'Imperium Global';

  @override
  String get stage7 => 'Penawaran Umum Saham';

  @override
  String get stage8 => 'Konglomerat';

  @override
  String get stage9 => 'Dana Investasi Global';

  @override
  String get stage10 => 'Rantai Pasok Pertanian';

  @override
  String get stage11 => 'Imperium Teknologi AI';

  @override
  String get stage12 => 'Legenda Teh Susu';

  @override
  String get stage13 => 'Akademi Teh Susu';

  @override
  String get stage14 => 'Kota Teh Susu';

  @override
  String get stage15 => 'Negara Teh Susu';

  @override
  String get stage16 => 'Aliansi Dunia';

  @override
  String get stage17 => 'Planet Teh Susu';

  @override
  String get stage18 => 'Kebenaran Teh Susu';

  @override
  String get genAcademyTea => 'Teh Susu Akademi';

  @override
  String get genScholarTea => 'Teh Susu Cendekia';

  @override
  String get genCityTea => 'Teh Susu Kota';

  @override
  String get genMetroTea => 'Teh Susu Metropolis';

  @override
  String get genNationTea => 'Teh Susu Nasional';

  @override
  String get genTreatyTea => 'Teh Susu Perjanjian';

  @override
  String get genUnionTea => 'Teh Susu Aliansi';

  @override
  String get genWorldTea => 'Teh Susu Perdamaian Dunia';

  @override
  String get genPlanetTea => 'Teh Susu Planet';

  @override
  String get genTerraformTea => 'Teh Susu Terraforming';

  @override
  String get genTruthTea => 'Teh Susu Kebenaran';

  @override
  String get genUltimateTea => 'Teh Susu Tertinggi';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsSound => 'Suara';

  @override
  String recipeGroupLocked(String name, int need, int learned) {
    return '🔒 $name — terbuka setelah kamu hafal $need resep dari grup sebelumnya ($learned/$need)';
  }

  @override
  String recipeGroupLockedFar(String name) {
    return '🔒 $name';
  }

  @override
  String recipeGroupOpened(String name) {
    return '🔓 Grup baru terbuka: $name!';
  }

  @override
  String recipeStreak(int n) {
    return '🔥 Streak ulangan: $n hari';
  }

  @override
  String get recipeStreakToday => 'Sudah mengulang hari ini ✓';

  @override
  String get recipeStreakPending =>
      'Belum mengulang hari ini — lakukan satu sesi untuk menjaga streak';

  @override
  String recipeRescueTitle(int n) {
    return 'Kamu melewatkan sehari — streak $n hari hampir hilang!';
  }

  @override
  String recipeRescueGems(int n) {
    return 'Selamatkan dengan $n 💎';
  }

  @override
  String get recipeRescueAd => 'Tonton iklan untuk menyelamatkan';

  @override
  String get recipeRescued => 'Streak diselamatkan!';

  @override
  String get recipeRescueNoGems => '💎 tidak cukup untuk menyelamatkan streak.';

  @override
  String recipeStreakGems(int n, int gems) {
    return '🔥 Streak $n hari! +$gems 💎';
  }

  @override
  String recipeStreakFeedback(int n) {
    return '🔥 Streak ulangan: $n hari';
  }

  @override
  String get recipeNotifyTitle => 'Resep minuman';

  @override
  String recipeNotifyStreak(int n) {
    return 'Streak ulangan $n harimu hampir berakhir! Lakukan satu sesi untuk menjaganya';
  }

  @override
  String recipeNotifyDue(int n) {
    return '$n resep waktunya diulang hari ini';
  }

  @override
  String get rlbTitle => 'Ahli Resep';

  @override
  String get lbrBoardRecipes => 'Ahli Resep';

  @override
  String get rlbEmpty =>
      'Belum ada siapa pun di papan. Jadilah yang pertama menguasai resep!';

  @override
  String get rlbNoMastered =>
      'Kamu belum menguasai resep apa pun, jadi belum ada di papan.';

  @override
  String rlbMastered(int n) {
    return '$n dikuasai';
  }

  @override
  String get rlbError => 'Papan peringkat gagal dimuat, coba lagi nanti.';

  @override
  String recipeMilestone(int n) {
    return '$n resep dikuasai — kamu dapat aksesori!';
  }

  @override
  String get dqRecipe => 'Selesaikan 1 sesi latihan resep';

  @override
  String wqRecipeSessions(int n) {
    return 'Selesaikan $n sesi latihan resep';
  }

  @override
  String wqRecipeLevels(int n) {
    return 'Naikkan level $n resep';
  }

  @override
  String get recipeHint => 'Petunjuk (tonton iklan)';

  @override
  String get recipeHintNoCount =>
      'Kamu memakai petunjuk, jadi soal ini tidak dihitung untuk level.';

  @override
  String get recipeDouble => 'Tonton iklan untuk melipatgandakan koin';

  @override
  String get recipeDoubled => 'Hadiah koin digandakan!';

  @override
  String get recipeTitle => 'Resep minuman';

  @override
  String get recipeEntryNote => 'Hafalkan resep, dapat hadiah';

  @override
  String get recipeEntryButton => 'Main';

  @override
  String recipeMastered(int n, int total) {
    return 'Dikuasai $n/$total';
  }

  @override
  String recipeDueToday(int n) {
    return '$n resep untuk diulang hari ini';
  }

  @override
  String get recipeAllDone =>
      'Semua sudah diulang hari ini! Kamu masih bisa berlatih (tidak dihitung untuk level).';

  @override
  String get recipePractice => 'Latihan';

  @override
  String get recipeBox0 => 'Baru';

  @override
  String get recipeBox1 => 'Mulai kenal';

  @override
  String get recipeBox2 => 'Hafal';

  @override
  String get recipeBox3 => 'Mahir';

  @override
  String get recipeReviewToday => 'Ulangi: hari ini';

  @override
  String recipeReviewIn(int n) {
    return 'Ulangi dalam $n hari';
  }

  @override
  String recipeQMissing(String name) {
    return 'Bahan apa yang kurang dari $name?';
  }

  @override
  String recipeQQuantity(String drink, String ingredient) {
    return '$drink: berapa banyak $ingredient?';
  }

  @override
  String recipeQFull(String name) {
    return 'Mana resep yang benar untuk $name?';
  }

  @override
  String get recipeCorrect => 'Benar!';

  @override
  String get recipeWrongShort => 'Belum tepat — jawaban benar ditandai.';

  @override
  String recipeLevelUp(String box, String name) {
    return '$name naik ke $box!';
  }

  @override
  String get recipePracticeOnly =>
      'Belum waktunya diulang — hanya latihan, level tidak berubah.';

  @override
  String get recipeNext => 'Berikutnya';

  @override
  String get recipeSeeResult => 'Lihat hasil';

  @override
  String get recipeResultTitle => 'Hasil';

  @override
  String recipeScore(int correct, int total) {
    return '$correct/$total benar';
  }

  @override
  String recipeLevelUps(int n) {
    return '$n resep naik level';
  }

  @override
  String recipeRewardCash(String cash) {
    return 'Hadiah: +$cash koin';
  }

  @override
  String recipeRewardBoth(String cash, int gems) {
    return 'Hadiah: +$cash koin, +$gems 💎';
  }

  @override
  String get recipeAgain => 'Latihan lagi';

  @override
  String get recipeDone => 'Selesai';

  @override
  String get recipeDisclaimer =>
      'Resep hanya referensi untuk game, bukan resep resmi merek mana pun.';

  @override
  String get recipeIngredients => 'Bahan';

  @override
  String walkerTipSnack(String amount) {
    return 'Pelanggan memberi tip +$amount koin 🧋';
  }

  @override
  String get settingsEffects => 'Efek visual';

  @override
  String get settingsEffectsAuto => 'Otomatis (sesuai perangkat)';

  @override
  String get settingsEffectsHigh => 'Tinggi';

  @override
  String get settingsEffectsMedium => 'Sedang';

  @override
  String get settingsEffectsLow => 'Rendah (hemat baterai)';

  @override
  String get settingsEffectsOff => 'Mati';

  @override
  String get settingsReset => 'Mulai ulang';

  @override
  String get settingsResetConfirm => 'Hapus semua progres dan mulai dari awal?';

  @override
  String get navHome => 'Beranda';

  @override
  String get navShop => 'Toko';

  @override
  String get navPrestige => 'Prestise';

  @override
  String get navAchievements => 'Prestasi';

  @override
  String get wheelName => 'Roda Keberuntungan 🎡';

  @override
  String get spinFree => 'Putar gratis';

  @override
  String get spinAd => 'Tonton iklan untuk memutar';

  @override
  String storyChapterLabel(int n) {
    return 'Bab $n';
  }

  @override
  String get storyContinue => 'Lanjut';

  @override
  String get storyChoosePrompt => 'Pilih jalanmu — tidak bisa dibatalkan:';

  @override
  String get storyLogTitle => 'Cerita';

  @override
  String get storyLogLocked => 'Belum terbuka';

  @override
  String storyUnlockWhen(String cond) {
    return 'Terbuka saat: $cond';
  }

  @override
  String storyUnlockAfter(String chapter) {
    return 'Terbuka setelah $chapter';
  }

  @override
  String storyCondFirst(String name) {
    return '$name pertama';
  }

  @override
  String get storyCondRival => 'Kalahkan pesaing';

  @override
  String storyCondAscension(int n, String name) {
    return '$name ke-$n';
  }

  @override
  String storyCondM3(int n, String game) {
    return 'Selesaikan level $n di $game';
  }

  @override
  String get rivalEventTitle => 'Pesaing menyerang!';

  @override
  String get rivalEventIgnore => 'Abaikan';

  @override
  String get rivalMeterAhead => 'Unggul';

  @override
  String get rivalMeterEven => 'Seimbang';

  @override
  String get rivalMeterBehind => 'Tertinggal';

  @override
  String get rivalResolvedSnack => 'Ditangani. Pesaing mundur.';

  @override
  String get rivalIgnoredSnack => 'Kamu biarkan saja — pesaing makin unggul.';

  @override
  String get navArena => 'Arena';

  @override
  String get navCompete => 'Kompetisi';

  @override
  String get arenaTitle => 'Arena';

  @override
  String get arenaIntro =>
      'Duel 1v1, 60 detik — siapa dapat Koin terbanyak menang!';

  @override
  String get arenaStartButton => 'Cari lawan';

  @override
  String get arenaModeTap => 'Balap ketuk';

  @override
  String get arenaModeMatch3 => 'Mutiara Jatuh';

  @override
  String get arenaMatch3Intro =>
      'Cocokkan 3 gambar sama selama 60 detik — raih skor lebih tinggi dari lawan untuk menang!';

  @override
  String get arenaMatch3Stuck => 'Tidak ada langkah lagi!';

  @override
  String get arenaQueueWaiting => 'Mencari lawan…';

  @override
  String get arenaCancelButton => 'Batal';

  @override
  String get arenaTapButton => 'Ketuk gelas';

  @override
  String get arenaResolving => 'Menutup pertandingan…';

  @override
  String arenaTierButton(String cost) {
    return 'Tingkatkan ×2 ($cost Koin)';
  }

  @override
  String get arenaModeRecipe => 'Duel Resep';

  @override
  String get arenaRecipeIntro =>
      'Buat 5 pesanan yang sama — total skor tertinggi menang. Kalau keduanya selesai lebih cepat, duel langsung berakhir!';

  @override
  String get arenaRecipeStart => 'Mulai meracik';

  @override
  String arenaRecipeProgress(int done, int theirs) {
    return 'Kamu: $done/5 pesanan · Lawan: $theirs/5';
  }

  @override
  String get arenaRecipeWaiting => 'Selesai! Menunggu lawan…';

  @override
  String arenaTimeLeft(int seconds) {
    return 'Sisa ${seconds}s';
  }

  @override
  String arenaOnlineCount(int count) {
    return '$count pemain online';
  }

  @override
  String get arenaYourScore => 'Skor kamu';

  @override
  String get arenaOpponentScore => 'Lawan';

  @override
  String get arenaGhostBadge =>
      '👻 Pertandingan hantu: kamu melawan rekaman pemain lain. Hadiah berkurang dan tidak dihitung di peringkat.';

  @override
  String get arenaResultWin => 'Kamu menang! 🎉';

  @override
  String get arenaResultLose => 'Kamu kalah';

  @override
  String get arenaResultDraw => 'Seri';

  @override
  String arenaResultReward(int gems) {
    return '+$gems 💎';
  }

  @override
  String get arenaCloseButton => 'Tutup';

  @override
  String get redeemTitle => 'Tukar kode hadiah';

  @override
  String get redeemHint => 'Masukkan kode';

  @override
  String get redeemButton => 'Tukar';

  @override
  String redeemSuccess(int gems) {
    return 'Berhasil ditukar +$gems 💎!';
  }

  @override
  String get redeemAlreadyClaimed => 'Kamu sudah menukar kode ini';

  @override
  String get redeemInvalid => 'Kode tidak valid';

  @override
  String get cloudSaveMenuTitle => 'Cadangkan progres';

  @override
  String cloudSaveMenuLinked(String email) {
    return 'Terhubung: $email';
  }

  @override
  String get cloudSaveMenuUnlinked =>
      'Belum terhubung — progres bisa hilang jika uninstall';

  @override
  String get cloudSaveTitle => 'Cadangkan progres';

  @override
  String get cloudSaveIntro =>
      'Hubungkan email untuk memulihkan progres jika uninstall atau ganti perangkat.';

  @override
  String get cloudSaveEmailHint => 'Email kamu';

  @override
  String get cloudSaveSendCode => 'Kirim kode';

  @override
  String cloudSaveCodeSentTo(String email) {
    return 'Kode konfirmasi terkirim ke $email';
  }

  @override
  String get cloudSaveCheckSpam =>
      'Email tidak muncul? Periksa juga folder Spam / Sampah.';

  @override
  String get cloudSaveCodeHint => 'Kode konfirmasi';

  @override
  String get cloudSaveVerify => 'Verifikasi';

  @override
  String get cloudSaveChangeEmail => 'Pakai email lain';

  @override
  String get cloudSaveResend => 'Kirim ulang kode';

  @override
  String cloudSaveResendIn(int seconds) {
    return 'Kirim ulang kode (${seconds}d)';
  }

  @override
  String get cloudSaveConflictTitle => 'Ditemukan save lain di cloud';

  @override
  String cloudSaveConflictLocal(String amount) {
    return 'Perangkat ini: $amount Koin seumur hidup';
  }

  @override
  String cloudSaveConflictCloud(String amount) {
    return 'Di cloud: $amount Koin seumur hidup';
  }

  @override
  String get cloudSaveRestoreButton => 'Pulihkan dari cloud';

  @override
  String get cloudSaveKeepLocalButton => 'Pakai perangkat ini';

  @override
  String cloudSaveLinkedStatus(String email) {
    return 'Terhubung: $email';
  }

  @override
  String get cloudSaveDisconnect => 'Putuskan';

  @override
  String get cloudSaveRetry => 'Coba lagi';

  @override
  String get leaderboardMenuTitle => 'Papan Peringkat';

  @override
  String get leaderboardTitle => 'Papan Peringkat';

  @override
  String get leaderboardNicknameIntro =>
      'Pilih nama tampilan untuk papan peringkat (bisa diganti nanti):';

  @override
  String get leaderboardNicknameHint => 'Nama kamu';

  @override
  String get leaderboardSubmit => 'Konfirmasi';

  @override
  String leaderboardYourRank(int rank) {
    return 'Peringkat kamu: #$rank';
  }

  @override
  String leaderboardStars(String stars) {
    return '$stars ⭐';
  }

  @override
  String get leaderboardEmpty =>
      'Belum ada siapa-siapa di papan peringkat — itu kamu!';

  @override
  String leaderboardRewardSnack(int gems) {
    return '🎉 Anda berada di peringkat atas! +$gems 💎';
  }

  @override
  String leaderboardRewardInfo(int top1, int top23, int top410) {
    return 'Top 1: $top1💎 · Top 2-3: $top23💎 · Top 4-10: $top410💎 — tiap 24 jam selama masih peringkat';
  }

  @override
  String get leaderboardChangeName => 'Ganti nama';

  @override
  String get leaderboardRetry => 'Coba lagi';

  @override
  String get storySpeedrunMenuTitle => 'Speedrun';

  @override
  String get storySpeedrunTitle => 'Papan Peringkat Speedrun';

  @override
  String get storySpeedrunNotCompletedYet =>
      'Anda belum menyelesaikan cerita — selesaikan Bab 18 untuk masuk peringkat.';

  @override
  String get storySpeedrunTabMain => 'Babak 1';

  @override
  String get storySpeedrunTabExt => 'Babak 2';

  @override
  String get storySpeedrunExtNotCompletedYet =>
      'Kamu belum menyelesaikan Babak 2 — selesaikan Bab 28 untuk masuk peringkat.';

  @override
  String get storySpeedrunTabExt2 => 'Babak 3';

  @override
  String get storySpeedrunExt2NotCompletedYet =>
      'Kamu belum menyelesaikan Babak 3 — selesaikan Bab 36 untuk masuk peringkat.';

  @override
  String get accessoryMenuTitle => 'Koleksi';

  @override
  String get collectionChip => 'Koleksi';

  @override
  String get accessoryInventoryTitle => 'Koleksi Aksesori';

  @override
  String accessoryInventoryOwned(int owned, int total) {
    return '$owned/$total terkumpul';
  }

  @override
  String get accessoryRarityCommon => 'Umum';

  @override
  String get accessoryRarityRare => 'Langka';

  @override
  String get accessoryRarityEpic => 'Epik';

  @override
  String get accessoryRarityLegendary => 'Legendaris';

  @override
  String get accessoryLbTitle => 'Peringkat Koleksi';

  @override
  String accessoryLbCount(int n) {
    return '$n aksesori';
  }

  @override
  String get accessoryLbTopTitle => 'Kolektor';

  @override
  String get accessoryLbTitleKing => 'Raja Aksesori';

  @override
  String get accessoryLbTitleMaster => 'Master Kolektor';

  @override
  String get accessoryLbEmpty =>
      'Belum ada yang masuk peringkat. Kumpulkan satu aksesori dan posisi teratas jadi milikmu!';

  @override
  String get accessoryLbNoOwned =>
      'Kamu belum punya aksesori apa pun — selesaikan 3 misi harian untuk berkesempatan mendapatkannya.';

  @override
  String get accessoryLbError =>
      'Tidak dapat memuat peringkat. Coba lagi nanti.';

  @override
  String get accessoryMintLeaf => 'Daun Mint';

  @override
  String get accessoryCupcake => 'Cupcake';

  @override
  String get accessoryCookie => 'Kue Kering';

  @override
  String get accessoryPottedPlant => 'Tanaman Pot';

  @override
  String get accessoryCandle => 'Lilin Aromatik';

  @override
  String get accessoryScarf => 'Syal';

  @override
  String get accessoryKite => 'Layang-layang Kertas';

  @override
  String get accessoryCap => 'Topi';

  @override
  String get accessorySeashell => 'Kerang';

  @override
  String get accessoryMask => 'Topeng';

  @override
  String get accessoryDrum => 'Drum Kecil';

  @override
  String get accessoryPalette => 'Palet Warna';

  @override
  String get accessoryCrystalBall => 'Bola Kristal';

  @override
  String get accessoryLantern => 'Lentera Antik';

  @override
  String get accessoryUnicorn => 'Unicorn Kecil';

  @override
  String get accessoryDragon => 'Naga Kecil';

  @override
  String get accessoryBalloon => 'Balon';

  @override
  String get accessoryBowtie => 'Pita Kupu-kupu';

  @override
  String get accessorySunglasses => 'Kacamata Hitam';

  @override
  String get accessoryUmbrella => 'Payung Kecil';

  @override
  String get accessoryTeapot => 'Teko Kecil';

  @override
  String get accessoryBell => 'Lonceng Kecil';

  @override
  String get accessoryRibbon => 'Pita';

  @override
  String get accessoryBookmark => 'Pembatas Buku Lucu';

  @override
  String get accessoryWindChime => 'Lonceng Angin';

  @override
  String get accessoryClover => 'Semanggi Berdaun Empat';

  @override
  String get accessoryBubble => 'Gelembung Sabun';

  @override
  String get accessorySticker => 'Stiker';

  @override
  String get accessoryYarn => 'Gulungan Benang Wol';

  @override
  String get accessoryFan => 'Kipas Kertas';

  @override
  String get accessoryBasket => 'Keranjang Anyaman';

  @override
  String get accessoryBead => 'Gelang Manik-manik';

  @override
  String get accessoryLadybug => 'Kepik Kecil';

  @override
  String get accessoryKey => 'Kunci Antik';

  @override
  String get accessoryDiamondStone => 'Batu Berlian';

  @override
  String get accessoryMusicNote => 'Not Musik';

  @override
  String get accessoryTelescope => 'Teleskop';

  @override
  String get accessoryAnchor => 'Jangkar';

  @override
  String get accessoryFeather => 'Bulu';

  @override
  String get accessoryHourglass => 'Jam Pasir';

  @override
  String get accessoryMap => 'Peta Kuno';

  @override
  String get accessoryRing => 'Cincin Kecil';

  @override
  String get accessoryMagicWand => 'Tongkat Sihir';

  @override
  String get accessoryTrident => 'Trisula';

  @override
  String get accessoryPeacock => 'Merak Kecil';

  @override
  String get accessoryComet => 'Komet';

  @override
  String get accessoryButterfly => 'Kupu-kupu Kristal';

  @override
  String get accessoryAngelWing => 'Sayap Malaikat';

  @override
  String get accessoryPhoenix => 'Phoenix';

  @override
  String get accessoryGalaxy => 'Galaksi';

  @override
  String get accessoryDonut => 'Donat';

  @override
  String get accessoryLollipop => 'Permen lolipop';

  @override
  String get accessoryPretzel => 'Pretzel';

  @override
  String get accessoryIceCream => 'Es krim cone';

  @override
  String get accessoryStrawberry => 'Stroberi';

  @override
  String get accessoryCherry => 'Ceri';

  @override
  String get accessoryLemon => 'Lemon';

  @override
  String get accessoryPeach => 'Persik';

  @override
  String get accessoryPopcorn => 'Popcorn';

  @override
  String get accessoryHoneyPot => 'Toples madu';

  @override
  String get accessoryMilkGlass => 'Segelas susu';

  @override
  String get accessoryTangerine => 'Jeruk';

  @override
  String get accessoryChestnut => 'Kastanye';

  @override
  String get accessoryMapleLeaf => 'Daun maple';

  @override
  String get accessoryCompass => 'Kompas';

  @override
  String get accessoryRocket => 'Roket';

  @override
  String get accessoryViolin => 'Biola';

  @override
  String get accessoryScroll => 'Gulungan kuno';

  @override
  String get accessoryMicrophone => 'Mikrofon';

  @override
  String get accessoryLotus => 'Teratai';

  @override
  String get accessoryJellyfish => 'Ubur-ubur';

  @override
  String get accessoryCamera => 'Kamera';

  @override
  String get accessoryShield => 'Perisai';

  @override
  String get accessoryAmphora => 'Guci kuno';

  @override
  String get accessoryRainbow => 'Pelangi';

  @override
  String get accessoryFairy => 'Peri';

  @override
  String get accessoryDiscoBall => 'Bola disko';

  @override
  String get accessoryShiningStar => 'Bintang bersinar';

  @override
  String get accessoryKraken => 'Kraken';

  @override
  String get accessoryThunderbolt => 'Petir dewa';

  @override
  String get accessoryIceCube => 'Es Batu';

  @override
  String get accessoryCroissant => 'Croissant';

  @override
  String get accessoryPancakes => 'Pancake';

  @override
  String get accessoryWaffle => 'Wafel';

  @override
  String get accessoryBagel => 'Bagel';

  @override
  String get accessoryCakeSlice => 'Potongan Kue';

  @override
  String get accessoryPie => 'Pai';

  @override
  String get accessoryCandy => 'Permen';

  @override
  String get accessoryGrapes => 'Anggur';

  @override
  String get accessoryWatermelon => 'Semangka';

  @override
  String get accessoryPineapple => 'Nanas';

  @override
  String get accessoryMango => 'Mangga';

  @override
  String get accessoryKiwi => 'Kiwi';

  @override
  String get accessoryBanana => 'Pisang';

  @override
  String get accessoryApple => 'Apel';

  @override
  String get accessoryTeddy => 'Boneka Beruang';

  @override
  String get accessoryCrayon => 'Krayon';

  @override
  String get accessoryBucket => 'Ember';

  @override
  String get accessoryGuitar => 'Gitar';

  @override
  String get accessoryTrumpet => 'Trompet';

  @override
  String get accessoryPiano => 'Piano';

  @override
  String get accessorySaxophone => 'Saksofon';

  @override
  String get accessoryBanjo => 'Banjo';

  @override
  String get accessoryMicroscope => 'Mikroskop';

  @override
  String get accessoryRingedPlanet => 'Planet Bercincin';

  @override
  String get accessoryCrescentMoon => 'Bulan Sabit';

  @override
  String get accessoryBowArrow => 'Busur dan Panah';

  @override
  String get accessoryMirror => 'Cermin';

  @override
  String get accessoryFerrisWheel => 'Bianglala';

  @override
  String get accessoryCarousel => 'Komidi Putar';

  @override
  String get accessorySwan => 'Angsa';

  @override
  String get accessoryFlamingo => 'Flamingo';

  @override
  String get accessoryOwl => 'Burung Hantu';

  @override
  String get accessoryWhale => 'Paus';

  @override
  String get accessoryCrown => 'Mahkota';

  @override
  String get accessoryCircusTent => 'Tenda Sirkus';

  @override
  String get accessoryPinata => 'Piñata';

  @override
  String get accessoryCastle => 'Kastil';

  @override
  String get accessoryGenie => 'Jin';

  @override
  String get accessoryVolcano => 'Gunung Berapi';

  @override
  String get accessoryCarrot => 'Wortel';

  @override
  String get accessoryCorn => 'Jagung';

  @override
  String get accessoryTomato => 'Tomat';

  @override
  String get accessoryAvocado => 'Alpukat';

  @override
  String get accessoryCoconut => 'Kelapa';

  @override
  String get accessoryBlueberries => 'Blueberry';

  @override
  String get accessoryPear => 'Pir';

  @override
  String get accessoryRiceBall => 'Onigiri';

  @override
  String get accessoryDumpling => 'Pangsit';

  @override
  String get accessorySushi => 'Sushi';

  @override
  String get accessoryRamen => 'Ramen';

  @override
  String get accessoryTaco => 'Taco';

  @override
  String get accessoryPizza => 'Pizza';

  @override
  String get accessoryHotDog => 'Hot Dog';

  @override
  String get accessoryFries => 'Kentang Goreng';

  @override
  String get accessoryEgg => 'Telur';

  @override
  String get accessoryBread => 'Roti';

  @override
  String get accessoryButter => 'Mentega';

  @override
  String get accessoryPuzzle => 'Kepingan Puzzle';

  @override
  String get accessoryDice => 'Dadu';

  @override
  String get accessoryChessPawn => 'Bidak Catur';

  @override
  String get accessoryDart => 'Papan Dart';

  @override
  String get accessoryBowling => 'Boling';

  @override
  String get accessoryYoYo => 'Yoyo';

  @override
  String get accessoryRollerSkate => 'Sepatu Roda';

  @override
  String get accessorySkateboard => 'Skateboard';

  @override
  String get accessorySatellite => 'Satelit';

  @override
  String get accessoryAlembic => 'Alembik';

  @override
  String get accessoryDna => 'DNA';

  @override
  String get accessoryTrophy => 'Piala';

  @override
  String get accessoryLeopard => 'Macan Tutul';

  @override
  String get accessoryElephant => 'Gajah';

  @override
  String get accessoryPanda => 'Panda';

  @override
  String get accessoryGiraffe => 'Jerapah';

  @override
  String get accessoryTurtle => 'Kura-kura';

  @override
  String get accessoryKoala => 'Koala';

  @override
  String get accessoryPenguin => 'Penguin';

  @override
  String get accessorySauropod => 'Sauropoda';

  @override
  String get accessoryMermaid => 'Putri Duyung';

  @override
  String get accessoryEagle => 'Elang';

  @override
  String get marketTitle => 'Pasar Aksesori';

  @override
  String get marketTabBrowse => 'Pasar';

  @override
  String get marketTabMine => 'Milikku';

  @override
  String get marketRecentSalesHeader => 'Baru terjual';

  @override
  String get marketMerchantTitle => 'Pedagang Mingguan';

  @override
  String get marketFilterAll => 'Semua';

  @override
  String get marketFilterMissing => 'Belum punya';

  @override
  String get marketSortPriceAsc => 'Harga terendah';

  @override
  String get marketBadgeNew => 'BARU';

  @override
  String marketNeedMore(int n) {
    return 'Kurang $n Koin Pasar';
  }

  @override
  String get marketNoFilterResults => 'Tidak ada barang yang cocok.';

  @override
  String accessoryRevealNew(String name) {
    return 'Aksesori baru: $name!';
  }

  @override
  String accessoryRevealDuplicate(String name, int gems) {
    return '$name ganda: +$gems 💎 dan 1 cadangan untuk dijual di Pasar';
  }

  @override
  String accessoryEquipHint(int n, int max) {
    return 'Dipajang $n/$max — ketuk barang yang kamu punya untuk dipajang di sekitar gelas';
  }

  @override
  String accessoryEquipFull(int max) {
    return 'Pajangan penuh ($max) — lepas satu dulu';
  }

  @override
  String get accessoryFlairHint =>
      'Tekan lama item untuk jadi lencana papan peringkat';

  @override
  String accessoryFlairSet(String name) {
    return '$name kini jadi lencana papan peringkatmu';
  }

  @override
  String get accessoryFlairCleared => 'Lencana papan peringkat dilepas';

  @override
  String get accessoryFlairFailed =>
      'Gagal memasang lencana — item belum tersinkron atau offline';

  @override
  String get marketStarterTitle => 'Paket Pemula Pasar';

  @override
  String get marketStarterBody =>
      'Dapatkan 1 aksesori Biasa + 1 cadangan untuk dijual + 10 Koin Pasar. Sekali saja.';

  @override
  String get marketStarterClaim => 'Klaim';

  @override
  String get marketStarterDone => 'Paket Pemula diklaim! Lihat Koleksimu.';

  @override
  String get marketStarterErrCap =>
      'Hadiah hari ini habis di seluruh server — kembali besok.';

  @override
  String get marketStarterErrNet =>
      'Gagal klaim — periksa koneksi lalu coba lagi.';

  @override
  String get marketIntroTitle => 'Selamat datang di Pasar!';

  @override
  String get marketIntroStep1 =>
      '1. Tukar 💎 atau koin jadi Koin Pasar (tombol Tukar) — hanya berlaku di Pasar dan tak bisa ditukar balik.';

  @override
  String get marketIntroStep2 =>
      '2. Beli aksesori yang dijual pemain lain untuk melengkapi koleksimu.';

  @override
  String get marketIntroStep3 =>
      '3. Jual cadangan di tab Milikku. Biayanya hanya 1%.';

  @override
  String get marketIntroOk => 'Mengerti';

  @override
  String get collectionTitle10 => 'Kolektor';

  @override
  String get collectionTitle25 => 'Penggemar';

  @override
  String get collectionTitle40 => 'Kolektor Ahli';

  @override
  String get collectionTitle50 => 'Legenda Koleksi';

  @override
  String get collectionTitle80 => 'Kolektor Master';

  @override
  String get collectionTitle100 => 'Kolektor Agung';

  @override
  String get collectionTitle120 => 'Raja Koleksi';

  @override
  String get collectionTitle140 => 'Bijak Koleksi';

  @override
  String get collectionTitle160 => 'Dewa Koleksi';

  @override
  String collectionTitleLabel(String title) {
    return 'Gelar: $title';
  }

  @override
  String collectionMilestoneClaim(int coins) {
    return 'Klaim +$coins';
  }

  @override
  String collectionMilestoneLocked(int count, int coins) {
    return '$count item · $coins Koin Pasar';
  }

  @override
  String collectionMilestoneDone(int coins) {
    return 'Dapat $coins Koin Pasar dan gelar baru!';
  }

  @override
  String get collectionMilestoneErrNet =>
      'Gagal klaim — periksa koneksi lalu coba lagi.';

  @override
  String get collectionSetsTitle => 'Set koleksi';

  @override
  String get seasonTitle => 'Pass Musim';

  @override
  String seasonEntrySub(int days, int tier) {
    return 'Sisa $days hari · tingkat $tier/30';
  }

  @override
  String seasonTierLine(int max, int tier) {
    return 'Tingkat $tier/$max';
  }

  @override
  String seasonDaysLeft(int days) {
    return 'Sisa $days hari';
  }

  @override
  String seasonHint(int cap) {
    return 'Dapatkan XP dari misi, minigame, Dungeon Guild, dan Arena (maks $cap XP/hari). Progres diatur ulang tiap musim — klaim hadiahmu!';
  }

  @override
  String get seasonFreeTrack => 'Gratis';

  @override
  String get seasonPremiumTrack => 'Premium';

  @override
  String seasonBuyPremium(int gems) {
    return 'Buka Premium · $gems 💎';
  }

  @override
  String get seasonPremiumOwned => '✓ Premium terbuka';

  @override
  String get seasonPremiumBought => 'Premium terbuka!';

  @override
  String get seasonNotEnoughGems => '💎 tidak cukup';

  @override
  String get seasonLbTitle => 'Peringkat Pass Musim';

  @override
  String get friendsTitle => 'Teman';

  @override
  String get friendsTabList => 'Teman';

  @override
  String get friendsTabRequests => 'Permintaan';

  @override
  String get friendsTabAdd => 'Tambah teman';

  @override
  String get friendsTabRank => 'Peringkat';

  @override
  String get friendsEmpty =>
      'Belum ada teman. Gunakan tab Tambah teman untuk mencari lewat nama panggilan.';

  @override
  String get friendsGiftSend => '🎁 Kirim hadiah';

  @override
  String get friendsGiftSentToday => 'Sudah dikirim hari ini';

  @override
  String friendsGiftSentSnack(String xu) {
    return 'Hadiah terkirim! Kamu dapat +$xu Koin';
  }

  @override
  String friendsGiftWaiting(int n) {
    return '$n hadiah dari teman menunggu';
  }

  @override
  String get friendsGiftClaim => 'Ambil';

  @override
  String friendsGiftClaimedSnack(int n, String xu) {
    return 'Menerima $n hadiah: +$xu Koin';
  }

  @override
  String get friendsRemove => 'Hapus teman';

  @override
  String friendsRemoveConfirm(String name) {
    return 'Hapus $name dari daftar teman?';
  }

  @override
  String get friendsRequestsEmpty => 'Tidak ada permintaan.';

  @override
  String get friendsAccept => 'Terima';

  @override
  String get friendsDecline => 'Tolak';

  @override
  String friendsAccepted(String name) {
    return 'Kamu kini berteman dengan $name';
  }

  @override
  String get friendsSearchHint => 'Masukkan nama panggilan yang tepat';

  @override
  String get friendsSearchButton => 'Cari';

  @override
  String get friendsSearchEmpty =>
      'Tidak ada yang ditemukan. Nama panggilan harus sama persis (tidak peka huruf besar/kecil) dan pemain harus sudah menautkan email.';

  @override
  String get friendsAddButton => 'Tambah teman';

  @override
  String get friendsRequestSent => 'Permintaan terkirim';

  @override
  String get friendsAlready => 'Kalian sudah berteman';

  @override
  String friendsStage(int n) {
    return 'Tahap $n';
  }

  @override
  String get friendsErrLimit =>
      'Daftar teman atau permintaan penuh (maks. 50 teman, 30 permintaan tertunda).';

  @override
  String get friendsErrNotFound => 'Pemain tidak ditemukan.';

  @override
  String get friendsErrAlreadySent =>
      'Hari ini kamu sudah mengirim hadiah ke teman ini.';

  @override
  String get friendsErrNetwork => 'Tidak bisa terhubung, coba lagi nanti.';

  @override
  String get friendsRetry => 'Coba lagi';

  @override
  String get friendsRankIncome => 'Pendapatan';

  @override
  String get friendsRankSeason => 'Pass Musim';

  @override
  String get friendsRankOrders => 'Seduh sesuai Pesanan';

  @override
  String get friendsRankMe => '(kamu)';

  @override
  String get friendsRankEmpty => 'Tambah teman untuk bersaing.';

  @override
  String friendShopTitle(String name) {
    return 'Kedai $name';
  }

  @override
  String get friendShopDisplay => 'Sedang dipajang';

  @override
  String get friendShopDisplayEmpty => 'Belum ada yang dipajang.';

  @override
  String get friendShopDecor => 'Dekorasi toko';

  @override
  String get friendShopCollection => 'Koleksi';

  @override
  String get friendShopProfile => 'Profil';

  @override
  String get worldBossTitle => 'Bos Dunia';

  @override
  String get worldBossHow =>
      'Bos mingguan hanya muncul pada hari MINGGU (UTC) tapi hadiahnya besar. Hari itu, setiap ketukan, detik offline, dan poin Resep menjadi damage. Setiap 20% HP yang hancur membuka hadiah untuk semua (💎 + koin); kalahkan untuk peti aksesori!';

  @override
  String worldBossHp(String cur, String max) {
    return '$cur / $max HP';
  }

  @override
  String worldBossMine(String dmg) {
    return 'Damage kamu: $dmg';
  }

  @override
  String worldBossRank(int rank) {
    return 'Peringkat #$rank';
  }

  @override
  String worldBossPlayers(int n) {
    return '$n petarung';
  }

  @override
  String worldBossEndsIn(String time) {
    return 'Bos pergi dalam $time';
  }

  @override
  String worldBossOpensIn(String time) {
    return 'Bos muncul dalam $time (Minggu)';
  }

  @override
  String get worldBossGuideTitle => 'Panduan';

  @override
  String get worldBossGuideClose => 'Tutup';

  @override
  String get worldBossTabRewards => 'Hadiah';

  @override
  String worldBossGuideSources(
    int tap,
    int off,
    int rec,
    int ad,
    int adMax,
    int auto,
  ) {
    return 'Sumber damage:\n👆 Ketuk bos atau cangkir: $tap per ketukan\n💤 Waktu offline: 1 damage per $off detik\n📖 Poin Resep: $rec per poin\n📺 Tonton iklan: +$ad (maks $adMax/hari)\n⚡ Serang otomatis: +$auto per jam';
  }

  @override
  String worldBossGuideRules(int n) {
    return 'Kamu butuh minimal $n damage untuk klaim hadiah. Setiap serangan dihitung untuk bos harian dan mingguan; bos mingguan hanya buka hari Minggu (UTC), bos harian reset pukul 0:00 UTC.';
  }

  @override
  String worldBossPhase(int pct) {
    return 'Target $pct% HP';
  }

  @override
  String get worldBossClaim => 'Klaim';

  @override
  String get worldBossClaimed => 'Diklaim';

  @override
  String get worldBossLocked => 'Belum';

  @override
  String worldBossNeedDamage(int dmg) {
    return 'Berikan minimal $dmg damage untuk klaim';
  }

  @override
  String get worldBossBoard => 'Damage tertinggi';

  @override
  String get worldBossBoardEmpty =>
      'Belum ada yang menyerang — jadilah yang pertama!';

  @override
  String worldBossClaimedSnack(int gems) {
    return 'Dapat $gems 💎 dari Bos Dunia!';
  }

  @override
  String get worldBossHit => 'Serang!';

  @override
  String get worldBossDefeated => 'Bos tumbang! 🎉';

  @override
  String get worldBossAutoTitle => '🤖 Serangan otomatis';

  @override
  String worldBossAutoDesc(int n) {
    return 'Menyerang otomatis tiap jam (+$n damage/jam) hingga minggu berakhir, bahkan saat app ditutup.';
  }

  @override
  String worldBossAutoBuy(int gems) {
    return 'Aktifkan minggu ini · 💎 $gems';
  }

  @override
  String get worldBossAutoOn => 'Aktif hingga minggu berakhir ✓';

  @override
  String get worldBossAutoSnack => 'Serangan otomatis aktif minggu ini!';

  @override
  String get worldBossNotEnoughGems => '💎 belum cukup.';

  @override
  String worldBossAdButton(int dmg, int left, int max) {
    return '📺 Tonton iklan +$dmg damage ($left/$max)';
  }

  @override
  String worldBossAdSnack(int dmg) {
    return '+$dmg damage ke bos! 💥';
  }

  @override
  String get worldBossAdNone => 'Iklan hari ini sudah habis.';

  @override
  String get worldBossDailyName => '🧟 Monster Frankenstein';

  @override
  String get worldBossTabDay => 'Bos harian';

  @override
  String get worldBossTabWeek => 'Bos mingguan';

  @override
  String worldBossDayXu(int min) {
    return '$min mnt pendapatan';
  }

  @override
  String get worldBossDayHow =>
      'Bos harian lebih kecil dan berganti tiap hari (00:00 UTC). Setiap damage dihitung untuk bos harian DAN mingguan. Capai target untuk pendapatan, kalahkan untuk 💎.';

  @override
  String worldBossDayClaimedSnack(String xu) {
    return 'Dapat $xu koin dari bos harian!';
  }

  @override
  String get worldBossName0 => '🐺 Serigala Mutiara';

  @override
  String get worldBossName1 => '🐺 Serigala Gula Aren';

  @override
  String get worldBossName2 => '🐺 Serigala Matcha';

  @override
  String get worldBossName3 => '🐺 Serigala Teh Pahit';

  @override
  String get worldBossName4 => '🐺 Serigala Susu';

  @override
  String get worldBossName5 => '🐺 Serigala Jeli Kelapa';

  @override
  String get worldBossName6 => '🐺 Serigala Api Cabai';

  @override
  String get worldBossName7 => '🐺 Serigala Raja Boba';

  @override
  String get branchTitle => 'Cabang';

  @override
  String get branchIntro =>
      'Buka cabang di berbagai kota: tiap cabang menghasilkan pendapatan sendiri (hingga 8 jam, termasuk offline) sebagai porsi dari pendapatan kedai utama. Ketuk Ambil — kadang ada jam sibuk ×3!';

  @override
  String get branchCollectAll => 'Ambil';

  @override
  String branchPendingTotal(String xu) {
    return 'Menunggu: $xu koin';
  }

  @override
  String branchCollected(String xu) {
    return 'Dapat $xu koin dari cabang!';
  }

  @override
  String branchRush(int n) {
    return 'Jam sibuk ×3 di $n cabang! 🔥';
  }

  @override
  String get branchSetsTitle => 'Koleksi cabang';

  @override
  String get branchSetsHint =>
      'Buka semua cabang di satu benua, lalu maksimalkan semuanya (hadiah dua kali lipat). Tiap tingkat diklaim sekali.';

  @override
  String get branchSetAll => 'Seluruh dunia';

  @override
  String get branchSetTier1 => 'Semua dibuka';

  @override
  String get branchSetTier2 => 'Level maks.';

  @override
  String branchSetReward(int gems, String hours) {
    return '$gems 💎 + ${hours}j pendapatan';
  }

  @override
  String get branchSetClaim => 'Klaim';

  @override
  String branchSetClaimed(int gems) {
    return 'Klaim $gems 💎!';
  }

  @override
  String get branchManagerTitle => 'Manajer cabang';

  @override
  String branchManagerDesc(int mins, int hours) {
    return 'Otomatis mengumpulkan semua cabang tiap $mins menit saat bermain dan menyimpan hingga $hours jam saat Anda pergi.';
  }

  @override
  String branchManagerActive(int days) {
    return 'Sisa sekitar $days hari kontrak.';
  }

  @override
  String get branchManagerNone => 'Belum menyewa manajer.';

  @override
  String branchManagerHire(int days, int gems) {
    return 'Sewa $days hari · $gems 💎';
  }

  @override
  String get branchManagerFail =>
      '💎 tidak cukup atau kontrak sudah maksimal 30 hari.';

  @override
  String get branchEvent0 => 'Festival';

  @override
  String get branchEvent1 => 'Rombongan turis';

  @override
  String get branchEvent2 => 'Kunjungan bintang';

  @override
  String branchEventBody(String type, String hours) {
    return '$type! Ambil pendapatan $hours jam (berakhir dalam beberapa jam).';
  }

  @override
  String get branchEventClaim => 'Klaim';

  @override
  String branchEventClaimed(String xu) {
    return 'Dapat $xu koin dari acara!';
  }

  @override
  String get branchSpecTitle => 'Spesialisasi (level maks.)';

  @override
  String get branchSpecExport => '🚢 Ekspor: +25% saat dikumpulkan';

  @override
  String get branchSpecTourism => '🧳 Wisata: +20% peluang jam sibuk';

  @override
  String branchSpecRespec(int gems) {
    return 'Pilihan pertama gratis, mengganti butuh $gems 💎.';
  }

  @override
  String get branchSpecFail => '💎 tidak cukup untuk mengganti.';

  @override
  String get branchSkinTitle => 'Tema peta';

  @override
  String get branchSkin0 => 'Klasik';

  @override
  String get branchSkin1 => 'Musim dingin';

  @override
  String get branchSkin2 => 'Tahun Baru Imlek';

  @override
  String get branchSkin3 => 'Sakura';

  @override
  String get branchQuestTitle => 'Misi cabang';

  @override
  String get branchQuestHint =>
      'Reset harian (00.00 UTC). Pengumpulan otomatis manajer tidak dihitung.';

  @override
  String branchQuest0(int n) {
    return 'Kumpulkan pendapatan $n kali';
  }

  @override
  String branchQuest1(int n) {
    return 'Alami jam sibuk $n kali';
  }

  @override
  String branchQuest2(int n) {
    return 'Upgrade cabang $n kali';
  }

  @override
  String branchQuest3(int n) {
    return 'Klaim $n acara cabang';
  }

  @override
  String get branchQuestAll => 'Selesaikan keempat misi';

  @override
  String branchEmpireBonus(int lvl, String pct) {
    return 'Total level cabang $lvl → +$pct% pendapatan toko utama (tetap saat Waralaba)';
  }

  @override
  String prestigeBranchKept(int lvl, String pct) {
    return '✅ Cabang TETAP ADA (level $lvl → +$pct% pendapatan toko utama).';
  }

  @override
  String branchStallsTitle(int pct) {
    return 'Kios (+$pct% pendapatan per level)';
  }

  @override
  String get branchStall0 => 'Kios teh';

  @override
  String get branchStall1 => 'Kios topping';

  @override
  String get branchStall2 => 'Pengantaran';

  @override
  String branchStallLocked(int lvl) {
    return 'butuh cabang level $lvl';
  }

  @override
  String get branchLbTitle => 'Peringkat cabang';

  @override
  String get branchLbEmpty =>
      'Belum ada yang di peringkat cabang. Buka cabang pertama lalu buka lagi peringkat ini (perlu akun yang terhubung email).';

  @override
  String branchLbRow(int lvl, int open, int total) {
    return '$lvl level · $open/$total kota';
  }

  @override
  String branchRouteBtn(int n) {
    return 'Rute ($n)';
  }

  @override
  String get branchRouteTitle => 'Rute dagang';

  @override
  String branchRouteDesc(int same, int cross, int max) {
    return 'Hubungkan 2 cabang yang terbuka: keduanya mendapat +$same% pendapatan per level (+$cross% beda benua, harga dua kali lipat). Tiap cabang maks. $max rute.';
  }

  @override
  String get branchRouteNone => 'Belum ada rute.';

  @override
  String branchRouteLevel(int level, int max, int pct) {
    return 'Level $level/$max · +$pct% pendapatan di kedua cabang';
  }

  @override
  String get branchRouteNewTitle => 'Buka rute baru';

  @override
  String get branchRoutePickA => 'Dari';

  @override
  String get branchRoutePickB => 'Ke';

  @override
  String branchRouteOpen(String cost) {
    return 'Buka rute · $cost koin';
  }

  @override
  String branchRouteUpgrade(String cost) {
    return 'Tingkatkan · $cost koin';
  }

  @override
  String get branchRouteMax => 'Maks.';

  @override
  String get branchRouteFail => 'Koin kurang atau tidak bisa terhubung.';

  @override
  String get branchNothing => 'Belum ada yang bisa diambil.';

  @override
  String branchLevel(int lvl, int max) {
    return 'Level $lvl/$max';
  }

  @override
  String branchRate(String pct) {
    return '+$pct% pendapatan/detik';
  }

  @override
  String branchPending(String xu) {
    return 'Menunggu: $xu koin';
  }

  @override
  String get branchFull => 'Penuh — ambil sebelum terbuang!';

  @override
  String branchOpen(String cost) {
    return 'Buka · $cost';
  }

  @override
  String branchUpgrade(String cost) {
    return 'Tingkatkan · $cost';
  }

  @override
  String branchPayback(String time) {
    return 'Balik modal ~$time';
  }

  @override
  String get branchMaxed => 'Maksimum';

  @override
  String branchNeedStage(int stage) {
    return 'Capai tahap $stage untuk membuka';
  }

  @override
  String branchGala(String xu) {
    return 'Pembukaan! Bonus $xu koin 🎉';
  }

  @override
  String get branchNotEnough => 'Koin belum cukup.';

  @override
  String get branchCitySaigon => 'Saigon';

  @override
  String get branchCityHanoi => 'Hanoi';

  @override
  String get branchCityTokyo => 'Tokyo';

  @override
  String get branchCitySeoul => 'Seoul';

  @override
  String get branchCityBangkok => 'Bangkok';

  @override
  String get branchCityParis => 'Paris';

  @override
  String get branchCityNewyork => 'New York';

  @override
  String get branchCityDubai => 'Dubai';

  @override
  String get branchCityDanang => 'Da Nang';

  @override
  String get branchCitySingapore => 'Singapura';

  @override
  String get branchCityHongkong => 'Hong Kong';

  @override
  String get branchCitySydney => 'Sydney';

  @override
  String get branchCityIstanbul => 'Istanbul';

  @override
  String get branchCityLondon => 'London';

  @override
  String get branchCityRio => 'Rio de Janeiro';

  @override
  String get branchCityCairo => 'Kairo';

  @override
  String get branchCityMoon => 'Bulan';

  @override
  String branchCount(int n, int total) {
    return '$n/$total cabang dibuka';
  }

  @override
  String branchPerkCap(String v) {
    return 'Gudang +$v jam';
  }

  @override
  String branchPerkRush(String v) {
    return 'Peluang jam sibuk +$v%';
  }

  @override
  String branchPerkCollect(String v) {
    return 'Koleksi +$v% koin';
  }

  @override
  String branchPerkDiscount(String v) {
    return 'Harga cabang −$v%';
  }

  @override
  String branchPerkRate(String v) {
    return 'Pendapatan semua cabang +$v%';
  }

  @override
  String get branchPerkMax => 'di level maks';

  @override
  String get branchPerkHint =>
      'Setiap cabang punya efek khas yang naik seiring level (penuh di level 10) dan menumpuk antar kota.';

  @override
  String get branchViewMap => 'Peta';

  @override
  String get branchViewList => 'Daftar';

  @override
  String get branchContAsia => 'Asia';

  @override
  String get branchContEurope => 'Eropa';

  @override
  String get branchContAfrica => 'Afrika';

  @override
  String get branchContNorthAmerica => 'Amerika Utara';

  @override
  String get branchContSouthAmerica => 'Amerika Selatan';

  @override
  String get branchContOceania => 'Oseania';

  @override
  String get raidTab => 'Serbuan';

  @override
  String raidIntro(int n) {
    return 'Kirim pasukan ke kedai teman! Hasil ditentukan kekuatan kedai (item pajangan + tahap) dan keberuntungan. Tidak ada yang kehilangan koin: menang dapat hadiah besar, diblokir pembela yang dapat. $n serbuan per hari, satu per teman.';
  }

  @override
  String raidLeft(int n) {
    return 'Sisa $n serbuan hari ini';
  }

  @override
  String get raidButton => 'Serbu';

  @override
  String raidPower(int n) {
    return 'Kekuatan kedai: $n';
  }

  @override
  String raidChance(int pct) {
    return 'Peluang menang ~$pct%';
  }

  @override
  String raidWin(String xu) {
    return 'Serbuan berhasil! 🎉 +$xu koin';
  }

  @override
  String raidBlocked(String xu) {
    return 'Terblokir! 🛡️ Hiburan +$xu koin';
  }

  @override
  String raidLogWin(String name) {
    return '$name berhasil menyerbu kedaimu';
  }

  @override
  String raidLogBlocked(String name) {
    return 'Kamu memblokir $name! 🛡️';
  }

  @override
  String get raidLogEmpty => 'Belum ada yang menyerbu kedaimu.';

  @override
  String raidClaimDefense(int n) {
    return 'Klaim hadiah pertahanan ($n)';
  }

  @override
  String raidDefenseSnack(String xu) {
    return 'Dapat $xu koin dari pertahanan!';
  }

  @override
  String get friendsErrRaidLimit => 'Serbuan hari ini habis.';

  @override
  String get friendsErrRaidAlready => 'Kamu sudah menyerbu kedai ini hari ini.';

  @override
  String get seasonLbEmpty =>
      'Belum ada siapa pun di papan musim ini. Kumpulkan XP Pass lalu buka lagi untuk masuk (perlu akun terhubung email).';

  @override
  String get playerTitleChampion => 'Juara Musim';

  @override
  String get playerTitleChampionHint => 'Klaim hadiah top 3 Pass Musim';

  @override
  String get seasonRewardTitle => 'Hadiah musim lalu';

  @override
  String seasonRewardLine(int rank) {
    return 'Kamu finis #$rank di peringkat Pass Musim lalu!';
  }

  @override
  String seasonRewardClaim(int gems) {
    return 'Klaim $gems 💎';
  }

  @override
  String seasonRewardGot(int gems) {
    return 'Dapat $gems 💎 hadiah musim!';
  }

  @override
  String get seasonRewardFail => 'Gagal klaim hadiah. Coba lagi nanti.';

  @override
  String get seasonItemsTitle =>
      'Eksklusif Pass Musim (tingkat 20 gratis · tingkat 30 Premium)';

  @override
  String get accessorySeasonSakura => 'Sakura Musim';

  @override
  String get accessorySeasonPaperLantern => 'Lampion Musim';

  @override
  String get accessorySeasonSunflower => 'Bunga Matahari Musim';

  @override
  String get accessorySeasonIsland => 'Pulau Tropis Musim';

  @override
  String get accessorySeasonAutumnLeaf => 'Daun Musim Gugur';

  @override
  String get accessorySeasonMoonView => 'Melihat Bulan Musim';

  @override
  String get accessorySeasonSnowflake => 'Kepingan Salju Musim';

  @override
  String get accessorySeasonMountain => 'Puncak Musim';

  @override
  String seasonGot(String text) {
    return 'Dapat $text';
  }

  @override
  String get dailyItemTitle => 'Item hari ini';

  @override
  String get dailyItemNew => 'Baru untuk koleksimu';

  @override
  String get dailyItemOwned => 'Sudah punya — dapat cadangan';

  @override
  String collectionSetDone(int coins) {
    return 'Dapat $coins Koin Pasar untuk set ini!';
  }

  @override
  String marketPriceLast(int n) {
    return 'Terjual terakhir: $n';
  }

  @override
  String marketPriceLowest(int n) {
    return 'Termurah dijual: $n';
  }

  @override
  String marketPriceAvg(int n) {
    return 'Rata-rata 7 hari: $n';
  }

  @override
  String get marketWishAdd => 'Tambah ke daftar keinginan';

  @override
  String get marketWishRemove => 'Hapus dari daftar keinginan';

  @override
  String marketWishFull(int max) {
    return 'Daftar keinginan penuh ($max item)';
  }

  @override
  String marketFeeFreeNote(int proceeds) {
    return 'Gratis akhir pekan: kamu menerima penuh $proceeds Koin Pasar';
  }

  @override
  String get marketWeekendBanner =>
      '🎉 Akhir pekan: biaya Pasar 0% & peluang aksesori langka naik!';

  @override
  String collectionPeekTitle(String name) {
    return 'Koleksi $name';
  }

  @override
  String get collectionPeekError => 'Gagal memuat koleksi — coba lagi nanti.';

  @override
  String get collectionShareTooltip => 'Pamerkan koleksi';

  @override
  String collectionShareText(int owned, int total, String items) {
    return 'Aku sudah mengoleksi $owned/$total aksesori di Boba Empire! $items';
  }

  @override
  String get collectionShareCopied => 'Tersalin — tempel di chat untuk pamer!';

  @override
  String get collectionCardTitle => 'Kartu koleksi';

  @override
  String get collectionShareImage => 'Bagikan gambar';

  @override
  String get collectionShareCopy => 'Salin teks';

  @override
  String get collectionShareFailed => 'Gagal membagikan — coba salin teksnya.';

  @override
  String whatsNewTitle(String version) {
    return 'Yang baru di $version';
  }

  @override
  String get whatsNewTodo =>
      '👉 Layar utama menyarankan hal terbaik untuk dilakukan, cukup satu ketukan';

  @override
  String get whatsNewStage4 =>
      '⭐ Tahap 4 jadi 5 kali lebih murah, dengan pengingat saat waktunya Prestise';

  @override
  String get whatsNewFestivals =>
      '🎉 Segera hadir 3 festival baru dengan 12 aksesori eksklusif: Songkran, Hari Bubble Tea, dan Festival Musim Panas';

  @override
  String get whatsNewLater => 'Nanti';

  @override
  String get whatsNewOpen => 'Coba';

  @override
  String marketWallet(int n) {
    return '$n Koin Pasar';
  }

  @override
  String get marketError => 'Tidak dapat memuat pasar. Coba lagi nanti.';

  @override
  String get marketEmptyBrowse => 'Belum ada yang menjual apa pun.';

  @override
  String get marketBuyButton => 'Beli';

  @override
  String get marketBoughtToast => 'Berhasil dibeli!';

  @override
  String marketConfirmBuy(int price) {
    return 'Beli seharga $price Koin Pasar?';
  }

  @override
  String marketPriceTag(int price) {
    return '$price Koin Pasar';
  }

  @override
  String get marketMyListingsHeader => 'Daftar jualanmu';

  @override
  String get marketEmptyMine => 'Kamu belum menjual apa pun.';

  @override
  String marketExpiresIn(String t) {
    return 'Kedaluwarsa dalam $t';
  }

  @override
  String marketListExpiryNote(int days) {
    return 'Iklan bertahan maksimal $days hari; saat kedaluwarsa, item kembali ke inventarismu.';
  }

  @override
  String marketExpiredToast(int n) {
    return '$n iklan kedaluwarsa dikembalikan ke inventarismu.';
  }

  @override
  String get swapTab => 'Tukar';

  @override
  String get swapCreate => 'Buat penawaran';

  @override
  String get swapCreateOk => 'Posting penawaran';

  @override
  String swapIntro(int days) {
    return 'Tukar item dengan item lain bersama pemain lain — tanpa Koin Pasar. Itemmu ditahan sampai ada yang menerima (maks. $days hari; kembali ke inventaris jika kedaluwarsa).';
  }

  @override
  String get swapEmpty => 'Belum ada penawaran tukar. Buat yang pertama!';

  @override
  String get swapMine => 'Penawaran tukarku';

  @override
  String get swapMineEmpty => 'Kamu belum memposting penawaran.';

  @override
  String get swapGive => 'Beri';

  @override
  String get swapWant => 'Mau';

  @override
  String get swapAccept => 'Tukar';

  @override
  String get swapNeedItem => 'Item belum ada';

  @override
  String get swapCancel => 'Batalkan';

  @override
  String get swapPickGive => 'Pilih item yang kamu beri';

  @override
  String get swapPickWant => 'Pilih item yang kamu mau';

  @override
  String get swapPickSearch => 'Cari berdasarkan nama';

  @override
  String get swapPickNone => 'Tidak ada item.';

  @override
  String swapMaxNote(int n) {
    return 'Maksimal $n penawaran sekaligus.';
  }

  @override
  String get swapConfirmTitle => 'Konfirmasi tukar';

  @override
  String swapConfirmBody(String give, String want) {
    return 'Kamu dapat $give dan memberi $want?';
  }

  @override
  String get swapCreatedToast => 'Penawaran tukar diposting!';

  @override
  String swapDoneToast(String name) {
    return 'Berhasil tukar! Kamu menerima $name.';
  }

  @override
  String get swapCancelledToast =>
      'Penawaran dibatalkan, item kembali ke inventaris.';

  @override
  String swapCollectedToast(int n) {
    return '$n item dari tukar kembali ke inventarismu.';
  }

  @override
  String get swapErrNotOwned =>
      'Kamu belum punya item ini (buka ulang Pasar untuk sinkron).';

  @override
  String get swapErrNotOwnedWant => 'Kamu tidak punya item yang mereka mau.';

  @override
  String swapErrTooMany(int n) {
    return 'Penawaran terbukamu terlalu banyak (maks. $n).';
  }

  @override
  String get swapErrNotOpen =>
      'Penawaran ini baru saja diterima atau dibatalkan — daftar diperbarui.';

  @override
  String get swapErrOwn => 'Tidak bisa menerima penawaran sendiri.';

  @override
  String get swapErrInvalid => 'Penawaran tidak valid.';

  @override
  String get swapErrNetwork => 'Tidak bisa terhubung, coba lagi nanti.';

  @override
  String get marketCancelButton => 'Batalkan penjualan';

  @override
  String get marketCancelledToast => 'Penjualan dibatalkan.';

  @override
  String marketExtendButton(int days) {
    return 'Perpanjang $days hari lagi (tonton iklan)';
  }

  @override
  String get marketExtendedToast => 'Penjualan diperpanjang.';

  @override
  String essenceEarned(int n) {
    return '+$n 🧪 Esensi';
  }

  @override
  String get masteryTitle => 'Penguasaan';

  @override
  String masteryEssence(int n) {
    return '🧪 $n Esensi';
  }

  @override
  String get masteryHint =>
      'Dapatkan Esensi dari mini-game, lalu tingkatkan Penguasaan untuk menambah pendapatan tiap tahap. Tetap ada setelah Waralaba.';

  @override
  String masteryBonus(String pct) {
    return '+$pct% pendapatan';
  }

  @override
  String masteryBuy(int cost) {
    return 'Tingkatkan · $cost 🧪';
  }

  @override
  String get masteryMaxed => 'Maks';

  @override
  String get guildDungeonTitle => 'Dungeon Guild';

  @override
  String guildDungeonCardSub(int cleared) {
    return '$cleared/3 tahap selesai';
  }

  @override
  String guildDungeonStage(int n) {
    return 'Tahap $n/3';
  }

  @override
  String get guildDungeonBarTap => 'Ketukan';

  @override
  String get guildDungeonBarOff => 'Jaga malam';

  @override
  String get guildDungeonBarRec => 'Resep';

  @override
  String get guildDungeonRoleTap => 'Pengetuk';

  @override
  String get guildDungeonRoleOff => 'Penjaga Malam';

  @override
  String get guildDungeonRoleRec => 'Koki';

  @override
  String get guildDungeonRoleHeader => 'Peranmu minggu ini';

  @override
  String get guildDungeonRoleHint =>
      'Kontribusi sesuai perannya dihitung ×1,5. Peran bisa diganti sekali seminggu.';

  @override
  String get guildDungeonRoleLockedNote =>
      'Kamu sudah memakai ganti peran minggu ini.';

  @override
  String get guildDungeonNoRole => 'Belum ada peran — pilih satu untuk ×1,5.';

  @override
  String get guildDungeonHint =>
      'Ketiga bar harus penuh untuk menyelesaikan tahap; kelebihan satu bar tidak menutup yang lain.';

  @override
  String guildDungeonHours(String n) {
    return '$n jam';
  }

  @override
  String get guildDungeonCleared => 'Selesai';

  @override
  String guildDungeonClaim(int coins) {
    return 'Klaim · $coins Koin Guild';
  }

  @override
  String guildDungeonClaimFinal(int coins, int gems) {
    return 'Klaim · $coins Koin Guild + $gems 💎 + peti';
  }

  @override
  String get guildDungeonClaimed => 'Diklaim';

  @override
  String get guildDungeonNeedMin =>
      'Berkontribusilah sedikit (ketukan, waktu offline, atau resep) untuk klaim hadiah.';

  @override
  String guildDungeonClaimedSnack(int coins, int gems) {
    return 'Hadiah tahap: +$coins Koin Guild, +$gems 💎';
  }

  @override
  String guildDungeonClaimedSnackChest(int coins, int gems, String item) {
    return 'Hadiah tahap: +$coins Koin Guild, +$gems 💎, $item';
  }

  @override
  String get guildDungeonBoard => 'Kontribusi anggota';

  @override
  String get guildDungeonErrLocked => 'Guild belum menyelesaikan tahap ini.';

  @override
  String get guildDungeonErrRoleLocked =>
      'Kamu sudah mengganti peran sekali minggu ini.';

  @override
  String get guildDungeonNudgeTooltip => 'Colek di chat';

  @override
  String guildDungeonNudge(String bar) {
    return 'bar $bar masih kurang, bantu ya!';
  }

  @override
  String get refineTooltip => 'Asah';

  @override
  String get refineButton => 'Asah';

  @override
  String refineLevelLabel(int level, int max) {
    return 'Level $level/$max';
  }

  @override
  String refinePoints(String from, String to) {
    return 'Poin set: $from → $to';
  }

  @override
  String refineCostSpares(int have, int need) {
    return 'Duplikat item ini: $have/$need';
  }

  @override
  String refineCostEssence(int have, int need) {
    return '🧪 Esensi: $have/$need';
  }

  @override
  String get refineMaxed => 'Level maksimum tercapai';

  @override
  String refineDone(int level) {
    return 'Diasah ke level $level';
  }

  @override
  String get refineNote =>
      'Tiap level menambah 25% poin item di set, tanpa menaikkan batas keluarga. Level tidak ikut berpindah saat item dijual atau ditukar.';

  @override
  String get refineErrSpares => 'Duplikat item ini belum cukup.';

  @override
  String get refineErrEssence => 'Esensi belum cukup.';

  @override
  String get loadoutTitle => 'Perlengkapan';

  @override
  String get loadoutHint =>
      'Tiap keluarga memberi satu buff: 🔥 ketukan · ✨ pendapatan · 🌿 offline · 💎 biaya upgrade. Pakai beberapa dari satu keluarga untuk combo.';

  @override
  String get loadoutEmpty =>
      'Belum ada buff. Ketuk item di koleksimu untuk memakainya.';

  @override
  String loadoutBuffTap(String pct) {
    return '🔥 Ketukan +$pct%';
  }

  @override
  String loadoutBuffIncome(String pct) {
    return '✨ Pendapatan +$pct%';
  }

  @override
  String loadoutBuffOffline(String pct) {
    return '🌿 Offline +$pct%';
  }

  @override
  String loadoutBuffDiscount(String pct) {
    return '💎 Biaya upgrade −$pct%';
  }

  @override
  String loadoutComboSuffix(String mult) {
    return ' · combo ×$mult';
  }

  @override
  String loadoutLockNote(int minutes) {
    return '🔒 Pergantian terkunci: $minutes mnt lagi';
  }

  @override
  String get loadoutLockedTitle => 'Perlengkapan terkunci';

  @override
  String loadoutLockedBody(int minutes) {
    return 'Kamu baru saja mengganti perlengkapan. $minutes menit lagi baru bisa melepas atau menukar lagi (mengisi slot kosong selalu boleh). Buka kunci sekarang?';
  }

  @override
  String get loadoutUnlockAd => 'Tonton iklan untuk membuka';

  @override
  String get loadoutUnlockFree => 'Buka kunci';

  @override
  String get loadoutUnlockedToast => 'Terbuka — silakan ganti!';

  @override
  String loadoutRemoveTitle(String name) {
    return 'Lepas $name?';
  }

  @override
  String loadoutRemoveBody(int minutes) {
    return 'Setelah dilepas, kamu tidak bisa melepas atau menukar item lain selama $minutes menit (mengisi slot kosong tetap boleh).';
  }

  @override
  String get loadoutRemoveConfirm => 'Lepas';

  @override
  String get loadoutFamilyTap => 'Semangat · menaikkan nilai ketukan';

  @override
  String get loadoutFamilyIncome => 'Kilau · menaikkan pendapatan otomatis';

  @override
  String get loadoutFamilyOffline =>
      'Ketenangan · menaikkan pendapatan offline';

  @override
  String get loadoutFamilyDiscount => 'Keanggunan · upgrade lebih murah';

  @override
  String get marketSellableHeader => 'Aksesori yang bisa dijual';

  @override
  String get marketEmptySellable => 'Kamu belum punya aksesori untuk dijual.';

  @override
  String get marketListedToast => 'Berhasil dijual!';

  @override
  String get marketListButton => 'Jual';

  @override
  String get marketPriceLabel => 'Harga (Koin Pasar)';

  @override
  String marketListFeeNote(int proceeds, int fee) {
    return 'Kamu akan menerima $proceeds Koin Pasar setelah biaya pasar 1% (−$fee)';
  }

  @override
  String get marketConvertButton => 'Tukar';

  @override
  String get marketConvertTitle => 'Tukar jadi Koin Pasar';

  @override
  String get marketConvertAmountLabel => 'Jumlah Koin Pasar yang diinginkan';

  @override
  String marketConvertCostGems(String cost) {
    return 'Biaya: $cost 💎';
  }

  @override
  String marketConvertCostMoney(String cost) {
    return 'Biaya: $cost 💰';
  }

  @override
  String get marketConvertSuccessToast => 'Berhasil ditukar!';

  @override
  String get marketConvertFailToast =>
      'Penukaran gagal, saldo tidak cukup atau error jaringan.';

  @override
  String get storySpeedrunEmpty =>
      'Belum ada yang menyelesaikan cerita — jadilah yang pertama!';

  @override
  String get arenaLeaderboardMenuTitle => 'Papan Peringkat PK';

  @override
  String get arenaLeaderboardTitle => 'Papan Peringkat PK';

  @override
  String get arenaLeaderboardNotPlayedYet =>
      'Kamu belum bertanding di Arena — menangkan satu pertandingan untuk muncul di sini.';

  @override
  String arenaLeaderboardRecord(int wins, int losses) {
    return '${wins}M - ${losses}K';
  }

  @override
  String get ascensionTitle => 'Ascension';

  @override
  String get ascensionOpen => 'Ascension ⏳';

  @override
  String get ascensionIntro =>
      'Tukar semua Bintang dan perk Toko Bintang dengan ⏳ Poin Ascension — perk permanen yang lebih kuat. Kamu mulai dari awal.';

  @override
  String ascensionProgress(int percent) {
    return 'Progres untuk membuka: $percent%';
  }

  @override
  String get ascensionPointsNow => 'Poin dimiliki';

  @override
  String get ascensionPointsGain => 'Didapat jika ascend';

  @override
  String ascensionPointsValue(int points) {
    return '$points ⏳';
  }

  @override
  String get ascensionWarning =>
      '⚠️ Reset Bintang, semua perk Toko Bintang, Koin, level upgrade, dan tahap. Menyimpan 💎, pencapaian, dan cerita. Bintang di papan peringkat jadi 0 (peringkat total pendapatan tidak berubah).';

  @override
  String ascensionConfirm(int points) {
    return 'Ascend (+$points ⏳)';
  }

  @override
  String get ascensionNotEnough => 'Belum tersedia';

  @override
  String ascensionSuccess(int points) {
    return 'Era baru dimulai! +$points ⏳';
  }

  @override
  String get ascensionShopTitle => 'Perk Ascension ⏳';

  @override
  String ascensionShopSpendable(int points) {
    return '$points ⏳ untuk dibelanjakan';
  }

  @override
  String ascensionCost(int cost) {
    return '$cost ⏳';
  }

  @override
  String get ascensionMaxed => 'Maks';

  @override
  String get ascensionIncomeName => 'Sumber energi';

  @override
  String ascensionIncomeDesc(int percent) {
    return '+$percent% pendapatan per level';
  }

  @override
  String get ascensionStarBonusName => 'Bintang gemilang';

  @override
  String ascensionStarBonusDesc(int percent) {
    return '+$percent% kekuatan per Bintang, per level';
  }

  @override
  String get ascensionStarGainName => 'Bintang melimpah';

  @override
  String ascensionStarGainDesc(int percent) {
    return '+$percent% kecepatan dapat Bintang, per level';
  }

  @override
  String get achAscend => 'Ascend untuk pertama kali';

  @override
  String get dailyQuestsTitle => 'Misi harian';

  @override
  String get dailyQuestsChip => 'Misi';

  @override
  String get chHeader => '🔥 Tantangan (sulit — hadiah besar)';

  @override
  String chCat(int n) {
    return 'Tangkap $n kucing Hujan Emas';
  }

  @override
  String chVip(int n) {
    return 'Layani $n pelanggan VIP';
  }

  @override
  String get chBonusLabel => 'Selesaikan kedua tantangan';

  @override
  String get lbrTitle => 'Hadiah top mingguan';

  @override
  String lbrIntro(int first, int second, int third) {
    return 'Setiap minggu, top 3 dari tiap papan kumulatif (Pendapatan, Mutiara Jatuh, Koleksi, VIP, Ahli Resep, Racik sesuai pesanan) mendapat $first / $second / $third 💎. Papan dikunci di awal minggu (Senin, UTC); hadiah bisa diklaim satu minggu lagi.';
  }

  @override
  String get lbrEmpty => 'Belum ada hadiah — naiklah ke top 3 papan peringkat!';

  @override
  String lbrRow(String board, String week) {
    return '$board · minggu $week';
  }

  @override
  String lbrClaim(int n) {
    return 'Klaim $n 💎';
  }

  @override
  String lbrGot(int n) {
    return 'Berhasil klaim $n 💎 hadiah top mingguan!';
  }

  @override
  String get lbrErrGone => 'Hadiah ini sudah kedaluwarsa atau tidak tersedia.';

  @override
  String get lbrBoardIncome => 'Pendapatan';

  @override
  String get lbrBoardPearls => 'Mutiara Jatuh';

  @override
  String get lbrBoardCollection => 'Koleksi';

  @override
  String get lbrBoardVip => 'VIP';

  @override
  String get dailyQuestsBonusLabel => 'Selesaikan ketiga misi';

  @override
  String dailyQuestsResetsIn(Object time) {
    return 'Misi baru dalam $time';
  }

  @override
  String get dailyQuestClaimed => 'Diambil';

  @override
  String dqTap(int n) {
    return 'Ketuk gelas $n kali';
  }

  @override
  String dqBuy(int n) {
    return 'Beli $n upgrade';
  }

  @override
  String dqEarn(Object amount) {
    return 'Dapatkan $amount Koin';
  }

  @override
  String get dqCat => 'Tangkap Kucing Emas';

  @override
  String get dqVip => 'Layani pelanggan VIP';

  @override
  String get dqSpin => 'Putar Roda Keberuntungan';

  @override
  String get weeklyQuestsTitle => 'Misi mingguan';

  @override
  String get weeklyQuestsOpen => 'Misi mingguan 🗓️';

  @override
  String wqPrestige(int n) {
    return 'Prestise $n kali';
  }

  @override
  String wqM3Win(int n) {
    return 'Menangkan $n level Mutiara Jatuh';
  }

  @override
  String wqTrade(int n) {
    return 'Lakukan $n transaksi Pasar (jual atau beli)';
  }

  @override
  String wqDailyDone(int n) {
    return 'Klaim $n hadiah misi harian';
  }

  @override
  String wqSpin(int n) {
    return 'Putar roda $n kali';
  }

  @override
  String wqBuy(int n) {
    return 'Beli $n peningkatan';
  }

  @override
  String get weeklyChestLabel =>
      'Peti mingguan: selesaikan 3 → +1 aksesori Langka ke atas';

  @override
  String get monthlyTitle => 'Tantangan bulanan';

  @override
  String mcTap(int target) {
    return 'Ketuk gelas $target kali';
  }

  @override
  String mcBuy(int target) {
    return 'Beli $target peningkatan';
  }

  @override
  String mcCollect(int target) {
    return 'Kumpulkan $target aksesori lagi';
  }

  @override
  String get monthlyChestLabel =>
      'Peti bulanan: selesaikan ketiganya → +1 aksesori Epik ke atas';

  @override
  String weeklyResetsIn(String time) {
    return 'Reset dalam $time';
  }

  @override
  String get notifyOfflineFullTitle => 'Kas Koin sudah penuh! 🧋';

  @override
  String get notifyOfflineFullBody =>
      'Kedai berhenti mengumpulkan Koin — ambil sekarang dan mulai giliran baru.';

  @override
  String get notifyDailyTitle => 'Hari baru, misi baru 📋';

  @override
  String get notifyDailyBody =>
      'Hadiah harian, 1 putaran gratis, dan 3 misi sedang menunggu.';

  @override
  String get notifyD3Title => 'Kedaimu merindukanmu 🧋';

  @override
  String get notifyD3Body =>
      'Sudah 3 hari — kas Koin sudah penuh sejak lama, ayo ambil.';

  @override
  String notifyD3GiftBody(int gems) {
    return 'Hadiah selamat datang kembali +$gems 💎 menunggumu — ayo ambil bersama koinmu.';
  }

  @override
  String notifyD7GiftBody(int gems) {
    return 'Hadiah +$gems 💎, Ascension, dan banyak hal baru menunggumu.';
  }

  @override
  String get notifyD7Title => 'Sudah seminggu! 🧋';

  @override
  String get notifyD7Body =>
      'Ascension, Mutiara Jatuh, dan banyak hal baru menantimu.';

  @override
  String eventBannerLabel(String mult, String timeLeft) {
    return '🎉 Event: ×$mult pendapatan! Sisa $timeLeft';
  }

  @override
  String get navMatch3 => 'Game';

  @override
  String get m3Title => 'Mutiara Jatuh';

  @override
  String m3Level(int n) {
    return 'Level $n';
  }

  @override
  String get m3Locked => 'Terkunci';

  @override
  String m3MovesLeft(int n) {
    return 'Sisa $n langkah';
  }

  @override
  String get m3Score => 'Skor';

  @override
  String get m3Win => 'Level selesai!';

  @override
  String get m3Lose => 'Target belum tercapai';

  @override
  String get m3Retry => 'Ulangi';

  @override
  String get m3Next => 'Level berikutnya';

  @override
  String get m3Back => 'Daftar level';

  @override
  String get m3Reward => 'Hadiah';

  @override
  String get m3NoReward => 'Hadiah level ini sudah diambil';

  @override
  String get m3LeaveTitle => 'Keluar dari permainan ini?';

  @override
  String get m3LeaveBody =>
      'Permainanmu disimpan sampai kamu menutup aplikasi.';

  @override
  String get m3LeaveStay => 'Lanjut main';

  @override
  String get m3LeaveConfirm => 'Keluar';

  @override
  String get accessoryHowToTitle => 'Panduan koleksi';

  @override
  String get accessoryHowToButton => 'Panduan';

  @override
  String get accessoryHtp1 =>
      '🎯 Tujuan: kumpulkan semua item. Item yang dipakai di sekitar gelas memberi buff kecil menurut keluarganya (🔥 ketukan · ✨ pendapatan · 🌿 offline · 💎 biaya upgrade); pakai beberapa dari satu keluarga untuk combo. Melepas atau menukar ada waktu tunggu — tonton iklan untuk membukanya langsung. Pamerkan dan naikkan peringkat Koleksi.';

  @override
  String get accessoryHtp2 =>
      '🎁 Cara mendapatkan: selesaikan 3 misi harian · lewati level tonggak Mutiara Jatuh (10/30/60) · slot peti di roda utama · setiap Ascension · beli Paket Aksesori dengan 💎.';

  @override
  String get accessoryHtp3 =>
      '🎰 Roda Aksesori: tiap putaran butuh menonton 1 iklan atau 💎. Putaran iklan dibatasi per hari.';

  @override
  String get accessoryHtp4 =>
      '✨ Kelangkaan: Biasa → Langka → Epik → Legendaris. Akhir pekan dan hari raya menaikkan peluang Epik/Legendaris; Paket Langka/Epik menjamin kelangkaan minimum; hari raya menghadirkan Paket Festival berisi item eksklusif.';

  @override
  String accessoryHtp5(int gems) {
    return '♻️ Dapat item kembar: kamu menerima $gems 💎 dan 1 salinan cadangan untuk dijual di Pasar.';
  }

  @override
  String get accessoryHtp6 =>
      '🏬 Pasar: jual salinan cadangan demi Koin Pasar, beli item yang kurang dari pemain lain (biaya 1%). Koin Pasar dibeli dengan Koin atau 💎 dan tidak bisa ditukar balik.';

  @override
  String get accessoryHtp7 =>
      '🏅 Tonggak koleksi (10/25/40/50/80/100/120/140/160 item) memberi Koin Pasar. Tambahkan item incaran ke daftar keinginan; peringkat menghitung item yang berbeda.';

  @override
  String get accessoryHtp8 =>
      '👆 Ketuk item yang dimiliki untuk memajangnya di sekitar gelas pada layar utama.';

  @override
  String m3AdMoves(int n) {
    return 'Tonton iklan: +$n langkah';
  }

  @override
  String get m3KeepPlaying => 'Lanjut main';

  @override
  String get m3Pause => 'Istirahat';

  @override
  String get m3GoalReached => 'Target tercapai!';

  @override
  String m3NeedScore(String n, int star) {
    return 'Kurang $n poin lagi untuk $star★';
  }

  @override
  String m3NeedCollect(int n, String icon, int star) {
    return 'Kurang $n $icon lagi untuk $star★';
  }

  @override
  String get m3HowToTitle => 'Cara main Mutiara Jatuh';

  @override
  String get m3HtpSwap =>
      '🔄 Tukar dua kotak BERSEBELAHAN (ketuk satu lalu yang lain, atau geser) untuk membuat barisan 3 kotak sejenis atau lebih. Tukaran yang tidak membentuk barisan tidak dihitung.';

  @override
  String get m3HtpGoal =>
      '🎯 Tiap level punya satu target: mencapai skor, atau mengumpulkan kotak jenis tertentu. Target tampil di bilah atas.';

  @override
  String get m3HtpMoves =>
      '👣 Langkah terbatas. Kalau habis, level berakhir — utamakan langkah yang menghapus banyak kotak.';

  @override
  String get m3HtpChain =>
      '⛓️ Kotak yang hilang membuat kotak di atasnya jatuh; kalau membentuk barisan baru terjadi rantai, dan langkah berikutnya bernilai jauh lebih besar.';

  @override
  String get m3HtpSpecial =>
      '💥 Susun 4 untuk membuat BOM SILANG (menghapus satu baris dan satu kolom). Susun 5 atau lebih untuk BOM WARNA 🌈 (menghapus semua kotak sejenis). Cocokkan seperti kotak biasa untuk meledakkannya.';

  @override
  String get m3HtpStars =>
      '⭐ Tiga bintang di bilah adalah tiga tingkat. Tingkat pertama berarti lolos; tekan \"Lanjut main\" untuk memakai sisa langkah mengejar bintang berikutnya.';

  @override
  String get m3HtpReward =>
      '🎁 Hadiah hanya diberikan saat PERTAMA kali mencapai tiap bintang. Mengulang level tidak menambah hadiah.';

  @override
  String get m3LbTitle => 'Peringkat Mutiara Jatuh';

  @override
  String m3LbStars(int n) {
    return '$n ⭐';
  }

  @override
  String get m3LbEmpty =>
      'Belum ada siapa pun. Selesaikan beberapa level dan kamu jadi nomor satu!';

  @override
  String get m3LbNoStars =>
      'Kamu belum punya bintang — selesaikan satu level untuk masuk papan.';

  @override
  String m3LbLevels(int n) {
    return '$n level';
  }

  @override
  String get m3LbError => 'Tidak bisa memuat peringkat. Coba lagi nanti.';

  @override
  String eventBanner(String name) {
    return '🎉 Event $name';
  }

  @override
  String eventTitle(String name) {
    return 'Event $name';
  }

  @override
  String eventEndsIn(String time) {
    return 'Berakhir dalam $time';
  }

  @override
  String eventPoints(int n) {
    return 'Poin event: $n';
  }

  @override
  String get eventRedeemHint =>
      'Selesaikan misi untuk dapat poin dan tukar item eksklusif gratis. Poin tidak cukup untuk semua set — pilih yang kamu suka!';

  @override
  String eventRedeemCost(int cost) {
    return '$cost poin';
  }

  @override
  String get eventLbTitle => 'Peringkat Event';

  @override
  String get eventLbEmpty =>
      'Belum ada yang masuk. Beberapa ketukan dan kamu jadi nomor satu!';

  @override
  String get eventLbNoScore =>
      'Kamu belum punya poin — ketuk gelas, tangkap kucing, layani VIP untuk masuk papan.';

  @override
  String eventLbMyScore(int n) {
    return 'Skormu: $n';
  }

  @override
  String eventLbScore(int n) {
    return '$n poin';
  }

  @override
  String eventBuff(String mult) {
    return 'Pendapatan ×$mult selama event';
  }

  @override
  String get guildTitle => 'Guild';

  @override
  String get communityTitle => 'Komunitas';

  @override
  String get decorTitle => 'Dekorasi kedai';

  @override
  String get decorHint =>
      'Ketuk slot untuk menaruh atau membeli. Tiap item +0,5% pendapatan; 3 satu tema +2%, lengkap 5 +6%.';

  @override
  String get decorBonus => 'pendapatan dari dekorasi';

  @override
  String get decorTheme0 => 'Retro';

  @override
  String get decorTheme1 => 'Zen';

  @override
  String get decorTheme2 => 'Tropis';

  @override
  String get decorTheme3 => 'Neon';

  @override
  String get decorSlotSign => 'Papan nama';

  @override
  String get decorSlotWall => 'Lukisan dinding';

  @override
  String get decorSlotCounter => 'Konter';

  @override
  String get decorSlotFloor => 'Lantai';

  @override
  String get decorPlace => 'Taruh';

  @override
  String get decorRemove => 'Lepas';

  @override
  String get vipPerksTitle => 'Keuntungan VIP';

  @override
  String get vipPerksOpen => 'Lihat keuntungan tiap level VIP';

  @override
  String vipPerksNext(String exp, String name) {
    return '$exp EXP lagi menuju $name';
  }

  @override
  String get vipPerksMax => 'Kamu sudah mencapai level VIP tertinggi 👑';

  @override
  String get vipPerksUnlocks => 'Membuka';

  @override
  String get vipPerksTitleTag => 'Gelar di papan peringkat';

  @override
  String get statsTitle => 'Statistikku';

  @override
  String get statsOpen => 'Statistik & gambar pamer';

  @override
  String get statsDays => 'Hari bermain';

  @override
  String get statsLifetime => 'Total koin diperoleh';

  @override
  String get statsTaps => 'Ketukan';

  @override
  String get statsBuys => 'Peningkatan dibeli';

  @override
  String get statsAscensions => 'Kenaikan';

  @override
  String get statsChapter => 'Bab cerita';

  @override
  String get statsItems => 'Aksesori terkumpul';

  @override
  String get statsVip => 'Level VIP';

  @override
  String get statsBestStreak => 'Rentetan resep terpanjang';

  @override
  String statsShareText(int days, String lifetime) {
    return 'Aku sudah main Boba Empire $days hari dan mendapat total $lifetime koin! 🧋';
  }

  @override
  String get legacyTitle => 'Warisan';

  @override
  String get legacyLocked => 'Terbuka setelah Kenaikan ke-4';

  @override
  String get legacyIncomeName => 'Warisan pendapatan';

  @override
  String legacyIncomeDesc(int pct) {
    return '+$pct% pendapatan per level, praktis tanpa batas';
  }

  @override
  String get legacyTapName => 'Warisan ketukan';

  @override
  String legacyTapDesc(int pct) {
    return '+$pct% koin per ketukan per level';
  }

  @override
  String get deliveryTitle => 'Cuaca & Pengiriman';

  @override
  String get weatherName0 => 'Panas';

  @override
  String get weatherName1 => 'Hujan';

  @override
  String get weatherName2 => 'Dingin';

  @override
  String get weatherName3 => 'Sejuk';

  @override
  String get weatherMenu0 => 'Teh es';

  @override
  String get weatherMenu1 => 'Teh panas';

  @override
  String get weatherMenu2 => 'Susu panas';

  @override
  String get weatherMenu3 => 'Teh buah';

  @override
  String get weatherHint =>
      'Pilih menu sesuai cuaca untuk hadiah lebih besar (sekali per 3 jam).';

  @override
  String weatherChanges(String time) {
    return 'Berganti dalam $time';
  }

  @override
  String get weatherPicked => 'Sudah memilih di periode ini';

  @override
  String weatherRight(String xu) {
    return 'Cocok sekali! +$xu 🪙';
  }

  @override
  String weatherWrong(String xu) {
    return 'Tetap terjual, +$xu 🪙';
  }

  @override
  String get deliveryHint =>
      'Ambil pesanan antar: taruhan koin, selesai dalam beberapa jam. Berhasil dapat lebih banyak; gagal taruhan hilang.';

  @override
  String deliveryTierHours(int hours) {
    return '$hours jam';
  }

  @override
  String deliveryStart(String stake) {
    return 'Ambil · taruhan $stake 🪙';
  }

  @override
  String deliveryRunning(String time) {
    return 'Mengantar… sisa $time';
  }

  @override
  String get deliveryReady => 'Terkirim! Ketuk untuk lihat hasil';

  @override
  String deliveryWin(String xu) {
    return 'Pengiriman berhasil! +$xu 🪙';
  }

  @override
  String get deliveryLose => 'Pengiriman gagal, taruhan hilang';

  @override
  String get regularsTitle => 'Pelanggan tetap';

  @override
  String get regularsIntro =>
      'Pelanggan tetap datang tiap hari. Sajikan minuman favorit mereka agar makin akrab — tiap level menambah pendapatan dan memberi 💎.';

  @override
  String get regularsVisiting => 'Datang hari ini';

  @override
  String get regularsServed => 'Sudah dilayani';

  @override
  String regularsWants(String drink) {
    return 'Suka: $drink';
  }

  @override
  String get regularsUnknown => 'Favorit belum diketahui';

  @override
  String regularsGain(int points) {
    return '+$points kedekatan';
  }

  @override
  String get regularsFav => 'Minuman favoritnya! ✨';

  @override
  String regularsLevelUp(int level) {
    return 'Level $level! 🎉';
  }

  @override
  String regularsPick(String cost, String name) {
    return 'Pilih minuman untuk $name · $cost 🪙';
  }

  @override
  String get regularsNoMoney => 'Koin tidak cukup';

  @override
  String get myShopTitle => 'Kedaiku';

  @override
  String get weeklyEventsTitle => 'Acara mingguan';

  @override
  String get auctionTitle => 'Lelang akhir pekan';

  @override
  String get auctionIntro =>
      'Satu item eksklusif tiap minggu. Tawar dengan 💎 dari Jumat hingga Minggu; penawar tertinggi saat berakhir menang. Jika terlampaui, 💎 dikembalikan.';

  @override
  String get auctionClosed => 'Belum dibuka — kembali hari Jumat';

  @override
  String auctionTop(int bid) {
    return 'Tawaran tertinggi: $bid 💎';
  }

  @override
  String get auctionNoBids => 'Belum ada tawaran';

  @override
  String get auctionLeadYou => 'Kamu memimpin';

  @override
  String auctionLead(String nick) {
    return 'Memimpin: $nick';
  }

  @override
  String auctionBid(int gems) {
    return 'Tawar · $gems 💎';
  }

  @override
  String auctionEnds(String time) {
    return 'Berakhir dalam $time';
  }

  @override
  String get auctionLow => 'Tawaran harus melebihi harga saat ini';

  @override
  String get auctionNeedGems => '💎 tidak cukup';

  @override
  String get auctionError => 'Gagal menawar, coba lagi nanti';

  @override
  String get petTitle => 'Maskot';

  @override
  String get petIntro =>
      'Adopsi maskot yang mengumpulkan koin untukmu. Kembali untuk mengambil (hingga 2 jam).';

  @override
  String petAdopt(int gems) {
    return 'Adopsi · $gems 💎';
  }

  @override
  String petCollect(String xu) {
    return 'Ambil $xu 🪙';
  }

  @override
  String get staffTitle => 'Staf';

  @override
  String get staffRole0 => 'Barista (Tah. 1-3)';

  @override
  String get staffRole1 => 'Peracik (Tah. 4-6)';

  @override
  String get staffRole2 => 'Kasir (Tah. 7-9)';

  @override
  String get staffRole3 => 'Kepala shift (Tah. 10-12)';

  @override
  String get staffRole4 => 'Supervisor (Tah. 13-15)';

  @override
  String get staffRole5 => 'Kepala koki (Tah. 16-18)';

  @override
  String staffDesc(int pct) {
    return '+$pct% pendapatan dari sumbernya';
  }

  @override
  String staffHire(int gems) {
    return 'Rekrut · $gems 💎';
  }

  @override
  String get guildIntro =>
      'Buat atau gabung guild untuk mencapai target mingguan bersama dan dapat hadiah.';

  @override
  String get guildCreate => 'Buat guild';

  @override
  String get guildJoin => 'Gabung';

  @override
  String guildMembersCount(int n, int max) {
    return '$n/$max anggota';
  }

  @override
  String guildWeekTotal(int n) {
    return 'Minggu ini: $n poin';
  }

  @override
  String get guildNameLabel => 'Nama guild (3-20 karakter)';

  @override
  String get guildTagLabel => 'Tag (2-4 huruf/angka)';

  @override
  String get guildLeave => 'Keluar guild';

  @override
  String get guildLeaveConfirm =>
      'Keluar dari guild ini? Poin mingguanmu tidak dihitung lagi.';

  @override
  String get guildKick => 'Keluarkan';

  @override
  String guildKickConfirm(String name) {
    return 'Keluarkan $name dari guild?';
  }

  @override
  String get guildReport => 'Laporkan guild';

  @override
  String get guildReportSent => 'Laporan terkirim, terima kasih.';

  @override
  String get guildGoalTitle => 'Target mingguan';

  @override
  String get guildClaim => 'Klaim';

  @override
  String get guildHowToTitle => 'Cara dapat poin Guild';

  @override
  String guildHowTo(int n) {
    return '⭐ Poin Guild berasal dari aktivitas KAMU minggu ini: ketuk gelas +1, tangkap kucing +50, layani pelanggan VIP +50.\n🎯 Poin semua anggota dijumlahkan untuk membuka hadiah tonggak; minggu reset Senin 00:00 UTC.\n🎁 Kamu harus menyumbang ≥$n poin pribadi untuk mengklaim hadiah tonggak.';
  }

  @override
  String guildNeedPoints(int n) {
    return 'Sumbang ≥$n poin untuk klaim';
  }

  @override
  String guildYourPoints(int n) {
    return 'Kontribusimu: $n poin';
  }

  @override
  String get guildOwner => 'Ketua';

  @override
  String get guildEmpty => 'Belum ada guild publik. Buat yang pertama!';

  @override
  String get guildErrNameTaken => 'Nama guild sudah dipakai.';

  @override
  String get guildErrFull => 'Guild ini penuh.';

  @override
  String guildExpandButton(int cost, int max) {
    return 'Perluas ke $max slot · $cost 💎';
  }

  @override
  String guildExpandConfirm(int cost, int max) {
    return 'Perluas guild ke $max anggota seharga $cost 💎?';
  }

  @override
  String get guildExpandAction => 'Perluas';

  @override
  String guildExpandDone(int max) {
    return 'Guild kini menampung hingga $max anggota!';
  }

  @override
  String get guildExpandMaxed => 'Guild sudah mencapai kapasitas maksimal.';

  @override
  String get guildErrAlready => 'Kamu sudah berada di guild.';

  @override
  String get guildErrInvalid => 'Nama atau tag tidak valid.';

  @override
  String get guildErrNotFound => 'Guild tidak ditemukan (mungkin sudah tutup).';

  @override
  String get guildErrContribution =>
      'Kamu perlu menyumbang lebih banyak poin minggu ini.';

  @override
  String get guildErrNetwork => 'Tidak bisa terhubung, coba lagi.';

  @override
  String get guildLbTitle => 'Peringkat Guild';

  @override
  String get guildLbEmpty => 'Belum ada guild yang punya poin minggu ini.';

  @override
  String guildRewardGot(int gems) {
    return 'Dapat +$gems 💎';
  }

  @override
  String guildRewardGotAccessory(int gems, String name) {
    return 'Dapat +$gems 💎 dan $name';
  }

  @override
  String guildPoints(int n) {
    return '$n poin';
  }

  @override
  String guildCreateCost(int n) {
    return 'Biaya membuat guild: $n 💎';
  }

  @override
  String guildErrGems(int n) {
    return 'Kamu butuh $n 💎 untuk membuat guild.';
  }

  @override
  String get guildApprovalSwitch => 'Ketua harus menyetujui permintaan gabung';

  @override
  String get guildRequestJoin => 'Minta gabung';

  @override
  String get guildRequestSent =>
      'Permintaan terkirim, menunggu persetujuan ketua.';

  @override
  String get guildRequestPending => 'Menunggu';

  @override
  String guildRequestsTitle(int n) {
    return 'Permintaan gabung ($n)';
  }

  @override
  String get guildAccept => 'Setujui';

  @override
  String get guildReject => 'Tolak';

  @override
  String get guildErrApproval =>
      'Guild ini perlu persetujuan ketua — tekan \"Minta gabung\".';

  @override
  String get guildErrNicknameTaken =>
      'Sudah ada anggota guild ini dengan nama itu — pilih nama lain.';

  @override
  String get guildErrRequestsFull =>
      'Guild ini punya terlalu banyak permintaan tertunda.';

  @override
  String cloudSaveConflictGems(String local, String cloud) {
    return '💎 Perangkat ini: $local · Di cloud: $cloud';
  }

  @override
  String get cloudRemindTitle => 'Lindungi progresmu';

  @override
  String get cloudRemindBody =>
      'Kamu belum menautkan email. Jika ganti ponsel atau instal ulang, progresmu (Koin, 💎, aksesori, Koin Pasar) akan HILANG. Menautkan hanya semenit dan gratis.';

  @override
  String get cloudRemindLink => 'Tautkan sekarang';

  @override
  String get cloudRemindLater => 'Nanti';

  @override
  String get ftueTap => 'Ketuk gelas untuk meracik teh dan dapatkan Koin!';

  @override
  String get ftueBuy =>
      'Koin cukup! Beli upgrade pertamamu agar Koin mengalir tiap detik.';

  @override
  String ftueExplain(String cost, String stage) {
    return 'Bagus! Koinmu kini bertambah tiap detik, bahkan saat aplikasi ditutup. Terus upgrade agar lebih cepat, lalu kumpulkan $cost Koin untuk membuka $stage!';
  }

  @override
  String get ftueOk => 'Mengerti';

  @override
  String get ftueSkip => 'Lewati';

  @override
  String get accessoryGuildFlag => 'Bendera Guild';

  @override
  String get accessoryGuildCastle => 'Kastil Guild';

  @override
  String get accessoryGuildWolf => 'Serigala Guild';

  @override
  String get accessoryGuildDragon => 'Naga Guild';

  @override
  String get accessoryGuildFox => 'Rubah Guild';

  @override
  String get accessoryGuildTiger => 'Harimau Guild';

  @override
  String get accessoryGuildShark => 'Hiu Guild';

  @override
  String get accessoryGuildTrex => 'T-Rex Guild';

  @override
  String get accessoryGuildBoar => 'Babi Hutan Guild';

  @override
  String get accessoryGuildBear => 'Beruang Guild';

  @override
  String get accessoryGuildScorpion => 'Kalajengking Guild';

  @override
  String get accessoryGuildMoai => 'Moai Guild';

  @override
  String get guildChatTitle => 'Obrolan guild';

  @override
  String get guildChatEmpty => 'Belum ada pesan. Jadilah yang pertama bicara!';

  @override
  String get guildChatHint => 'Kirim pesan ke guild…';

  @override
  String get guildChatAttach => 'Kirim foto';

  @override
  String get guildChatImageTooBig =>
      'Foto terlalu besar (maks 350KB setelah dikompres). Pilih yang lain.';

  @override
  String get guildChatSend => 'Kirim';

  @override
  String get guildChatPinned => 'Pengumuman';

  @override
  String get guildChatPin => 'Sematkan';

  @override
  String get guildChatUnpin => 'Lepas sematan';

  @override
  String get guildChatDelete => 'Hapus pesan';

  @override
  String get guildChatReport => 'Laporkan pesan';

  @override
  String get guildChatReported =>
      'Pesan dilaporkan. Kamu tidak akan melihatnya lagi.';

  @override
  String get guildMembersHeader => 'Anggota';

  @override
  String get guildMemberSearchHint => 'Cari anggota';

  @override
  String get guildMemberNoMatch => 'Tidak ada anggota yang cocok.';

  @override
  String get guildRoleOwner => 'Ketua';

  @override
  String get guildRoleOfficer => 'Wakil';

  @override
  String get guildRoleMember => 'Anggota';

  @override
  String get guildMemberMention => 'Sebut di chat';

  @override
  String get guildMemberProfile => 'Lihat profil';

  @override
  String get guildQuestsSection => 'Misi Guild';

  @override
  String get guildQuestsSectionHint =>
      'Reset tiap Senin 00:00 UTC · hadiah Koin Guild';

  @override
  String get guildManage => 'Kelola';

  @override
  String get guildPromote => 'Angkat perwira';

  @override
  String get guildDemote => 'Copot perwira';

  @override
  String get guildTransfer => 'Serahkan kepemimpinan';

  @override
  String get guildTeamTitle => 'Misi tim minggu ini';

  @override
  String guildTeamProgress(int active, int need) {
    return '$active / $need anggota tercapai';
  }

  @override
  String guildTeamHint(int n) {
    return 'Jika setengah guild (minimal 2 orang) mencapai $n poin mingguan, semua yang mencapainya dapat hadiah. Mainlah bersama!';
  }

  @override
  String guildTeamClaim(int n) {
    return 'Klaim $n Koin Guild';
  }

  @override
  String guildTeamGot(int n) {
    return 'Dapat $n Koin Guild dari misi tim!';
  }

  @override
  String get guildErrTeamNotReached =>
      'Belum cukup anggota yang mencapai poin itu.';

  @override
  String guildErrTeamLow(int n) {
    return 'Kamu butuh minimal $n poin mingguan untuk klaim.';
  }

  @override
  String get guildFundTitle => 'Dana guild minggu ini';

  @override
  String guildFundMine(int n) {
    return 'Kamu menyumbang $n 💎';
  }

  @override
  String guildFundClaim(int n) {
    return 'Klaim $n Koin Guild';
  }

  @override
  String guildFundHint(int min) {
    return 'Semua menyumbang 💎 bersama untuk mencapai target (naik sesuai jumlah anggota). Tiap anggota harus menyumbang minimal $min 💎 untuk klaim hadiah.';
  }

  @override
  String guildFundGot(int n) {
    return 'Berhasil klaim $n Koin Guild dari dana!';
  }

  @override
  String get guildErrFundNotReached => 'Dana guild belum mencapai target.';

  @override
  String guildErrFundLow(int n) {
    return 'Kamu harus menyumbang minimal $n 💎 ke dana untuk klaim hadiah.';
  }

  @override
  String guildFundProgress(int progress, int target) {
    return '$progress / $target 💎';
  }

  @override
  String guildTransferConfirm(String name) {
    return 'Serahkan kepemimpinan ke $name? Kamu akan menjadi anggota biasa.';
  }

  @override
  String get guildErrNotAllowed => 'Kamu tidak punya izin atas anggota ini.';

  @override
  String guildErrOfficersFull(int n) {
    return 'Guild sudah punya $n perwira.';
  }

  @override
  String get guildActivityTitle => 'Catatan guild';

  @override
  String get guildActivityEmpty => 'Belum ada aktivitas.';

  @override
  String guildEvJoined(String name) {
    return '$name bergabung ke guild';
  }

  @override
  String guildEvLeft(String name) {
    return '$name keluar dari guild';
  }

  @override
  String guildEvKicked(String actor, String target) {
    return '$actor mengeluarkan $target dari guild';
  }

  @override
  String guildEvPromoted(String actor, String target) {
    return '$actor mengangkat $target sebagai perwira';
  }

  @override
  String guildEvDemoted(String actor, String target) {
    return '$actor mencopot $target dari perwira';
  }

  @override
  String guildEvTransferred(String actor, String target) {
    return '$actor menyerahkan kepemimpinan ke $target';
  }

  @override
  String get guildErrChatRate =>
      'Kamu mengirim terlalu cepat, tunggu beberapa detik.';

  @override
  String get guildErrTextBlocked => 'Pesanmu mengandung kata yang dilarang.';

  @override
  String guildErrDailyLimit(int n) {
    return 'Kamu sudah menyumbang maksimum $n 💎 hari ini.';
  }

  @override
  String get guildErrCoins => 'Koin Guild tidak cukup.';

  @override
  String get guildErrOwned => 'Kamu sudah punya item ini.';

  @override
  String get guildErrBuffMaxed => 'Buff guild sudah maksimum, tunggu sebentar.';

  @override
  String get guildErrClaimed => 'Kamu sudah mengklaim hadiah ini.';

  @override
  String get guildErrInvalidInput => 'Aksi tidak valid.';

  @override
  String get guildShopButton => 'Toko guild';

  @override
  String get guildShopTitle => 'Toko guild';

  @override
  String guildCoinsLabel(int n) {
    return 'Koin Guild: $n';
  }

  @override
  String get guildDonateTitle => 'Sumbang 💎 untuk Koin Guild';

  @override
  String guildDonateHint(int used, int cap) {
    return 'Hari ini: $used/$cap 💎 · 1 💎 = 1 Koin Guild';
  }

  @override
  String guildDonateGems(int n) {
    return '$n 💎';
  }

  @override
  String guildDonated(int n) {
    return 'Berhasil menyumbang, dapat +$n Koin Guild';
  }

  @override
  String get guildQuestsTitle => 'Misi guild mingguan';

  @override
  String guildQuestProgress(int have, int need) {
    return 'Sumbang $need poin minggu ini ($have/$need)';
  }

  @override
  String guildQuestReward(int n) {
    return '+$n Koin Guild';
  }

  @override
  String guildQuestGot(int n) {
    return 'Dapat +$n Koin Guild';
  }

  @override
  String get guildItemsTitle => 'Aksesori eksklusif guild';

  @override
  String guildItemPrice(int n) {
    return '$n Koin';
  }

  @override
  String get guildItemOwned => 'Dimiliki';

  @override
  String get guildItemBought => 'Berhasil ditukar! Aksesori ada di Koleksi.';

  @override
  String get guildBuffTitle => 'Buff pendapatan guild';

  @override
  String guildBuffDesc(int pct, int hours) {
    return '+$pct% Koin selama $hours jam untuk semua anggota (tidak berlaku offline)';
  }

  @override
  String guildBuffLeft(String time) {
    return 'Sisa $time';
  }

  @override
  String get guildBuffBought => 'Buff guild aktif!';

  @override
  String guildStreakLine(int n) {
    return '🔥 $n minggu berturut-turut capai 3 target';
  }

  @override
  String guildBuffLine(int pct, String time) {
    return '⚡ Buff guild +$pct% · sisa $time';
  }

  @override
  String get guildLbTabTotal => 'Total';

  @override
  String get guildLbTabAvg => 'Rata-rata';

  @override
  String get guildLbTabStreak => 'Beruntun';

  @override
  String guildLbAvgNote(int n) {
    return 'Hanya guild dengan $n+ anggota yang diperingkat';
  }

  @override
  String guildAvgPerMember(int n) {
    return '$n/anggota';
  }

  @override
  String guildStreakWeeks(int n) {
    return '$n minggu';
  }

  @override
  String get guildLbStreakNote =>
      'Minggu berturut-turut guild mencapai 3 target';

  @override
  String get guildLbStreakEmpty => 'Belum ada guild dengan rentetan.';

  @override
  String get guildLbAvgEmpty =>
      'Belum ada guild yang memenuhi syarat peringkat rata-rata.';

  @override
  String get recipeOrderOrders => 'Racik sesuai pesanan';

  @override
  String recipeOrderAsk(String drink) {
    return 'Pelanggan memesan: $drink';
  }

  @override
  String get recipeOrderGuideFull => 'Contoh resep';

  @override
  String get recipeOrderGuideNames => 'Bahan yang dipakai (ingat takarannya)';

  @override
  String recipeOrderGuideCount(int n) {
    return 'Minuman ini punya $n bahan — ingat ya!';
  }

  @override
  String get recipeOrderGuideNone => 'Tanpa petunjuk — racik dari ingatan!';

  @override
  String get recipeOrderTray =>
      'Nampan bahan — seret ke gelas atau ketuk untuk memilih';

  @override
  String get recipeOrderCupEmpty => 'Gelas masih kosong';

  @override
  String recipeOrderSetAmount(String name) {
    return 'Takaran $name';
  }

  @override
  String get recipeOrderPour => 'Masukkan ke gelas';

  @override
  String get recipeOrderRemove => 'Keluarkan';

  @override
  String get recipeOrderPreparing => 'Meracik…';

  @override
  String get recipeOrderSending => 'Mengirim…';

  @override
  String get recipeOrderConfirmed => 'Dikonfirmasi';

  @override
  String get recipeOrderUnconfirmed => 'Belum dikonfirmasi';

  @override
  String get recipeOrderServe => 'Sajikan';

  @override
  String get recipeOrderPerfect => 'Sempurna! Semua takaran tepat';

  @override
  String get recipeOrderGood => 'Lulus — takaran agak meleset';

  @override
  String get recipeOrderFail => 'Minuman belum tepat';

  @override
  String recipeOrderMissing(String amount, String name) {
    return 'Kurang $name ($amount)';
  }

  @override
  String recipeOrderExtra(String name) {
    return 'Kelebihan $name — tidak ada di resep';
  }

  @override
  String recipeOrderOff(String mine, String name, String right) {
    return '$name: kamu memasukkan $mine, yang benar $right';
  }

  @override
  String get recipeOrderHint =>
      'Tips: ketuk bahan yang sudah masuk untuk mengubah takarannya';

  @override
  String get rlbTabQuiz => 'Kuis';

  @override
  String get rlbOrderEmpty =>
      'Belum ada siapa pun di papan. Jadilah yang pertama meracik minuman dengan sempurna tanpa contoh resep!';

  @override
  String get rlbNoPerfect =>
      'Kamu belum meracik minuman apa pun dengan sempurna (tanpa contoh resep), jadi belum masuk papan.';

  @override
  String rlbPerfect(int n) {
    return '$n minuman sempurna';
  }

  @override
  String get recipeOrderHold => 'Tahan untuk menuang';

  @override
  String get recipeOrderPourAgain => 'Ulangi';

  @override
  String recipeOrderCombo(int n) {
    return '🔥 Kombo ×$n';
  }

  @override
  String recipeOrderComboTip(String cash, int combo) {
    return 'Kombo ×$combo: tip +$cash koin!';
  }

  @override
  String get rlbTabDaily => 'Hari ini';

  @override
  String get rlbDailyEmpty =>
      'Belum ada yang mengirim skor hari ini. Ikuti tantangan untuk jadi yang pertama!';

  @override
  String get rlbNoDaily => 'Ikuti tantangan hari ini agar namamu masuk papan.';

  @override
  String rlbDailyScore(Object n) {
    return '$n poin';
  }

  @override
  String get recipeDailyTitle => 'Tantangan hari ini';

  @override
  String get recipeDailyOpen =>
      '3 pesanan sulit, tanpa petunjuk — sekali sehari';

  @override
  String recipeDailyDone(Object score) {
    return 'Hari ini kamu dapat $score/300';
  }

  @override
  String recipeDailyOrderScore(Object n) {
    return 'Pesanan ini: $n/100';
  }

  @override
  String recipeDailyTotal(Object n) {
    return '$n/300 poin';
  }

  @override
  String get recipeDailyAlready =>
      'Kamu sudah mengerjakan tantangan hari ini. Kembali besok — pesanan baru setiap hari!';

  @override
  String get recipeDailyBoard => 'Lihat papan hari ini';

  @override
  String get recipeDailyIntro =>
      'Pesanan sama untuk semua orang, tanpa petunjuk, takaran harus tepat. Satu kali per hari.';

  @override
  String get recipeOrderRush => 'Jam sibuk';

  @override
  String get recipeOrderRushSub =>
      'Pelanggan tidak sabar menunggu: sajikan minuman sempurna tepat waktu untuk tip tambahan. Jika waktu habis, gelas dinilai apa adanya.';

  @override
  String get recipeOrderTimeUp =>
      '⏰ Waktu habis! Pelanggan pergi, gelasmu dinilai apa adanya.';

  @override
  String recipeOrderRushTip(String cash) {
    return '⏱ Tepat waktu! Tip +$cash koin!';
  }

  @override
  String recipeOrderFestival(String name) {
    return 'Pesanan festival: $name';
  }

  @override
  String recipeOrderFestivalTip(String cash) {
    return '🎁 Pesanan festival sempurna! Tip +$cash koin!';
  }

  @override
  String get recipeOrderShare => 'Pamerkan gelas ini';

  @override
  String get cupShareTitle => 'Gelas sempurna';

  @override
  String get cupSharePerfect => 'Racikan sempurna!';

  @override
  String cupShareText(String name) {
    return 'Aku baru membuat $name yang sempurna di Boba Empire! 🧋';
  }

  @override
  String recipeCounterNext(int count) {
    return 'Kuasai $count resep untuk membuka 1 slot pajangan lagi';
  }

  @override
  String get lbrBoardOrders => 'Racik sesuai pesanan';

  @override
  String get storySpeedrunTabExt3 => 'Babak 4';

  @override
  String get storySpeedrunExt3NotCompletedYet =>
      'Kamu belum menyelesaikan Babak 4 — selesaikan Bab 46 untuk masuk peringkat.';

  @override
  String storyCondRecipes(int n, String game) {
    return 'Kuasai $n resep di $game';
  }

  @override
  String storyCondOrders(int n, String game) {
    return 'Buat $n minuman sempurna di $game';
  }

  @override
  String storyCondDaily(int n, String game) {
    return 'Selesaikan $game selama $n hari';
  }

  @override
  String get lbrBoardDaily => 'Tantangan harian';

  @override
  String get lbrBoardArena => 'Turnamen Arena';

  @override
  String lbrDailyNote(int rest) {
    return 'Tantangan harian: top 10 berdasarkan TOTAL skor minggu lalu juga mendapat hadiah — peringkat 1-3 seperti di atas, peringkat 4-10 mendapat $rest 💎.';
  }

  @override
  String get rlbDailyWeeklyHint =>
      'Setiap minggu, top 10 berdasarkan total skor Tantangan harian sepanjang minggu mendapat 💎 (dikunci di awal minggu berikutnya, UTC).';

  @override
  String get howToTooltip => 'Cara bermain';

  @override
  String get howToRecipesTitle => 'Cara bermain: Resep';

  @override
  String get howToRecipes1 =>
      'Pelajari resep dengan ULANGAN BERJEDA: tiap hari game memilih minuman yang jatuh tempo dan kamu menjawab beberapa soal.';

  @override
  String howToRecipes2(int a, int b, int c) {
    return 'Tiap minuman punya 4 tingkat: Baru → Akrab → Hafal → Mahir. Jawaban benar menaikkan tingkat dan jadwal ulang $a / $b / $c hari lagi; salah menurunkan satu tingkat dan muncul lagi segera.';
  }

  @override
  String get howToRecipes3 =>
      'Soal makin sulit seiring tingkat: Baru mengisi bahan yang hilang, Akrab menebak takaran, Hafal/Mahir memilih resep lengkap yang benar.';

  @override
  String get howToRecipes4 =>
      'Mengulang minuman yang belum jatuh tempo hanya latihan: tingkat tidak berubah dan tanpa hadiah. Kamu bisa menonton iklan untuk petunjuk (soal itu tidak dihitung).';

  @override
  String get howToRecipes5 =>
      'Mencapai tiap tingkat pertama kali memberi koin; Mahir pertama kali juga memberi 💎. Tonggak jumlah minuman Mahir (5, 10, 20…) memberi peti aksesori.';

  @override
  String howToRecipes6(int n) {
    return 'Ulang tiap hari untuk menjaga 🔥 rentetan dan dapat 💎 di 3 / 7 / 14 / 30 hari; rentetan putus bisa diselamatkan dengan 💎. Hafalkan $n minuman satu grup untuk membuka grup berikutnya.';
  }

  @override
  String get howToOrdersTitle => 'Cara bermain: Racik sesuai pesanan';

  @override
  String get howToOrders1 =>
      'Pelanggan memesan satu minuman: seret (atau ketuk) bahan dari nampan ke gelas lalu atur takarannya.';

  @override
  String get howToOrders2 =>
      'Di lembar takaran, ketuk penggaris atau TAHAN tombol tuang agar takaran naik; tingkat rendah punya garis petunjuk.';

  @override
  String get howToOrders3 =>
      'Ketuk Sajikan: gelas ditutup dan dikocok, lalu tiap bahan dinilai: tepat, meleset 1 tingkat, takaran salah, kurang atau berlebih.';

  @override
  String get howToOrders4 =>
      'Makin hafal minuman, makin sedikit petunjuk: Baru menampilkan resep contoh dan garis hijau, Akrab hanya nama bahan, Hafal hanya jumlahnya, Mahir tanpa petunjuk. Baru/Akrab boleh meleset 1 tingkat; Hafal/Mahir harus tepat.';

  @override
  String get howToOrders5 =>
      'Hasilnya dihitung ke tingkat minuman seperti jawaban kuis. Tonton iklan untuk menampilkan resep contoh (pesanan itu tidak dihitung).';

  @override
  String get howToOrders6 =>
      'Buat beberapa pesanan sempurna berturut-turut tanpa petunjuk untuk combo 🔥 dan tip koin (hanya untuk minuman yang jatuh tempo).';

  @override
  String get howToOrders7 =>
      'Aktifkan ⏱ Jam sibuk di pesanan pertama: pelanggan tidak sabar menunggu. Sajikan minuman sempurna tepat waktu untuk tip tambahan; jika waktu habis, gelas dinilai apa adanya.';

  @override
  String get howToOrders8 =>
      'Saat festival, pesanan festival ekstra muncul di akhir (tip lebih besar). Setelah minuman sempurna, ketuk “Pamerkan gelas ini” untuk membagikan gambarnya. Minuman sempurna tanpa resep contoh dihitung di papan peringkat.';

  @override
  String get howToDailyTitle => 'Cara bermain: Tantangan harian';

  @override
  String get howToDaily1 =>
      'Setiap hari ada 3 pesanan sulit, SAMA untuk semua pemain di dunia.';

  @override
  String get howToDaily2 =>
      'Tanpa petunjuk, banyak bahan pengecoh, dan setiap takaran harus tepat. Tidak mengubah tingkat minuman mana pun.';

  @override
  String howToDaily3(int max) {
    return 'Tiap pesanan bernilai hingga 100 poin (tepat 1, meleset 1 tingkat setengah, kurang 0, berlebih mengurangi). Total maksimum: $max poin.';
  }

  @override
  String howToDaily4(int gems) {
    return 'Hanya SATU kali per hari: selesai dapat $gems 💎 dan koin sesuai skor; skor yang sudah dikirim tidak bisa diubah.';
  }

  @override
  String get howToDaily5 =>
      'Tab “Hari ini” di papan peringkat mengurutkan skor hari ini. Setiap minggu, top 10 berdasarkan skor TOTAL seminggu mendapat 💎 (perlu tautan email).';

  @override
  String get notifyAskTitle => 'Beri tahu saat kas penuh?';

  @override
  String get notifyAskBody =>
      'Kedaimu tetap berjualan saat kamu pergi, tetapi Koin yang tersimpan ada batasnya. Aktifkan notifikasi agar sempat mengambilnya. Hanya beberapa pengingat sehari.';

  @override
  String get notifyAskYes => 'Ingatkan aku';

  @override
  String coachPick(String name) {
    return 'Ketuk $name di nampan untuk memasukkannya ke gelas';
  }

  @override
  String coachFix(String name, String amount) {
    return 'Takaran $name belum pas. Ketuk dan ubah menjadi $amount';
  }

  @override
  String coachRemove(String name) {
    return 'Minuman ini tidak memakai $name. Ketuk, lalu tekan “Keluarkan”';
  }

  @override
  String get coachServe =>
      'Sudah lengkap! Tekan “Sajikan” untuk memberikannya ke pelanggan';

  @override
  String coachPour(String amount) {
    return 'Tahan tombol “Tahan untuk menuang” sampai $amount';
  }

  @override
  String coachPourOk(String amount) {
    return 'Pas $amount! Tekan “Masukkan ke gelas”';
  }

  @override
  String coachPourOver(String amount) {
    return 'Kebanyakan sedikit. Geser kembali ke $amount';
  }

  @override
  String unlockNeed(String cost, String stage) {
    return '$cost Koin lagi untuk membuka $stage';
  }
}
