import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_th.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('id'),
    Locale('ko'),
    Locale('pt'),
    Locale('th'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đế Chế Trà Sữa'**
  String get appTitle;

  /// No description provided for @tapBrew.
  ///
  /// In vi, this message translates to:
  /// **'Chạm pha trà'**
  String get tapBrew;

  /// No description provided for @coinsSuffix.
  ///
  /// In vi, this message translates to:
  /// **' Xu'**
  String get coinsSuffix;

  /// No description provided for @incomePerSecond.
  ///
  /// In vi, this message translates to:
  /// **'+{amount} / giây'**
  String incomePerSecond(String amount);

  /// No description provided for @instantCashButton.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tức thì'**
  String get instantCashButton;

  /// No description provided for @instantCashSnack.
  ///
  /// In vi, this message translates to:
  /// **'Tiền tức thì! +{amount} Xu'**
  String instantCashSnack(String amount);

  /// No description provided for @adNotReadySnack.
  ///
  /// In vi, this message translates to:
  /// **'Quảng cáo chưa sẵn sàng, thử lại sau nhé'**
  String get adNotReadySnack;

  /// No description provided for @stageHeader.
  ///
  /// In vi, this message translates to:
  /// **'🏪 {name}'**
  String stageHeader(String name);

  /// No description provided for @unlockStageButton.
  ///
  /// In vi, this message translates to:
  /// **'Mở khóa {cost} Xu'**
  String unlockStageButton(String cost);

  /// No description provided for @globalBonusChip.
  ///
  /// In vi, this message translates to:
  /// **'🌐 +{percent}%'**
  String globalBonusChip(int percent);

  /// No description provided for @generatorSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'+{amount} Xu/giây mỗi cấp'**
  String generatorSubtitle(String amount);

  /// No description provided for @buyButton.
  ///
  /// In vi, this message translates to:
  /// **'{cost} Xu'**
  String buyButton(String cost);

  /// No description provided for @buyModeMax.
  ///
  /// In vi, this message translates to:
  /// **'MAX'**
  String get buyModeMax;

  /// No description provided for @boostChip.
  ///
  /// In vi, this message translates to:
  /// **'🔥 x3 · {seconds}s'**
  String boostChip(int seconds);

  /// No description provided for @vipSnack.
  ///
  /// In vi, this message translates to:
  /// **'Khách VIP! +{cash} Xu, +{gems} 💎'**
  String vipSnack(String cash, int gems);

  /// No description provided for @iapGemsSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận +{amount} 💎'**
  String iapGemsSnack(String amount);

  /// No description provided for @iapRemoveAdsSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã gỡ quảng cáo. Cảm ơn bạn!'**
  String get iapRemoveAdsSnack;

  /// No description provided for @iapStarterSnack.
  ///
  /// In vi, this message translates to:
  /// **'Gói khởi động: +{amount} 💎'**
  String iapStarterSnack(String amount);

  /// No description provided for @genTraDen.
  ///
  /// In vi, this message translates to:
  /// **'Trà đen'**
  String get genTraDen;

  /// No description provided for @genTranChau.
  ///
  /// In vi, this message translates to:
  /// **'Trân châu'**
  String get genTranChau;

  /// No description provided for @genThach.
  ///
  /// In vi, this message translates to:
  /// **'Thạch'**
  String get genThach;

  /// No description provided for @genPudding.
  ///
  /// In vi, this message translates to:
  /// **'Pudding'**
  String get genPudding;

  /// No description provided for @genKemNuong.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa kem nướng'**
  String get genKemNuong;

  /// No description provided for @genMatcha.
  ///
  /// In vi, this message translates to:
  /// **'Matcha xô'**
  String get genMatcha;

  /// No description provided for @stage1.
  ///
  /// In vi, this message translates to:
  /// **'Xe đẩy vỉa hè'**
  String get stage1;

  /// No description provided for @stage2.
  ///
  /// In vi, this message translates to:
  /// **'Kiosk cửa hàng nhỏ'**
  String get stage2;

  /// No description provided for @stage3.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi cafe sang trọng'**
  String get stage3;

  /// No description provided for @gemShopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cửa Hàng 💎 (có {gems})'**
  String gemShopTitle(String gems);

  /// No description provided for @gemBoostName.
  ///
  /// In vi, this message translates to:
  /// **'Tăng thu nhập'**
  String get gemBoostName;

  /// No description provided for @gemBoostDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}% thu nhập vĩnh viễn mỗi cấp'**
  String gemBoostDesc(int percent);

  /// No description provided for @offlineCapName.
  ///
  /// In vi, this message translates to:
  /// **'Kho lạnh offline'**
  String get offlineCapName;

  /// No description provided for @offlineCapDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{hours} giờ trần tiền offline mỗi cấp'**
  String offlineCapDesc(int hours);

  /// No description provided for @gemItemLevel.
  ///
  /// In vi, this message translates to:
  /// **'{name}  Lv.{level}'**
  String gemItemLevel(String name, int level);

  /// No description provided for @gemCost.
  ///
  /// In vi, this message translates to:
  /// **'{cost} 💎'**
  String gemCost(int cost);

  /// No description provided for @gemInstantStageName.
  ///
  /// In vi, this message translates to:
  /// **'Mở giai đoạn tức thì'**
  String get gemInstantStageName;

  /// No description provided for @gemInstantStageDesc.
  ///
  /// In vi, this message translates to:
  /// **'Mở {stage} ngay, bỏ qua chi phí Xu'**
  String gemInstantStageDesc(String stage);

  /// No description provided for @gemStageUnlockedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã mở {stage}!'**
  String gemStageUnlockedSnack(String stage);

  /// No description provided for @gemTimeSkipName.
  ///
  /// In vi, this message translates to:
  /// **'Tua nhanh'**
  String get gemTimeSkipName;

  /// No description provided for @gemTimeSkipDesc.
  ///
  /// In vi, this message translates to:
  /// **'Nhận ngay {hours} giờ sản xuất'**
  String gemTimeSkipDesc(int hours);

  /// No description provided for @gemTimeSkipRemaining.
  ///
  /// In vi, this message translates to:
  /// **'Còn {remaining}/{max} lượt hôm nay'**
  String gemTimeSkipRemaining(int remaining, int max);

  /// No description provided for @iapSectionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nạp bằng tiền thật'**
  String get iapSectionTitle;

  /// No description provided for @restorePurchases.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục giao dịch'**
  String get restorePurchases;

  /// No description provided for @close.
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get close;

  /// No description provided for @iapGemsDesc.
  ///
  /// In vi, this message translates to:
  /// **'Nạp thêm Kim Cương để mua vật phẩm trong Cửa hàng.'**
  String get iapGemsDesc;

  /// No description provided for @iapRemoveAdsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ quảng cáo'**
  String get iapRemoveAdsTitle;

  /// No description provided for @iapRemoveAdsDesc.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua mọi quảng cáo — vẫn nhận đủ thưởng, không cần xem.'**
  String get iapRemoveAdsDesc;

  /// No description provided for @iapStarterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gói khởi động'**
  String get iapStarterTitle;

  /// No description provided for @iapStarterDesc.
  ///
  /// In vi, this message translates to:
  /// **'Một lần: nhận ngay một túi Kim Cương lớn.'**
  String get iapStarterDesc;

  /// No description provided for @prestigeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng Quyền 🏪'**
  String get prestigeTitle;

  /// No description provided for @prestigeIntro.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi ⭐ Sao cho +{percent}% thu nhập vĩnh viễn.'**
  String prestigeIntro(String percent);

  /// No description provided for @prestigeStarsNow.
  ///
  /// In vi, this message translates to:
  /// **'Sao hiện có'**
  String get prestigeStarsNow;

  /// No description provided for @prestigeStarsValue.
  ///
  /// In vi, this message translates to:
  /// **'{stars} ⭐  (+{percent}%)'**
  String prestigeStarsValue(String stars, String percent);

  /// No description provided for @prestigeNow.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền bây giờ'**
  String get prestigeNow;

  /// No description provided for @prestigeGain.
  ///
  /// In vi, this message translates to:
  /// **'+{stars} ⭐'**
  String prestigeGain(String stars);

  /// No description provided for @prestigeTotalBonus.
  ///
  /// In vi, this message translates to:
  /// **'Tổng bonus sau đó'**
  String get prestigeTotalBonus;

  /// No description provided for @prestigeTotalValue.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}%'**
  String prestigeTotalValue(String percent);

  /// No description provided for @prestigeWarning.
  ///
  /// In vi, this message translates to:
  /// **'⚠️ Reset Xu, cấp nâng cấp và giai đoạn (perk kho Sao có thể giữ lại một phần).'**
  String get prestigeWarning;

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ'**
  String get cancel;

  /// No description provided for @prestigeConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền (+{stars} ⭐)'**
  String prestigeConfirm(String stars);

  /// No description provided for @prestigeNotEnough.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ'**
  String get prestigeNotEnough;

  /// No description provided for @prestigeAdConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC: nhận thêm Xu khởi đầu'**
  String get prestigeAdConfirm;

  /// No description provided for @prestigeSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền thành công! +{stars} ⭐'**
  String prestigeSuccess(String stars);

  /// No description provided for @offlineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng trở lại! 🧋'**
  String get offlineTitle;

  /// No description provided for @offlineComeback.
  ///
  /// In vi, this message translates to:
  /// **'🎁 Quà chào mừng trở lại: +{gems} 💎'**
  String offlineComeback(int gems);

  /// No description provided for @recapTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tổng kết tuần qua'**
  String get recapTitle;

  /// No description provided for @recapEarned.
  ///
  /// In vi, this message translates to:
  /// **'Xu kiếm được'**
  String get recapEarned;

  /// No description provided for @recapTaps.
  ///
  /// In vi, this message translates to:
  /// **'Lần chạm ly'**
  String get recapTaps;

  /// No description provided for @recapBuys.
  ///
  /// In vi, this message translates to:
  /// **'Lần nâng cấp'**
  String get recapBuys;

  /// No description provided for @recapItems.
  ///
  /// In vi, this message translates to:
  /// **'Phụ kiện mới'**
  String get recapItems;

  /// No description provided for @recapAchievements.
  ///
  /// In vi, this message translates to:
  /// **'Thành tựu mới'**
  String get recapAchievements;

  /// No description provided for @recapClose.
  ///
  /// In vi, this message translates to:
  /// **'Tuyệt!'**
  String get recapClose;

  /// No description provided for @offlineBody.
  ///
  /// In vi, this message translates to:
  /// **'Quán vẫn bán trong lúc bạn vắng mặt.\nBạn kiếm được {amount} Xu.'**
  String offlineBody(String amount);

  /// No description provided for @offlineClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get offlineClaim;

  /// No description provided for @offlineDoubleButton.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC ×2'**
  String get offlineDoubleButton;

  /// No description provided for @offlineDoubleSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhân đôi! +{amount} Xu'**
  String offlineDoubleSnack(String amount);

  /// No description provided for @howToPlayTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cách chơi'**
  String get howToPlayTitle;

  /// No description provided for @htpTap.
  ///
  /// In vi, this message translates to:
  /// **'Chạm ly để pha trà và kiếm Xu.'**
  String get htpTap;

  /// No description provided for @htpBuy.
  ///
  /// In vi, this message translates to:
  /// **'Mua nâng cấp để có thu nhập tự động mỗi giây.'**
  String get htpBuy;

  /// No description provided for @htpStage.
  ///
  /// In vi, this message translates to:
  /// **'Đủ Xu thì mở khóa giai đoạn mới, bán món cao cấp hơn.'**
  String get htpStage;

  /// No description provided for @htpCat.
  ///
  /// In vi, this message translates to:
  /// **'Chạm mèo may mắn để nhận Mưa vàng ×3 trong chốc lát.'**
  String get htpCat;

  /// No description provided for @htpVip.
  ///
  /// In vi, this message translates to:
  /// **'Đón khách VIP đi ô tô để nhận Kim Cương 💎.'**
  String get htpVip;

  /// No description provided for @htpGems.
  ///
  /// In vi, this message translates to:
  /// **'Dùng Kim Cương trong Cửa hàng mua nâng cấp vĩnh viễn.'**
  String get htpGems;

  /// No description provided for @htpPrestige.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền để chơi lại và nhận Sao — bonus thu nhập vĩnh viễn.'**
  String get htpPrestige;

  /// No description provided for @htpOffline.
  ///
  /// In vi, this message translates to:
  /// **'Quán vẫn bán khi bạn thoát — quay lại nhận tiền offline.'**
  String get htpOffline;

  /// No description provided for @htpNumberFormat.
  ///
  /// In vi, this message translates to:
  /// **'Số lớn viết tắt: K=nghìn, M=triệu, B=tỷ, T=nghìn tỷ, rồi tới aa, bb, cc... — mỗi bước gấp 1.000 lần bước trước.'**
  String get htpNumberFormat;

  /// No description provided for @language.
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In vi, this message translates to:
  /// **'Theo hệ thống'**
  String get languageSystem;

  /// No description provided for @dailyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Điểm danh hằng ngày'**
  String get dailyTitle;

  /// No description provided for @dailyPrompt.
  ///
  /// In vi, this message translates to:
  /// **'Nhận quà đăng nhập hôm nay!'**
  String get dailyPrompt;

  /// No description provided for @adNotReady.
  ///
  /// In vi, this message translates to:
  /// **'Quảng cáo chưa sẵn sàng, thử lại sau ít giây.'**
  String get adNotReady;

  /// No description provided for @accessoryBat.
  ///
  /// In vi, this message translates to:
  /// **'Dơi đêm'**
  String get accessoryBat;

  /// No description provided for @accessoryJackOLantern.
  ///
  /// In vi, this message translates to:
  /// **'Bí ngô ma quái'**
  String get accessoryJackOLantern;

  /// No description provided for @accessoryGhost.
  ///
  /// In vi, this message translates to:
  /// **'Bóng ma'**
  String get accessoryGhost;

  /// No description provided for @accessoryWitch.
  ///
  /// In vi, this message translates to:
  /// **'Phù thủy'**
  String get accessoryWitch;

  /// No description provided for @accessorySnowman.
  ///
  /// In vi, this message translates to:
  /// **'Người tuyết'**
  String get accessorySnowman;

  /// No description provided for @accessoryChristmasTree.
  ///
  /// In vi, this message translates to:
  /// **'Cây thông Noel'**
  String get accessoryChristmasTree;

  /// No description provided for @accessoryReindeer.
  ///
  /// In vi, this message translates to:
  /// **'Tuần lộc'**
  String get accessoryReindeer;

  /// No description provided for @accessorySanta.
  ///
  /// In vi, this message translates to:
  /// **'Ông già Noel'**
  String get accessorySanta;

  /// No description provided for @accessoryFirecracker.
  ///
  /// In vi, this message translates to:
  /// **'Pháo Tết'**
  String get accessoryFirecracker;

  /// No description provided for @accessoryRedEnvelope.
  ///
  /// In vi, this message translates to:
  /// **'Bao lì xì'**
  String get accessoryRedEnvelope;

  /// No description provided for @accessoryApricotBlossom.
  ///
  /// In vi, this message translates to:
  /// **'Hoa mai vàng'**
  String get accessoryApricotBlossom;

  /// No description provided for @accessoryGoldenGoat.
  ///
  /// In vi, this message translates to:
  /// **'Dê vàng'**
  String get accessoryGoldenGoat;

  /// No description provided for @festivalHalloween.
  ///
  /// In vi, this message translates to:
  /// **'Halloween'**
  String get festivalHalloween;

  /// No description provided for @festivalChristmas.
  ///
  /// In vi, this message translates to:
  /// **'Giáng Sinh'**
  String get festivalChristmas;

  /// No description provided for @festivalTet.
  ///
  /// In vi, this message translates to:
  /// **'Tết Nguyên Đán'**
  String get festivalTet;

  /// No description provided for @festivalSection.
  ///
  /// In vi, this message translates to:
  /// **'Phụ kiện lễ hội (độc quyền)'**
  String get festivalSection;

  /// No description provided for @festivalPackTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gói {name}'**
  String festivalPackTitle(String name);

  /// No description provided for @festivalPackDesc.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi gói nhận 1 món độc quyền CHƯA CÓ, chỉ bán trong dịp lễ. Có đủ rồi thì đổi {gems} 💎. Không giao dịch được.'**
  String festivalPackDesc(int gems);

  /// No description provided for @accessoryChampagne.
  ///
  /// In vi, this message translates to:
  /// **'Ly sâm panh'**
  String get accessoryChampagne;

  /// No description provided for @accessoryPartyPopper.
  ///
  /// In vi, this message translates to:
  /// **'Pháo giấy'**
  String get accessoryPartyPopper;

  /// No description provided for @accessoryFireworks.
  ///
  /// In vi, this message translates to:
  /// **'Pháo hoa'**
  String get accessoryFireworks;

  /// No description provided for @accessoryGoldenSparkler.
  ///
  /// In vi, this message translates to:
  /// **'Pháo hoa vàng'**
  String get accessoryGoldenSparkler;

  /// No description provided for @accessoryLoveLetter.
  ///
  /// In vi, this message translates to:
  /// **'Thư tình'**
  String get accessoryLoveLetter;

  /// No description provided for @accessoryRose.
  ///
  /// In vi, this message translates to:
  /// **'Hoa hồng'**
  String get accessoryRose;

  /// No description provided for @accessoryChocolate.
  ///
  /// In vi, this message translates to:
  /// **'Sô-cô-la'**
  String get accessoryChocolate;

  /// No description provided for @accessoryCupidArrow.
  ///
  /// In vi, this message translates to:
  /// **'Mũi tên thần tình yêu'**
  String get accessoryCupidArrow;

  /// No description provided for @accessoryTulip.
  ///
  /// In vi, this message translates to:
  /// **'Hoa tulip'**
  String get accessoryTulip;

  /// No description provided for @accessoryBouquet.
  ///
  /// In vi, this message translates to:
  /// **'Bó hoa'**
  String get accessoryBouquet;

  /// No description provided for @accessoryLipstick.
  ///
  /// In vi, this message translates to:
  /// **'Son môi'**
  String get accessoryLipstick;

  /// No description provided for @accessoryPrincess.
  ///
  /// In vi, this message translates to:
  /// **'Công chúa'**
  String get accessoryPrincess;

  /// No description provided for @accessoryMooncake.
  ///
  /// In vi, this message translates to:
  /// **'Bánh Trung Thu'**
  String get accessoryMooncake;

  /// No description provided for @accessoryRabbit.
  ///
  /// In vi, this message translates to:
  /// **'Thỏ ngọc'**
  String get accessoryRabbit;

  /// No description provided for @accessoryFullMoon.
  ///
  /// In vi, this message translates to:
  /// **'Trăng rằm'**
  String get accessoryFullMoon;

  /// No description provided for @accessoryLionDance.
  ///
  /// In vi, this message translates to:
  /// **'Múa lân'**
  String get accessoryLionDance;

  /// No description provided for @festivalNewYear.
  ///
  /// In vi, this message translates to:
  /// **'Tết Dương lịch'**
  String get festivalNewYear;

  /// No description provided for @festivalValentine.
  ///
  /// In vi, this message translates to:
  /// **'Valentine'**
  String get festivalValentine;

  /// No description provided for @festivalWomensDay.
  ///
  /// In vi, this message translates to:
  /// **'Quốc tế Phụ nữ 8/3'**
  String get festivalWomensDay;

  /// No description provided for @festivalMidAutumn.
  ///
  /// In vi, this message translates to:
  /// **'Tết Trung Thu'**
  String get festivalMidAutumn;

  /// No description provided for @accessoryWaterGun.
  ///
  /// In vi, this message translates to:
  /// **'Súng nước'**
  String get accessoryWaterGun;

  /// No description provided for @accessoryHibiscus.
  ///
  /// In vi, this message translates to:
  /// **'Hoa dâm bụt'**
  String get accessoryHibiscus;

  /// No description provided for @accessoryTukTuk.
  ///
  /// In vi, this message translates to:
  /// **'Xe tuk tuk'**
  String get accessoryTukTuk;

  /// No description provided for @accessoryGreatWave.
  ///
  /// In vi, this message translates to:
  /// **'Sóng lớn'**
  String get accessoryGreatWave;

  /// No description provided for @accessoryGreenTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà xanh'**
  String get accessoryGreenTea;

  /// No description provided for @accessoryIcedTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà đá'**
  String get accessoryIcedTea;

  /// No description provided for @accessoryFruitPunch.
  ///
  /// In vi, this message translates to:
  /// **'Trà trái cây'**
  String get accessoryFruitPunch;

  /// No description provided for @accessoryGoldenBoba.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa vàng'**
  String get accessoryGoldenBoba;

  /// No description provided for @accessoryVolleyball.
  ///
  /// In vi, this message translates to:
  /// **'Bóng chuyền'**
  String get accessoryVolleyball;

  /// No description provided for @accessorySurfer.
  ///
  /// In vi, this message translates to:
  /// **'Lướt sóng'**
  String get accessorySurfer;

  /// No description provided for @accessoryDolphin.
  ///
  /// In vi, this message translates to:
  /// **'Cá heo'**
  String get accessoryDolphin;

  /// No description provided for @accessorySummerSun.
  ///
  /// In vi, this message translates to:
  /// **'Mặt trời mùa hè'**
  String get accessorySummerSun;

  /// No description provided for @festivalSongkran.
  ///
  /// In vi, this message translates to:
  /// **'Lễ hội té nước Songkran'**
  String get festivalSongkran;

  /// No description provided for @festivalTeaDay.
  ///
  /// In vi, this message translates to:
  /// **'Ngày Trà Sữa'**
  String get festivalTeaDay;

  /// No description provided for @festivalSummer.
  ///
  /// In vi, this message translates to:
  /// **'Lễ hội mùa hè'**
  String get festivalSummer;

  /// No description provided for @todoLbReward.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng top tuần đang chờ bạn nhận'**
  String get todoLbReward;

  /// No description provided for @todoDaily.
  ///
  /// In vi, this message translates to:
  /// **'Có quà chờ bạn nhận'**
  String get todoDaily;

  /// No description provided for @todoPrestige.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền ngay: +{percent}% thu nhập vĩnh viễn'**
  String todoPrestige(String percent);

  /// No description provided for @todoBranch.
  ///
  /// In vi, this message translates to:
  /// **'Chi nhánh có thưởng chờ nhận'**
  String get todoBranch;

  /// No description provided for @dailyClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận quà'**
  String get dailyClaim;

  /// No description provided for @accessoryWheelTitle.
  ///
  /// In vi, this message translates to:
  /// **'Vòng quay phụ kiện'**
  String get accessoryWheelTitle;

  /// No description provided for @accessoryWheelAd.
  ///
  /// In vi, this message translates to:
  /// **'Quay: xem QC (còn {n})'**
  String accessoryWheelAd(int n);

  /// No description provided for @accessoryWheelGems.
  ///
  /// In vi, this message translates to:
  /// **'Quay {gems} 💎'**
  String accessoryWheelGems(int gems);

  /// No description provided for @accessoryPackButton.
  ///
  /// In vi, this message translates to:
  /// **'Gói phụ kiện'**
  String get accessoryPackButton;

  /// No description provided for @accessoryPackTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gói phụ kiện'**
  String get accessoryPackTitle;

  /// No description provided for @accessoryPackBasic.
  ///
  /// In vi, this message translates to:
  /// **'Gói Thường'**
  String get accessoryPackBasic;

  /// No description provided for @accessoryPackRare.
  ///
  /// In vi, this message translates to:
  /// **'Gói Hiếm (bảo đảm từ Hiếm)'**
  String get accessoryPackRare;

  /// No description provided for @accessoryPackEpic.
  ///
  /// In vi, this message translates to:
  /// **'Gói Sử Thi (bảo đảm từ Sử thi)'**
  String get accessoryPackEpic;

  /// No description provided for @accessoryPackSeason.
  ///
  /// In vi, this message translates to:
  /// **'Sự kiện mùa: giảm 25% giá gói, tỉ lệ Sử thi/Huyền thoại ×2!'**
  String get accessoryPackSeason;

  /// No description provided for @accessoryAdDropButton.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC: thêm 1 phụ kiện'**
  String get accessoryAdDropButton;

  /// No description provided for @dailyStreakAtRisk.
  ///
  /// In vi, this message translates to:
  /// **'Bạn bỏ lỡ 1 ngày — chuỗi {days} ngày sắp mất!'**
  String dailyStreakAtRisk(int days);

  /// No description provided for @dailyRestoreGems.
  ///
  /// In vi, this message translates to:
  /// **'Cứu chuỗi ({gems} 💎)'**
  String dailyRestoreGems(int gems);

  /// No description provided for @dailyRestoreAd.
  ///
  /// In vi, this message translates to:
  /// **'Xem quảng cáo để cứu chuỗi'**
  String get dailyRestoreAd;

  /// No description provided for @dailySkipRestore.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua, bắt đầu lại'**
  String get dailySkipRestore;

  /// No description provided for @dailyReward.
  ///
  /// In vi, this message translates to:
  /// **'+{gems} 💎'**
  String dailyReward(String gems);

  /// No description provided for @dailyStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi {days} ngày 🔥'**
  String dailyStreak(int days);

  /// No description provided for @dailyMilestoneBonus.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng mốc chuỗi: +{gems} 💎'**
  String dailyMilestoneBonus(String gems);

  /// No description provided for @dailyVipBonus.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng VIP: +{percent}% 💎'**
  String dailyVipBonus(int percent);

  /// No description provided for @achievementsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thành tựu'**
  String get achievementsTitle;

  /// No description provided for @achEarn.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm tổng {amount} Xu'**
  String achEarn(String amount);

  /// No description provided for @achStage.
  ///
  /// In vi, this message translates to:
  /// **'Đạt giai đoạn {n}'**
  String achStage(int n);

  /// No description provided for @achLevels.
  ///
  /// In vi, this message translates to:
  /// **'Sở hữu tổng {n} cấp nâng cấp'**
  String achLevels(int n);

  /// No description provided for @achPrestige.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền ({n}★ trở lên)'**
  String achPrestige(int n);

  /// No description provided for @achUnlocked.
  ///
  /// In vi, this message translates to:
  /// **'🏆 Mở khoá thành tựu! +{gems} 💎'**
  String achUnlocked(String gems);

  /// No description provided for @prestigeShopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kho Sao ⭐'**
  String get prestigeShopTitle;

  /// No description provided for @prestigeShopSpendable.
  ///
  /// In vi, this message translates to:
  /// **'Còn {stars} ⭐ để tiêu'**
  String prestigeShopSpendable(String stars);

  /// No description provided for @prestigeIncomeName.
  ///
  /// In vi, this message translates to:
  /// **'Siêu thu nhập'**
  String get prestigeIncomeName;

  /// No description provided for @prestigeIncomeDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}% thu nhập vĩnh viễn mỗi cấp'**
  String prestigeIncomeDesc(int percent);

  /// No description provided for @prestigeTapName.
  ///
  /// In vi, this message translates to:
  /// **'Siêu chạm'**
  String get prestigeTapName;

  /// No description provided for @prestigeTapDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}% giá trị chạm mỗi cấp'**
  String prestigeTapDesc(int percent);

  /// No description provided for @prestigeOfflineName.
  ///
  /// In vi, this message translates to:
  /// **'Siêu offline'**
  String get prestigeOfflineName;

  /// No description provided for @prestigeOfflineDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}% thu nhập lúc vắng mỗi cấp'**
  String prestigeOfflineDesc(int percent);

  /// No description provided for @prestigeStartCashName.
  ///
  /// In vi, this message translates to:
  /// **'Vốn khởi nghiệp'**
  String get prestigeStartCashName;

  /// No description provided for @prestigeStartCashDesc.
  ///
  /// In vi, this message translates to:
  /// **'Nhận Xu ngay sau Nhượng quyền (tăng mỗi cấp)'**
  String get prestigeStartCashDesc;

  /// No description provided for @prestigeKeepStageName.
  ///
  /// In vi, this message translates to:
  /// **'Giữ giai đoạn'**
  String get prestigeKeepStageName;

  /// No description provided for @prestigeKeepStageDesc.
  ///
  /// In vi, this message translates to:
  /// **'Sau Nhượng quyền giữ thêm 1 giai đoạn mỗi cấp'**
  String get prestigeKeepStageDesc;

  /// No description provided for @prestigeDiscountName.
  ///
  /// In vi, this message translates to:
  /// **'Mua sỉ'**
  String get prestigeDiscountName;

  /// No description provided for @prestigeDiscountDesc.
  ///
  /// In vi, this message translates to:
  /// **'−{percent}% giá nâng cấp nguồn thu mỗi cấp'**
  String prestigeDiscountDesc(int percent);

  /// No description provided for @prestigeAutoBuyName.
  ///
  /// In vi, this message translates to:
  /// **'Tự động mua'**
  String get prestigeAutoBuyName;

  /// No description provided for @prestigeAutoBuyDesc.
  ///
  /// In vi, this message translates to:
  /// **'Mở khoá công tắc tự mua nguồn đáng mua nhất'**
  String get prestigeAutoBuyDesc;

  /// No description provided for @autoBuyLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tự động mua'**
  String get autoBuyLabel;

  /// No description provided for @prestigeStarCost.
  ///
  /// In vi, this message translates to:
  /// **'{cost} ⭐'**
  String prestigeStarCost(String cost);

  /// No description provided for @questTap.
  ///
  /// In vi, this message translates to:
  /// **'Chạm pha trà {n} lần'**
  String questTap(int n);

  /// No description provided for @questBuy.
  ///
  /// In vi, this message translates to:
  /// **'Mua {n} nâng cấp'**
  String questBuy(int n);

  /// No description provided for @questRepeatEarn.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm thêm {amount} Xu'**
  String questRepeatEarn(String amount);

  /// No description provided for @questClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get questClaim;

  /// No description provided for @iapDoubleTitle.
  ///
  /// In vi, this message translates to:
  /// **'x2 Thu nhập (vĩnh viễn)'**
  String get iapDoubleTitle;

  /// No description provided for @iapDoubleDesc.
  ///
  /// In vi, this message translates to:
  /// **'Gấp đôi mọi thu nhập tự động, mãi mãi'**
  String get iapDoubleDesc;

  /// No description provided for @iapDoubleSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã bật x2 thu nhập vĩnh viễn!'**
  String get iapDoubleSnack;

  /// No description provided for @iapColdStorageTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kho lạnh vĩnh viễn'**
  String get iapColdStorageTitle;

  /// No description provided for @iapColdStorageDesc.
  ///
  /// In vi, this message translates to:
  /// **'Tăng thêm {hours} giờ trần tiền offline, mãi mãi'**
  String iapColdStorageDesc(Object hours);

  /// No description provided for @iapColdStorageSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã tăng trần offline thêm {hours} giờ!'**
  String iapColdStorageSnack(Object hours);

  /// No description provided for @iapComboTitle.
  ///
  /// In vi, this message translates to:
  /// **'Combo: Gỡ QC + x2 Thu nhập'**
  String get iapComboTitle;

  /// No description provided for @iapComboDesc.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ toàn bộ quảng cáo và x2 thu nhập vĩnh viễn, rẻ hơn mua riêng'**
  String get iapComboDesc;

  /// No description provided for @iapComboSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã gỡ quảng cáo và bật x2 thu nhập vĩnh viễn!'**
  String get iapComboSnack;

  /// No description provided for @topupTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mốc nạp & VIP'**
  String get topupTitle;

  /// No description provided for @topupOpen.
  ///
  /// In vi, this message translates to:
  /// **'👑 Mốc nạp & VIP'**
  String get topupOpen;

  /// No description provided for @topupSummary.
  ///
  /// In vi, this message translates to:
  /// **'{points} VIP EXP'**
  String topupSummary(Object points);

  /// No description provided for @topupBuff.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi cấp VIP +{percent}% thu nhập (hiện +{now}%)'**
  String topupBuff(Object now, Object percent);

  /// No description provided for @topupNote.
  ///
  /// In vi, this message translates to:
  /// **'Nạp tiền ở cửa hàng: ~100 EXP mỗi USD (gói lớn nhiều hơn). Mua EXP bằng 💎 đắt hơn nhiều và có giới hạn. Mỗi mốc nhận một lần.'**
  String get topupNote;

  /// No description provided for @topupTier.
  ///
  /// In vi, this message translates to:
  /// **'{points} EXP'**
  String topupTier(Object points);

  /// No description provided for @topupAccessory.
  ///
  /// In vi, this message translates to:
  /// **'+ phụ kiện'**
  String get topupAccessory;

  /// No description provided for @vipTierPerks.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi ngày +{daily} 💎 · tuần +{weekly} 💎 · tháng +{monthly} 💎 (kèm phụ kiện) · +{buff}% thu nhập'**
  String vipTierPerks(int buff, String daily, String monthly, String weekly);

  /// No description provided for @topupClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get topupClaim;

  /// No description provided for @topupClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận'**
  String get topupClaimed;

  /// No description provided for @topupClaimSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận +{gems} 💎'**
  String topupClaimSnack(Object gems);

  /// No description provided for @vipName1.
  ///
  /// In vi, this message translates to:
  /// **'Khách quen'**
  String get vipName1;

  /// No description provided for @vipName2.
  ///
  /// In vi, this message translates to:
  /// **'Mê trà'**
  String get vipName2;

  /// No description provided for @vipName3.
  ///
  /// In vi, this message translates to:
  /// **'Sành trà'**
  String get vipName3;

  /// No description provided for @vipName4.
  ///
  /// In vi, this message translates to:
  /// **'Thượng khách'**
  String get vipName4;

  /// No description provided for @vipName5.
  ///
  /// In vi, this message translates to:
  /// **'Chủ tiệm'**
  String get vipName5;

  /// No description provided for @vipName6.
  ///
  /// In vi, this message translates to:
  /// **'Tỉ phú trà sữa'**
  String get vipName6;

  /// No description provided for @vipName7.
  ///
  /// In vi, this message translates to:
  /// **'Ông trùm'**
  String get vipName7;

  /// No description provided for @vipName8.
  ///
  /// In vi, this message translates to:
  /// **'Hoàng gia'**
  String get vipName8;

  /// No description provided for @vipName9.
  ///
  /// In vi, this message translates to:
  /// **'Huyền thoại'**
  String get vipName9;

  /// No description provided for @vipName10.
  ///
  /// In vi, this message translates to:
  /// **'Đế vương'**
  String get vipName10;

  /// No description provided for @vipBuyExp.
  ///
  /// In vi, this message translates to:
  /// **'Mua {exp} EXP · {gems} 💎'**
  String vipBuyExp(Object exp, Object gems);

  /// No description provided for @vipBuyExpSnack.
  ///
  /// In vi, this message translates to:
  /// **'+{exp} VIP EXP'**
  String vipBuyExpSnack(Object exp);

  /// No description provided for @vipBuyExpCapped.
  ///
  /// In vi, this message translates to:
  /// **'EXP mua bằng 💎 đã chạm giới hạn ({cap}). Các cấp cao hơn chỉ đạt được bằng nạp tiền.'**
  String vipBuyExpCapped(Object cap);

  /// No description provided for @vipBenefitsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quyền lợi VIP'**
  String get vipBenefitsTitle;

  /// No description provided for @vipBenefitsLocked.
  ///
  /// In vi, this message translates to:
  /// **'Đạt VIP 1 để mở khoá quà ngày/tuần/tháng.'**
  String get vipBenefitsLocked;

  /// No description provided for @vipDaily.
  ///
  /// In vi, this message translates to:
  /// **'Hằng ngày'**
  String get vipDaily;

  /// No description provided for @vipWeekly.
  ///
  /// In vi, this message translates to:
  /// **'Hằng tuần'**
  String get vipWeekly;

  /// No description provided for @vipMonthly.
  ///
  /// In vi, this message translates to:
  /// **'Hằng tháng'**
  String get vipMonthly;

  /// No description provided for @vipHowToTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn VIP'**
  String get vipHowToTitle;

  /// No description provided for @vipHtp1.
  ///
  /// In vi, this message translates to:
  /// **'👑 VIP có 10 cấp, mỗi cấp một biệt danh. Cấp hiện thành nhãn \"VIP n\" cạnh tên bạn ở bảng xếp hạng và trong Hội. Từ VIP 5, tên bạn có thêm dòng danh hiệu ở mọi bảng xếp hạng, có chấm xanh khi online và cả server thấy banner khi bạn vào game.'**
  String get vipHtp1;

  /// No description provided for @vipHtp2.
  ///
  /// In vi, this message translates to:
  /// **'⭐ EXP VIP: nạp tiền thật trong cửa hàng (~100 EXP mỗi USD, gói 💎 lớn được thêm) hoặc mua bằng 💎 ({gems} 💎 → {exp} EXP, tối đa {cap} EXP — nên VIP 7–10 chỉ đạt được bằng nạp thật).'**
  String vipHtp2(Object cap, Object exp, Object gems);

  /// No description provided for @vipHtp3.
  ///
  /// In vi, this message translates to:
  /// **'📈 Quyền lợi: +{percent}% thu nhập tự động mỗi cấp (vĩnh viễn) và thưởng mốc một lần cho từng cấp (💎, có cấp kèm phụ kiện).'**
  String vipHtp3(Object percent);

  /// No description provided for @vipHtp4.
  ///
  /// In vi, this message translates to:
  /// **'🎁 Quà hằng ngày / tuần / tháng: 💎 tăng theo cấp, quà tuần và tháng kèm một phụ kiện. Đổi kỳ lúc 00:00 UTC (tuần bắt đầu thứ Hai, tháng theo lịch).'**
  String get vipHtp4;

  /// No description provided for @vipHtp5.
  ///
  /// In vi, this message translates to:
  /// **'♻️ Khác VIP Pass 30 ngày: VIP Pass (gỡ QC, x2 thu nhập…) là vé có hạn; cấp VIP này không bao giờ mất và hai thứ cộng dồn.'**
  String get vipHtp5;

  /// No description provided for @vipHtp6.
  ///
  /// In vi, this message translates to:
  /// **'📍 Mở ở Cửa hàng 💎 → nút 👑.'**
  String get vipHtp6;

  /// No description provided for @vipLbTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng VIP'**
  String get vipLbTitle;

  /// No description provided for @vipLbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai trong bảng xếp hạng VIP.'**
  String get vipLbEmpty;

  /// No description provided for @vipLbNoVip.
  ///
  /// In vi, this message translates to:
  /// **'Đạt VIP 1 để có tên trên bảng xếp hạng VIP.'**
  String get vipLbNoVip;

  /// No description provided for @vipLbExp.
  ///
  /// In vi, this message translates to:
  /// **'{exp} EXP'**
  String vipLbExp(Object exp);

  /// No description provided for @vipOnlineBanner.
  ///
  /// In vi, this message translates to:
  /// **'👑 {title} {nickname} vừa online!'**
  String vipOnlineBanner(Object nickname, Object title);

  /// No description provided for @emailGateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Liên kết email để nạp'**
  String get emailGateTitle;

  /// No description provided for @emailGateBody.
  ///
  /// In vi, this message translates to:
  /// **'Giao dịch nạp được gắn với tài khoản của bạn để khôi phục được khi đổi máy hoặc có sự cố. Hãy liên kết email trước (miễn phí, mất khoảng một phút).'**
  String get emailGateBody;

  /// No description provided for @emailGateOnlineTitle.
  ///
  /// In vi, this message translates to:
  /// **'Liên kết email để chơi online'**
  String get emailGateOnlineTitle;

  /// No description provided for @emailGateOnlineBody.
  ///
  /// In vi, this message translates to:
  /// **'Hội, Chợ, Đấu Trường và bảng xếp hạng cần tài khoản đã liên kết email — để dữ liệu của bạn được giữ an toàn và khôi phục được khi đổi máy hoặc cài lại. Miễn phí, chỉ mất khoảng một phút.'**
  String get emailGateOnlineBody;

  /// No description provided for @emailGateLink.
  ///
  /// In vi, this message translates to:
  /// **'Liên kết email'**
  String get emailGateLink;

  /// No description provided for @iapGemsFirstSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhận +{amount} 💎 — thưởng mua lần đầu gấp đôi!'**
  String iapGemsFirstSnack(Object amount);

  /// No description provided for @iapFirstBuyNote.
  ///
  /// In vi, this message translates to:
  /// **'🎉 Mua lần đầu: nhận gấp đôi 💎!'**
  String get iapFirstBuyNote;

  /// No description provided for @guildGiftTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tặng 💎'**
  String get guildGiftTooltip;

  /// No description provided for @guildGiftTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tặng 💎 cho {nickname}'**
  String guildGiftTitle(Object nickname);

  /// No description provided for @guildGiftHint.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa {cap} 💎 mỗi ngày. Người nhận có {days} ngày để nhận quà.'**
  String guildGiftHint(Object cap, Object days);

  /// No description provided for @guildGiftSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã tặng {amount} 💎 cho {nickname}'**
  String guildGiftSent(Object amount, Object nickname);

  /// No description provided for @guildGiftInboxTitle.
  ///
  /// In vi, this message translates to:
  /// **'🎁 Quà từ hội viên ({count})'**
  String guildGiftInboxTitle(Object count);

  /// No description provided for @guildGiftFrom.
  ///
  /// In vi, this message translates to:
  /// **'{nickname} · +{amount} 💎'**
  String guildGiftFrom(Object amount, Object nickname);

  /// No description provided for @guildGiftClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận +{amount} 💎'**
  String guildGiftClaimed(Object amount);

  /// No description provided for @guildErrGiftLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay đã hết lượt tặng 💎 (bạn tặng tối đa {send} 💎/ngày, một người nhận tối đa {receive} 💎/ngày).'**
  String guildErrGiftLimit(Object receive, Object send);

  /// No description provided for @vipTitlePick.
  ///
  /// In vi, this message translates to:
  /// **'Danh hiệu hiển thị dưới tên'**
  String get vipTitlePick;

  /// No description provided for @vipTitleAuto.
  ///
  /// In vi, this message translates to:
  /// **'Tự động (cao nhất)'**
  String get vipTitleAuto;

  /// No description provided for @vipTitleHide.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn'**
  String get vipTitleHide;

  /// No description provided for @marketFilterWish.
  ///
  /// In vi, this message translates to:
  /// **'Muốn mua'**
  String get marketFilterWish;

  /// No description provided for @guildErrGemsSpend.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ 💎.'**
  String get guildErrGemsSpend;

  /// No description provided for @guildCreateVipDiscount.
  ///
  /// In vi, this message translates to:
  /// **'Ưu đãi VIP: giảm {percent}% phí tạo hội'**
  String guildCreateVipDiscount(Object percent);

  /// No description provided for @guildLbTabVip.
  ///
  /// In vi, this message translates to:
  /// **'VIP'**
  String get guildLbTabVip;

  /// No description provided for @guildLbVipEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có hội nào có thành viên VIP trên bảng.'**
  String get guildLbVipEmpty;

  /// No description provided for @guildLbVipNote.
  ///
  /// In vi, this message translates to:
  /// **'Tổng VIP EXP của các thành viên (chỉ tính người đã đặt biệt danh).'**
  String get guildLbVipNote;

  /// No description provided for @guildVipExpTotal.
  ///
  /// In vi, this message translates to:
  /// **'{exp} EXP'**
  String guildVipExpTotal(Object exp);

  /// No description provided for @guildVipBonusLine.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng VIP: {members} thành viên VIP → +{pct}% thu nhập cả hội'**
  String guildVipBonusLine(Object members, Object pct);

  /// No description provided for @guildVipBonusHint.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi thành viên từ VIP {level} cộng +{per}% thu nhập cho cả hội (tối đa +{cap}%)'**
  String guildVipBonusHint(Object cap, Object level, Object per);

  /// No description provided for @reminderVipTitle.
  ///
  /// In vi, this message translates to:
  /// **'👑 Quà VIP đang chờ bạn'**
  String get reminderVipTitle;

  /// No description provided for @reminderVipDailyBody.
  ///
  /// In vi, this message translates to:
  /// **'Quà VIP, điểm danh và nhiệm vụ hôm nay đã sẵn sàng — vào nhận ngay!'**
  String get reminderVipDailyBody;

  /// No description provided for @reminderVipWeeklyBody.
  ///
  /// In vi, this message translates to:
  /// **'Quà VIP hằng tuần (kèm phụ kiện) đã sẵn sàng!'**
  String get reminderVipWeeklyBody;

  /// No description provided for @reminderVipMonthlyBody.
  ///
  /// In vi, this message translates to:
  /// **'Quà VIP hằng tháng đã về — một phần quà lớn đang chờ!'**
  String get reminderVipMonthlyBody;

  /// No description provided for @reminderVipUnclaimedBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn vẫn còn quà VIP chưa nhận hôm nay.'**
  String get reminderVipUnclaimedBody;

  /// No description provided for @dealTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ưu đãi hôm nay'**
  String get dealTitle;

  /// No description provided for @dealResets.
  ///
  /// In vi, this message translates to:
  /// **'Đổi lúc 00:00 UTC · còn {time}'**
  String dealResets(Object time);

  /// No description provided for @dealClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay đã mua — mai quay lại nhé'**
  String get dealClaimed;

  /// No description provided for @dealGotAccessory.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {name}!'**
  String dealGotAccessory(Object name);

  /// No description provided for @dealUnavailable.
  ///
  /// In vi, this message translates to:
  /// **'Hiện chưa mua được ưu đãi này.'**
  String get dealUnavailable;

  /// No description provided for @guildBossTitle.
  ///
  /// In vi, this message translates to:
  /// **'Boss tuần của Hội'**
  String get guildBossTitle;

  /// No description provided for @guildBossTier.
  ///
  /// In vi, this message translates to:
  /// **'Bậc {tier}'**
  String guildBossTier(Object tier);

  /// No description provided for @guildBossProgress.
  ///
  /// In vi, this message translates to:
  /// **'{damage} / {hp} sát thương'**
  String guildBossProgress(Object damage, Object hp);

  /// No description provided for @guildBossClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận rương: +{gems} 💎 +{coins} Xu Hội'**
  String guildBossClaim(Object coins, Object gems);

  /// No description provided for @guildBossClaimedLabel.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận rương'**
  String get guildBossClaimedLabel;

  /// No description provided for @guildBossClaimedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhận rương boss: +{gems} 💎 +{coins} Xu Hội'**
  String guildBossClaimedSnack(Object coins, Object gems);

  /// No description provided for @guildBossErrAlive.
  ///
  /// In vi, this message translates to:
  /// **'Boss chưa bị hạ.'**
  String get guildBossErrAlive;

  /// No description provided for @guildBossName1.
  ///
  /// In vi, this message translates to:
  /// **'Rồng Trân Châu'**
  String get guildBossName1;

  /// No description provided for @guildBossName2.
  ///
  /// In vi, this message translates to:
  /// **'Quái Vật Đá Bào'**
  String get guildBossName2;

  /// No description provided for @guildBossName3.
  ///
  /// In vi, this message translates to:
  /// **'Mực Khổng Lồ Trà Đen'**
  String get guildBossName3;

  /// No description provided for @guildBossName4.
  ///
  /// In vi, this message translates to:
  /// **'Gấu Pudding'**
  String get guildBossName4;

  /// No description provided for @guildBossName5.
  ///
  /// In vi, this message translates to:
  /// **'Hổ Matcha'**
  String get guildBossName5;

  /// No description provided for @guildBossName6.
  ///
  /// In vi, this message translates to:
  /// **'Phượng Hoàng Kem Phô Mai'**
  String get guildBossName6;

  /// No description provided for @accessoryVipWatch.
  ///
  /// In vi, this message translates to:
  /// **'Đồng Hồ Sang Trọng'**
  String get accessoryVipWatch;

  /// No description provided for @accessoryVipLuggage.
  ///
  /// In vi, this message translates to:
  /// **'Vali Hạng Sang'**
  String get accessoryVipLuggage;

  /// No description provided for @accessoryVipBriefcase.
  ///
  /// In vi, this message translates to:
  /// **'Cặp Da Doanh Nhân'**
  String get accessoryVipBriefcase;

  /// No description provided for @accessoryVipTophat.
  ///
  /// In vi, this message translates to:
  /// **'Mũ Quý Ông'**
  String get accessoryVipTophat;

  /// No description provided for @accessoryVipRacecar.
  ///
  /// In vi, this message translates to:
  /// **'Siêu Xe'**
  String get accessoryVipRacecar;

  /// No description provided for @accessoryVipHeli.
  ///
  /// In vi, this message translates to:
  /// **'Trực Thăng'**
  String get accessoryVipHeli;

  /// No description provided for @accessoryVipYacht.
  ///
  /// In vi, this message translates to:
  /// **'Du Thuyền'**
  String get accessoryVipYacht;

  /// No description provided for @accessoryVipJet.
  ///
  /// In vi, this message translates to:
  /// **'Máy Bay Riêng'**
  String get accessoryVipJet;

  /// No description provided for @vipShopOpen.
  ///
  /// In vi, this message translates to:
  /// **'🛍️ Cửa hàng VIP'**
  String get vipShopOpen;

  /// No description provided for @vipShopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cửa hàng VIP'**
  String get vipShopTitle;

  /// No description provided for @vipCoinsLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xu VIP: {n}'**
  String vipCoinsLabel(Object n);

  /// No description provided for @vipShopLocked.
  ///
  /// In vi, this message translates to:
  /// **'Cần VIP {level}'**
  String vipShopLocked(Object level);

  /// No description provided for @vipShopOwned.
  ///
  /// In vi, this message translates to:
  /// **'Đã có'**
  String get vipShopOwned;

  /// No description provided for @vipShopNeedCoins.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ Xu VIP'**
  String get vipShopNeedCoins;

  /// No description provided for @vipShopBoughtSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi: {name}!'**
  String vipShopBoughtSnack(Object name);

  /// No description provided for @vipShopHint.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm Xu VIP bằng cách nhận quà VIP hằng ngày, tuần, tháng.'**
  String get vipShopHint;

  /// No description provided for @vipBenefitSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhận +{gems} 💎 +{coins} Xu VIP'**
  String vipBenefitSnack(Object coins, Object gems);

  /// No description provided for @vipItemsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Độc quyền VIP'**
  String get vipItemsTitle;

  /// No description provided for @vipShopPrice.
  ///
  /// In vi, this message translates to:
  /// **'{n} Xu VIP'**
  String vipShopPrice(Object n);

  /// No description provided for @vipEntryHint.
  ///
  /// In vi, this message translates to:
  /// **'Nạp để mở khoá quà VIP hằng ngày, tuần, tháng'**
  String get vipEntryHint;

  /// No description provided for @settingsWebsite.
  ///
  /// In vi, this message translates to:
  /// **'Trang web'**
  String get settingsWebsite;

  /// No description provided for @settingsLinks.
  ///
  /// In vi, this message translates to:
  /// **'Website & mạng xã hội'**
  String get settingsLinks;

  /// No description provided for @settingsWebGuide.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn chơi (trên web)'**
  String get settingsWebGuide;

  /// No description provided for @guideOnWeb.
  ///
  /// In vi, this message translates to:
  /// **'Xem hướng dẫn đầy đủ trên web'**
  String get guideOnWeb;

  /// No description provided for @webOpenFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không mở được trang web. Kiểm tra mạng rồi thử lại.'**
  String get webOpenFailed;

  /// No description provided for @webBoardOpenTip.
  ///
  /// In vi, this message translates to:
  /// **'Xem bảng xếp hạng này trên web'**
  String get webBoardOpenTip;

  /// No description provided for @webBoardShareTip.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ liên kết bảng xếp hạng'**
  String get webBoardShareTip;

  /// No description provided for @webBoardShareText.
  ///
  /// In vi, this message translates to:
  /// **'Xem bảng xếp hạng Boba Empire nè: {url}'**
  String webBoardShareText(Object url);

  /// No description provided for @settingsShareProfile.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ hồ sơ xếp hạng của tôi'**
  String get settingsShareProfile;

  /// No description provided for @profileShareText.
  ///
  /// In vi, this message translates to:
  /// **'Xem thứ hạng của {name} trong Boba Empire nè: {url}'**
  String profileShareText(String name, String url);

  /// No description provided for @profileTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ: {name}'**
  String profileTitle(String name);

  /// No description provided for @profileBoardIncome.
  ///
  /// In vi, this message translates to:
  /// **'Thu nhập'**
  String get profileBoardIncome;

  /// No description provided for @profileBoardPearls.
  ///
  /// In vi, this message translates to:
  /// **'Trân châu'**
  String get profileBoardPearls;

  /// No description provided for @profileBoardCollection.
  ///
  /// In vi, this message translates to:
  /// **'Sưu tầm'**
  String get profileBoardCollection;

  /// No description provided for @profileBoardSpeed.
  ///
  /// In vi, this message translates to:
  /// **'Tốc độ cốt truyện'**
  String get profileBoardSpeed;

  /// No description provided for @profileBoardVip.
  ///
  /// In vi, this message translates to:
  /// **'VIP'**
  String get profileBoardVip;

  /// No description provided for @profileNoRanks.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có hạng nào trên bảng xếp hạng.'**
  String get profileNoRanks;

  /// No description provided for @myProfileTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ của tôi'**
  String get myProfileTitle;

  /// No description provided for @myProfileChangeAvatar.
  ///
  /// In vi, this message translates to:
  /// **'Đổi ảnh đại diện'**
  String get myProfileChangeAvatar;

  /// No description provided for @myProfileRemoveAvatar.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ ảnh'**
  String get myProfileRemoveAvatar;

  /// No description provided for @myProfileAvatarFail.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được ảnh. Cần mạng và tài khoản đã liên kết email.'**
  String get myProfileAvatarFail;

  /// No description provided for @myProfileAvatarTooBig.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh quá lớn, hãy chọn ảnh khác.'**
  String get myProfileAvatarTooBig;

  /// No description provided for @myProfileNoNickname.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đặt biệt danh. Vào một bảng xếp hạng để đặt tên.'**
  String get myProfileNoNickname;

  /// No description provided for @myProfileStatStage.
  ///
  /// In vi, this message translates to:
  /// **'Giai đoạn'**
  String get myProfileStatStage;

  /// No description provided for @myProfileStatEarned.
  ///
  /// In vi, this message translates to:
  /// **'Tổng thu'**
  String get myProfileStatEarned;

  /// No description provided for @myProfileStatStars.
  ///
  /// In vi, this message translates to:
  /// **'Sao'**
  String get myProfileStatStars;

  /// No description provided for @myProfileStatAscend.
  ///
  /// In vi, this message translates to:
  /// **'Thăng Thiên'**
  String get myProfileStatAscend;

  /// No description provided for @myProfileStatVip.
  ///
  /// In vi, this message translates to:
  /// **'VIP'**
  String get myProfileStatVip;

  /// No description provided for @myProfileStatCollection.
  ///
  /// In vi, this message translates to:
  /// **'Sưu tập'**
  String get myProfileStatCollection;

  /// No description provided for @myProfileStatAchievements.
  ///
  /// In vi, this message translates to:
  /// **'Thành tựu'**
  String get myProfileStatAchievements;

  /// No description provided for @trophyRoomTitle.
  ///
  /// In vi, this message translates to:
  /// **'Phòng truyền thống'**
  String get trophyRoomTitle;

  /// No description provided for @trophyFirstBranch.
  ///
  /// In vi, this message translates to:
  /// **'Chi nhánh đầu tiên'**
  String get trophyFirstBranch;

  /// No description provided for @trophyAllBranches.
  ///
  /// In vi, this message translates to:
  /// **'Phủ sóng mọi thành phố'**
  String get trophyAllBranches;

  /// No description provided for @trophyMaxBranch.
  ///
  /// In vi, this message translates to:
  /// **'Chi nhánh cấp tối đa'**
  String get trophyMaxBranch;

  /// No description provided for @trophyMoon.
  ///
  /// In vi, this message translates to:
  /// **'Huyền thoại Mặt Trăng'**
  String get trophyMoon;

  /// No description provided for @trophyAscend.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ Nguyên đầu tiên'**
  String get trophyAscend;

  /// No description provided for @trophyAscend4.
  ///
  /// In vi, this message translates to:
  /// **'Vượt bốn Kỷ Nguyên'**
  String get trophyAscend4;

  /// No description provided for @trophyCollector.
  ///
  /// In vi, this message translates to:
  /// **'Nhà sưu tập'**
  String get trophyCollector;

  /// No description provided for @trophyFullCollection.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập trọn vẹn'**
  String get trophyFullCollection;

  /// No description provided for @trophyAchievements.
  ///
  /// In vi, this message translates to:
  /// **'Cả làng thành tựu'**
  String get trophyAchievements;

  /// No description provided for @trophyStory.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tất cốt truyện'**
  String get trophyStory;

  /// No description provided for @trophyVip.
  ///
  /// In vi, this message translates to:
  /// **'VIP tối thượng'**
  String get trophyVip;

  /// No description provided for @trophyEarned.
  ///
  /// In vi, this message translates to:
  /// **'Đã đạt'**
  String get trophyEarned;

  /// No description provided for @myProfileRanks.
  ///
  /// In vi, this message translates to:
  /// **'Xem hạng của tôi'**
  String get myProfileRanks;

  /// No description provided for @myProfileShare.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ hồ sơ'**
  String get myProfileShare;

  /// No description provided for @avatarReport.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo ảnh'**
  String get avatarReport;

  /// No description provided for @avatarReportConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo ảnh đại diện này là vi phạm (hình ảnh không phù hợp)?'**
  String get avatarReportConfirm;

  /// No description provided for @avatarReportSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi báo cáo. Cảm ơn bạn!'**
  String get avatarReportSent;

  /// No description provided for @avatarReportFail.
  ///
  /// In vi, this message translates to:
  /// **'Không gửi được báo cáo. Cần mạng và tài khoản đã liên kết email.'**
  String get avatarReportFail;

  /// No description provided for @titlePickerTitle.
  ///
  /// In vi, this message translates to:
  /// **'Danh hiệu'**
  String get titlePickerTitle;

  /// No description provided for @profileGender.
  ///
  /// In vi, this message translates to:
  /// **'Giới tính'**
  String get profileGender;

  /// No description provided for @profileGenderMale.
  ///
  /// In vi, this message translates to:
  /// **'Nam'**
  String get profileGenderMale;

  /// No description provided for @profileGenderFemale.
  ///
  /// In vi, this message translates to:
  /// **'Nữ'**
  String get profileGenderFemale;

  /// No description provided for @profileGenderOther.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get profileGenderOther;

  /// No description provided for @profileGenderHint.
  ///
  /// In vi, this message translates to:
  /// **'Tuỳ chọn, hiện trên hồ sơ công khai. Bấm lại để ẩn.'**
  String get profileGenderHint;

  /// No description provided for @titlePickerNone.
  ///
  /// In vi, this message translates to:
  /// **'Không dùng danh hiệu'**
  String get titlePickerNone;

  /// No description provided for @titlePickerHint.
  ///
  /// In vi, this message translates to:
  /// **'Mở khoá bằng tiến độ. Danh hiệu chọn sẽ hiện trên hồ sơ công khai (cần tài khoản liên kết email).'**
  String get titlePickerHint;

  /// No description provided for @playerTitleTycoon.
  ///
  /// In vi, this message translates to:
  /// **'Ông Chủ Chuỗi'**
  String get playerTitleTycoon;

  /// No description provided for @playerTitleTycoonHint.
  ///
  /// In vi, this message translates to:
  /// **'Đạt giai đoạn 5'**
  String get playerTitleTycoonHint;

  /// No description provided for @playerTitleMogul.
  ///
  /// In vi, this message translates to:
  /// **'Đại Gia'**
  String get playerTitleMogul;

  /// No description provided for @playerTitleMogulHint.
  ///
  /// In vi, this message translates to:
  /// **'Đạt giai đoạn 10'**
  String get playerTitleMogulHint;

  /// No description provided for @playerTitleLegend.
  ///
  /// In vi, this message translates to:
  /// **'Huyền Thoại'**
  String get playerTitleLegend;

  /// No description provided for @playerTitleLegendHint.
  ///
  /// In vi, this message translates to:
  /// **'Đạt giai đoạn 18'**
  String get playerTitleLegendHint;

  /// No description provided for @playerTitleTimewalker.
  ///
  /// In vi, this message translates to:
  /// **'Lữ Khách Thời Gian'**
  String get playerTitleTimewalker;

  /// No description provided for @playerTitleTimewalkerHint.
  ///
  /// In vi, this message translates to:
  /// **'Thăng Thiên ít nhất 1 lần'**
  String get playerTitleTimewalkerHint;

  /// No description provided for @playerTitleStargazer.
  ///
  /// In vi, this message translates to:
  /// **'Người Hái Sao'**
  String get playerTitleStargazer;

  /// No description provided for @playerTitleStargazerHint.
  ///
  /// In vi, this message translates to:
  /// **'Có 50 Sao'**
  String get playerTitleStargazerHint;

  /// No description provided for @playerTitleCollector.
  ///
  /// In vi, this message translates to:
  /// **'Nhà Sưu Tập'**
  String get playerTitleCollector;

  /// No description provided for @playerTitleCollectorHint.
  ///
  /// In vi, this message translates to:
  /// **'Sở hữu 100 phụ kiện'**
  String get playerTitleCollectorHint;

  /// No description provided for @playerTitleVip.
  ///
  /// In vi, this message translates to:
  /// **'Quý Tộc VIP'**
  String get playerTitleVip;

  /// No description provided for @playerTitleVipHint.
  ///
  /// In vi, this message translates to:
  /// **'Đạt VIP 5'**
  String get playerTitleVipHint;

  /// No description provided for @profileViewButton.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ'**
  String get profileViewButton;

  /// No description provided for @profileOpenWeb.
  ///
  /// In vi, this message translates to:
  /// **'Xem trên web'**
  String get profileOpenWeb;

  /// No description provided for @refEntry.
  ///
  /// In vi, this message translates to:
  /// **'👥 Mời bạn bè'**
  String get refEntry;

  /// No description provided for @refEntryNote.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {gems} 💎 cho mỗi bạn tham gia'**
  String refEntryNote(Object gems);

  /// No description provided for @refTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mời bạn bè'**
  String get refTitle;

  /// No description provided for @refYourCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã mời của bạn'**
  String get refYourCode;

  /// No description provided for @refCopy.
  ///
  /// In vi, this message translates to:
  /// **'Chép mã'**
  String get refCopy;

  /// No description provided for @refCopied.
  ///
  /// In vi, this message translates to:
  /// **'Đã chép mã'**
  String get refCopied;

  /// No description provided for @refShare.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ'**
  String get refShare;

  /// No description provided for @refShareText.
  ///
  /// In vi, this message translates to:
  /// **'Chơi Boba Empire cùng mình nhé! Nhập mã mời {code} để nhận 💎 thưởng: https://bobaempiregame.com'**
  String refShareText(Object code);

  /// No description provided for @refStats.
  ///
  /// In vi, this message translates to:
  /// **'Đã mời: {invited}/{max} · đạt mục tiêu: {reached}'**
  String refStats(Object invited, Object max, Object reached);

  /// No description provided for @refRule.
  ///
  /// In vi, this message translates to:
  /// **'Bạn nhận {gems} 💎 cho mỗi bạn đạt giai đoạn {stage}. Bạn của bạn cũng nhận 💎 khi nhập mã.'**
  String refRule(Object gems, Object stage);

  /// No description provided for @refClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận +{gems} 💎'**
  String refClaim(Object gems);

  /// No description provided for @refClaimedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận +{gems} 💎'**
  String refClaimedSnack(Object gems);

  /// No description provided for @refEnterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Có mã của bạn bè?'**
  String get refEnterTitle;

  /// No description provided for @refEnterHint.
  ///
  /// In vi, this message translates to:
  /// **'Mã mời'**
  String get refEnterHint;

  /// No description provided for @refRedeem.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã'**
  String get refRedeem;

  /// No description provided for @refRedeemedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Mã hợp lệ: +{gems} 💎'**
  String refRedeemedSnack(Object gems);

  /// No description provided for @refErrEmail.
  ///
  /// In vi, this message translates to:
  /// **'Hãy liên kết email trước.'**
  String get refErrEmail;

  /// No description provided for @refErrNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy mã này.'**
  String get refErrNotFound;

  /// No description provided for @refErrInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không thể dùng mã này.'**
  String get refErrInvalid;

  /// No description provided for @refErrAlready.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã dùng một mã mời rồi.'**
  String get refErrAlready;

  /// No description provided for @refErrFull.
  ///
  /// In vi, this message translates to:
  /// **'Mã này đã hết lượt mời.'**
  String get refErrFull;

  /// No description provided for @refErrNothing.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có gì để nhận.'**
  String get refErrNothing;

  /// No description provided for @refErrNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi mạng, thử lại nhé.'**
  String get refErrNetwork;

  /// No description provided for @vipLbOpen.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng VIP'**
  String get vipLbOpen;

  /// No description provided for @rewardsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm thêm 🎁'**
  String get rewardsTitle;

  /// No description provided for @dailyHubTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ & Quà'**
  String get dailyHubTitle;

  /// No description provided for @dailyChip.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ'**
  String get dailyChip;

  /// No description provided for @dailyHubTabDaily.
  ///
  /// In vi, this message translates to:
  /// **'Ngày'**
  String get dailyHubTabDaily;

  /// No description provided for @dailyHubTabWeekly.
  ///
  /// In vi, this message translates to:
  /// **'Tuần'**
  String get dailyHubTabWeekly;

  /// No description provided for @dailyHubTabRewards.
  ///
  /// In vi, this message translates to:
  /// **'Quà 🎁'**
  String get dailyHubTabRewards;

  /// No description provided for @rewardsChip.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm thêm'**
  String get rewardsChip;

  /// No description provided for @rewardAutoTapName.
  ///
  /// In vi, this message translates to:
  /// **'Tự động chạm {m} phút'**
  String rewardAutoTapName(int m);

  /// No description provided for @rewardAutoTapActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang bật · còn {t}'**
  String rewardAutoTapActive(String t);

  /// No description provided for @rewardAutoTapVip.
  ///
  /// In vi, this message translates to:
  /// **'VIP {n}+ được tự động chạm vĩnh viễn'**
  String rewardAutoTapVip(int n);

  /// No description provided for @rewardAutoTapHint.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC để tự chạm cốc trà (VIP {n}+ bật vĩnh viễn)'**
  String rewardAutoTapHint(int n);

  /// No description provided for @rewardAutoTapSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã bật tự động chạm! Chỉ cộng Xu, không tính điểm Hội/nhiệm vụ.'**
  String get rewardAutoTapSnack;

  /// No description provided for @rewardX2Name.
  ///
  /// In vi, this message translates to:
  /// **'x2 thu nhập 24 giờ'**
  String get rewardX2Name;

  /// No description provided for @rewardX2Active.
  ///
  /// In vi, this message translates to:
  /// **'Đang bật · còn {hours}h'**
  String rewardX2Active(int hours);

  /// No description provided for @rewardX2Snack.
  ///
  /// In vi, this message translates to:
  /// **'Đã bật x2 thu nhập 24 giờ!'**
  String get rewardX2Snack;

  /// No description provided for @rewardGemsName.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {gems} 💎'**
  String rewardGemsName(int gems);

  /// No description provided for @rewardTimeSkip.
  ///
  /// In vi, this message translates to:
  /// **'Tua nhanh {hours} giờ'**
  String rewardTimeSkip(int hours);

  /// No description provided for @watchAd.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC'**
  String get watchAd;

  /// No description provided for @piggyName.
  ///
  /// In vi, this message translates to:
  /// **'Heo đất'**
  String get piggyName;

  /// No description provided for @piggyBreak.
  ///
  /// In vi, this message translates to:
  /// **'Đập'**
  String get piggyBreak;

  /// No description provided for @piggySnack.
  ///
  /// In vi, this message translates to:
  /// **'Đập heo: +{gems} 💎'**
  String piggySnack(String gems);

  /// No description provided for @iapVipTitle.
  ///
  /// In vi, this message translates to:
  /// **'VIP Pass 30 ngày 👑'**
  String get iapVipTitle;

  /// No description provided for @iapVipDesc.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ QC + x2 thu nhập + 50💎/ngày + trần offline+'**
  String get iapVipDesc;

  /// No description provided for @iapVipSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã kích hoạt VIP 30 ngày! 👑'**
  String get iapVipSnack;

  /// No description provided for @genDuongDen.
  ///
  /// In vi, this message translates to:
  /// **'Sữa tươi đường đen'**
  String get genDuongDen;

  /// No description provided for @genBrulee.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa nướng'**
  String get genBrulee;

  /// No description provided for @genCheeseFoam.
  ///
  /// In vi, this message translates to:
  /// **'Kem phô mai'**
  String get genCheeseFoam;

  /// No description provided for @genTraTraiCay.
  ///
  /// In vi, this message translates to:
  /// **'Trà trái cây'**
  String get genTraTraiCay;

  /// No description provided for @genBobaVang.
  ///
  /// In vi, this message translates to:
  /// **'Boba vàng'**
  String get genBobaVang;

  /// No description provided for @genGalaxy.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa ngân hà'**
  String get genGalaxy;

  /// No description provided for @genQuantumTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa lượng tử'**
  String get genQuantumTea;

  /// No description provided for @genAiTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa AI'**
  String get genAiTea;

  /// No description provided for @genParallelTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa vũ trụ song song'**
  String get genParallelTea;

  /// No description provided for @genNftTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa NFT'**
  String get genNftTea;

  /// No description provided for @genTimeTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa xuyên thời gian'**
  String get genTimeTea;

  /// No description provided for @genMultidimTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa đa chiều'**
  String get genMultidimTea;

  /// No description provided for @genBlackholeTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa hố đen'**
  String get genBlackholeTea;

  /// No description provided for @genLightTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa ánh sáng'**
  String get genLightTea;

  /// No description provided for @genRobotTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa robot'**
  String get genRobotTea;

  /// No description provided for @genHologramTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa hologram'**
  String get genHologramTea;

  /// No description provided for @genLegendTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa huyền thoại'**
  String get genLegendTea;

  /// No description provided for @genEternalTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa vĩnh cửu'**
  String get genEternalTea;

  /// No description provided for @stage4.
  ///
  /// In vi, this message translates to:
  /// **'Xưởng trà sữa nướng'**
  String get stage4;

  /// No description provided for @stage5.
  ///
  /// In vi, this message translates to:
  /// **'Nhà máy phô mai tươi'**
  String get stage5;

  /// No description provided for @stage6.
  ///
  /// In vi, this message translates to:
  /// **'Đế chế toàn cầu'**
  String get stage6;

  /// No description provided for @stage7.
  ///
  /// In vi, this message translates to:
  /// **'Niêm yết sàn chứng khoán'**
  String get stage7;

  /// No description provided for @stage8.
  ///
  /// In vi, this message translates to:
  /// **'Tập đoàn đa ngành'**
  String get stage8;

  /// No description provided for @stage9.
  ///
  /// In vi, this message translates to:
  /// **'Quỹ đầu tư toàn cầu'**
  String get stage9;

  /// No description provided for @stage10.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi cung ứng nông trại'**
  String get stage10;

  /// No description provided for @stage11.
  ///
  /// In vi, this message translates to:
  /// **'Đế chế công nghệ AI'**
  String get stage11;

  /// No description provided for @stage12.
  ///
  /// In vi, this message translates to:
  /// **'Huyền thoại trà sữa'**
  String get stage12;

  /// No description provided for @stage13.
  ///
  /// In vi, this message translates to:
  /// **'Học viện Trà Sữa'**
  String get stage13;

  /// No description provided for @stage14.
  ///
  /// In vi, this message translates to:
  /// **'Thành phố Trà Sữa'**
  String get stage14;

  /// No description provided for @stage15.
  ///
  /// In vi, this message translates to:
  /// **'Quốc gia Trà Sữa'**
  String get stage15;

  /// No description provided for @stage16.
  ///
  /// In vi, this message translates to:
  /// **'Liên minh thế giới'**
  String get stage16;

  /// No description provided for @stage17.
  ///
  /// In vi, this message translates to:
  /// **'Hành tinh Trà Sữa'**
  String get stage17;

  /// No description provided for @stage18.
  ///
  /// In vi, this message translates to:
  /// **'Chân lý Trà Sữa'**
  String get stage18;

  /// No description provided for @genAcademyTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa học viện'**
  String get genAcademyTea;

  /// No description provided for @genScholarTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa học giả'**
  String get genScholarTea;

  /// No description provided for @genCityTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa đô thị'**
  String get genCityTea;

  /// No description provided for @genMetroTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa siêu đô thị'**
  String get genMetroTea;

  /// No description provided for @genNationTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa quốc gia'**
  String get genNationTea;

  /// No description provided for @genTreatyTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa hiệp ước'**
  String get genTreatyTea;

  /// No description provided for @genUnionTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa liên minh'**
  String get genUnionTea;

  /// No description provided for @genWorldTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa hoà bình thế giới'**
  String get genWorldTea;

  /// No description provided for @genPlanetTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa hành tinh'**
  String get genPlanetTea;

  /// No description provided for @genTerraformTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa cải tạo hành tinh'**
  String get genTerraformTea;

  /// No description provided for @genTruthTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa chân lý'**
  String get genTruthTea;

  /// No description provided for @genUltimateTea.
  ///
  /// In vi, this message translates to:
  /// **'Trà sữa tối thượng'**
  String get genUltimateTea;

  /// No description provided for @settingsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt'**
  String get settingsTitle;

  /// No description provided for @settingsSound.
  ///
  /// In vi, this message translates to:
  /// **'Âm thanh'**
  String get settingsSound;

  /// No description provided for @recipeGroupLocked.
  ///
  /// In vi, this message translates to:
  /// **'🔒 {name} — mở khi Thuộc {need} món của nhóm trước ({learned}/{need})'**
  String recipeGroupLocked(String name, int need, int learned);

  /// No description provided for @recipeGroupLockedFar.
  ///
  /// In vi, this message translates to:
  /// **'🔒 {name}'**
  String recipeGroupLockedFar(String name);

  /// No description provided for @recipeGroupOpened.
  ///
  /// In vi, this message translates to:
  /// **'🔓 Đã mở nhóm mới: {name}!'**
  String recipeGroupOpened(String name);

  /// No description provided for @recipeStreak.
  ///
  /// In vi, this message translates to:
  /// **'🔥 Chuỗi ôn: {n} ngày'**
  String recipeStreak(int n);

  /// No description provided for @recipeStreakToday.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay đã ôn ✓'**
  String get recipeStreakToday;

  /// No description provided for @recipeStreakPending.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay chưa ôn — ôn một buổi để giữ chuỗi'**
  String get recipeStreakPending;

  /// No description provided for @recipeRescueTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bạn lỡ một ngày — chuỗi {n} ngày sắp mất!'**
  String recipeRescueTitle(int n);

  /// No description provided for @recipeRescueGems.
  ///
  /// In vi, this message translates to:
  /// **'Cứu bằng {n} 💎'**
  String recipeRescueGems(int n);

  /// No description provided for @recipeRescueAd.
  ///
  /// In vi, this message translates to:
  /// **'Xem quảng cáo để cứu'**
  String get recipeRescueAd;

  /// No description provided for @recipeRescued.
  ///
  /// In vi, this message translates to:
  /// **'Đã cứu chuỗi!'**
  String get recipeRescued;

  /// No description provided for @recipeRescueNoGems.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ 💎 để cứu chuỗi.'**
  String get recipeRescueNoGems;

  /// No description provided for @recipeStreakGems.
  ///
  /// In vi, this message translates to:
  /// **'🔥 Chuỗi {n} ngày! +{gems} 💎'**
  String recipeStreakGems(int n, int gems);

  /// No description provided for @recipeStreakFeedback.
  ///
  /// In vi, this message translates to:
  /// **'🔥 Chuỗi ôn: {n} ngày'**
  String recipeStreakFeedback(int n);

  /// No description provided for @recipeNotifyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Công thức pha chế'**
  String get recipeNotifyTitle;

  /// No description provided for @recipeNotifyStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi ôn {n} ngày sắp mất! Ôn một buổi để giữ lại nhé'**
  String recipeNotifyStreak(int n);

  /// No description provided for @recipeNotifyDue.
  ///
  /// In vi, this message translates to:
  /// **'{n} món công thức đến hạn ôn hôm nay'**
  String recipeNotifyDue(int n);

  /// No description provided for @rlbTitle.
  ///
  /// In vi, this message translates to:
  /// **'BXH Thợ pha chế'**
  String get rlbTitle;

  /// No description provided for @lbrBoardRecipes.
  ///
  /// In vi, this message translates to:
  /// **'Thợ pha chế'**
  String get lbrBoardRecipes;

  /// No description provided for @rlbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai trên bảng. Hãy là người đầu tiên đạt Thạo một công thức!'**
  String get rlbEmpty;

  /// No description provided for @rlbNoMastered.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có món nào đạt Thạo nên chưa có tên trên bảng.'**
  String get rlbNoMastered;

  /// No description provided for @rlbMastered.
  ///
  /// In vi, this message translates to:
  /// **'Thạo {n} món'**
  String rlbMastered(int n);

  /// No description provided for @rlbError.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được bảng xếp hạng, thử lại sau nhé.'**
  String get rlbError;

  /// No description provided for @recipeMilestone.
  ///
  /// In vi, this message translates to:
  /// **'Thạo {n} món — bạn nhận được một phụ kiện!'**
  String recipeMilestone(int n);

  /// No description provided for @dqRecipe.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành 1 buổi luyện công thức'**
  String get dqRecipe;

  /// No description provided for @wqRecipeSessions.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn thành {n} buổi luyện công thức'**
  String wqRecipeSessions(int n);

  /// No description provided for @wqRecipeLevels.
  ///
  /// In vi, this message translates to:
  /// **'Lên bậc {n} công thức'**
  String wqRecipeLevels(int n);

  /// No description provided for @recipeHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý (xem quảng cáo)'**
  String get recipeHint;

  /// No description provided for @recipeHintNoCount.
  ///
  /// In vi, this message translates to:
  /// **'Đã dùng gợi ý nên câu này không tính bậc.'**
  String get recipeHintNoCount;

  /// No description provided for @recipeDouble.
  ///
  /// In vi, this message translates to:
  /// **'Xem quảng cáo, nhân đôi Xu'**
  String get recipeDouble;

  /// No description provided for @recipeDoubled.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhân đôi Xu thưởng!'**
  String get recipeDoubled;

  /// No description provided for @recipeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Công thức pha chế'**
  String get recipeTitle;

  /// No description provided for @recipeEntryNote.
  ///
  /// In vi, this message translates to:
  /// **'Học thuộc công thức, nhận thưởng'**
  String get recipeEntryNote;

  /// No description provided for @recipeEntryButton.
  ///
  /// In vi, this message translates to:
  /// **'Chơi'**
  String get recipeEntryButton;

  /// No description provided for @recipeMastered.
  ///
  /// In vi, this message translates to:
  /// **'Thạo {n}/{total} món'**
  String recipeMastered(int n, int total);

  /// No description provided for @recipeDueToday.
  ///
  /// In vi, this message translates to:
  /// **'{n} món cần ôn hôm nay'**
  String recipeDueToday(int n);

  /// No description provided for @recipeAllDone.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã ôn xong! Vẫn có thể luyện thêm (không tính bậc).'**
  String get recipeAllDone;

  /// No description provided for @recipePractice.
  ///
  /// In vi, this message translates to:
  /// **'Luyện tập'**
  String get recipePractice;

  /// No description provided for @recipeBox0.
  ///
  /// In vi, this message translates to:
  /// **'Mới'**
  String get recipeBox0;

  /// No description provided for @recipeBox1.
  ///
  /// In vi, this message translates to:
  /// **'Quen'**
  String get recipeBox1;

  /// No description provided for @recipeBox2.
  ///
  /// In vi, this message translates to:
  /// **'Thuộc'**
  String get recipeBox2;

  /// No description provided for @recipeBox3.
  ///
  /// In vi, this message translates to:
  /// **'Thạo'**
  String get recipeBox3;

  /// No description provided for @recipeReviewToday.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại: hôm nay'**
  String get recipeReviewToday;

  /// No description provided for @recipeReviewIn.
  ///
  /// In vi, this message translates to:
  /// **'Ôn lại sau {n} ngày'**
  String recipeReviewIn(int n);

  /// No description provided for @recipeQMissing.
  ///
  /// In vi, this message translates to:
  /// **'{name} còn thiếu nguyên liệu nào?'**
  String recipeQMissing(String name);

  /// No description provided for @recipeQQuantity.
  ///
  /// In vi, this message translates to:
  /// **'{drink}: cần bao nhiêu {ingredient}?'**
  String recipeQQuantity(String drink, String ingredient);

  /// No description provided for @recipeQFull.
  ///
  /// In vi, this message translates to:
  /// **'Công thức đúng của {name} là?'**
  String recipeQFull(String name);

  /// No description provided for @recipeCorrect.
  ///
  /// In vi, this message translates to:
  /// **'Chính xác!'**
  String get recipeCorrect;

  /// No description provided for @recipeWrongShort.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đúng — đáp án được tô xanh.'**
  String get recipeWrongShort;

  /// No description provided for @recipeLevelUp.
  ///
  /// In vi, this message translates to:
  /// **'{name} lên bậc {box}!'**
  String recipeLevelUp(String box, String name);

  /// No description provided for @recipePracticeOnly.
  ///
  /// In vi, this message translates to:
  /// **'Món này chưa tới hạn ôn nên chỉ để luyện, không tính bậc.'**
  String get recipePracticeOnly;

  /// No description provided for @recipeNext.
  ///
  /// In vi, this message translates to:
  /// **'Câu tiếp'**
  String get recipeNext;

  /// No description provided for @recipeSeeResult.
  ///
  /// In vi, this message translates to:
  /// **'Xem kết quả'**
  String get recipeSeeResult;

  /// No description provided for @recipeResultTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả'**
  String get recipeResultTitle;

  /// No description provided for @recipeScore.
  ///
  /// In vi, this message translates to:
  /// **'{correct}/{total} câu đúng'**
  String recipeScore(int correct, int total);

  /// No description provided for @recipeLevelUps.
  ///
  /// In vi, this message translates to:
  /// **'{n} món lên bậc'**
  String recipeLevelUps(int n);

  /// No description provided for @recipeRewardCash.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng: +{cash} Xu'**
  String recipeRewardCash(String cash);

  /// No description provided for @recipeRewardBoth.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng: +{cash} Xu, +{gems} 💎'**
  String recipeRewardBoth(String cash, int gems);

  /// No description provided for @recipeAgain.
  ///
  /// In vi, this message translates to:
  /// **'Luyện tiếp'**
  String get recipeAgain;

  /// No description provided for @recipeDone.
  ///
  /// In vi, this message translates to:
  /// **'Xong'**
  String get recipeDone;

  /// No description provided for @recipeDisclaimer.
  ///
  /// In vi, this message translates to:
  /// **'Công thức mang tính tham khảo cho trò chơi, không phải công thức chuẩn của thương hiệu nào.'**
  String get recipeDisclaimer;

  /// No description provided for @recipeIngredients.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu'**
  String get recipeIngredients;

  /// No description provided for @walkerTipSnack.
  ///
  /// In vi, this message translates to:
  /// **'Khách boa +{amount} Xu 🧋'**
  String walkerTipSnack(String amount);

  /// No description provided for @settingsEffects.
  ///
  /// In vi, this message translates to:
  /// **'Hiệu ứng động'**
  String get settingsEffects;

  /// No description provided for @settingsEffectsAuto.
  ///
  /// In vi, this message translates to:
  /// **'Tự động (theo máy)'**
  String get settingsEffectsAuto;

  /// No description provided for @settingsEffectsHigh.
  ///
  /// In vi, this message translates to:
  /// **'Cao'**
  String get settingsEffectsHigh;

  /// No description provided for @settingsEffectsMedium.
  ///
  /// In vi, this message translates to:
  /// **'Vừa'**
  String get settingsEffectsMedium;

  /// No description provided for @settingsEffectsLow.
  ///
  /// In vi, this message translates to:
  /// **'Thấp (tiết kiệm pin)'**
  String get settingsEffectsLow;

  /// No description provided for @settingsEffectsOff.
  ///
  /// In vi, this message translates to:
  /// **'Tắt'**
  String get settingsEffectsOff;

  /// No description provided for @settingsReset.
  ///
  /// In vi, this message translates to:
  /// **'Chơi lại từ đầu'**
  String get settingsReset;

  /// No description provided for @settingsResetConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xoá toàn bộ tiến trình và bắt đầu lại?'**
  String get settingsResetConfirm;

  /// No description provided for @navHome.
  ///
  /// In vi, this message translates to:
  /// **'Nhà'**
  String get navHome;

  /// No description provided for @navShop.
  ///
  /// In vi, this message translates to:
  /// **'Cửa hàng'**
  String get navShop;

  /// No description provided for @navPrestige.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền'**
  String get navPrestige;

  /// No description provided for @navAchievements.
  ///
  /// In vi, this message translates to:
  /// **'Thành tựu'**
  String get navAchievements;

  /// No description provided for @wheelName.
  ///
  /// In vi, this message translates to:
  /// **'Vòng quay may mắn 🎡'**
  String get wheelName;

  /// No description provided for @spinFree.
  ///
  /// In vi, this message translates to:
  /// **'Quay miễn phí'**
  String get spinFree;

  /// No description provided for @spinAd.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC để quay'**
  String get spinAd;

  /// No description provided for @storyChapterLabel.
  ///
  /// In vi, this message translates to:
  /// **'Chương {n}'**
  String storyChapterLabel(int n);

  /// No description provided for @storyContinue.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục'**
  String get storyContinue;

  /// No description provided for @storyChoosePrompt.
  ///
  /// In vi, this message translates to:
  /// **'Chọn hướng đi — không đổi lại được:'**
  String get storyChoosePrompt;

  /// No description provided for @storyLogTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cốt truyện'**
  String get storyLogTitle;

  /// No description provided for @storyLogLocked.
  ///
  /// In vi, this message translates to:
  /// **'Chương chưa mở'**
  String get storyLogLocked;

  /// No description provided for @storyUnlockWhen.
  ///
  /// In vi, this message translates to:
  /// **'Mở khi: {cond}'**
  String storyUnlockWhen(String cond);

  /// No description provided for @storyUnlockAfter.
  ///
  /// In vi, this message translates to:
  /// **'Mở sau {chapter}'**
  String storyUnlockAfter(String chapter);

  /// No description provided for @storyCondFirst.
  ///
  /// In vi, this message translates to:
  /// **'{name} lần đầu'**
  String storyCondFirst(String name);

  /// No description provided for @storyCondRival.
  ///
  /// In vi, this message translates to:
  /// **'Đánh bại đối thủ'**
  String get storyCondRival;

  /// No description provided for @storyCondAscension.
  ///
  /// In vi, this message translates to:
  /// **'{name} lần {n}'**
  String storyCondAscension(int n, String name);

  /// No description provided for @storyCondM3.
  ///
  /// In vi, this message translates to:
  /// **'Qua màn {n} của {game}'**
  String storyCondM3(int n, String game);

  /// No description provided for @rivalEventTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đối thủ ra tay!'**
  String get rivalEventTitle;

  /// No description provided for @rivalEventIgnore.
  ///
  /// In vi, this message translates to:
  /// **'Phớt lờ'**
  String get rivalEventIgnore;

  /// No description provided for @rivalMeterAhead.
  ///
  /// In vi, this message translates to:
  /// **'Đang dẫn trước'**
  String get rivalMeterAhead;

  /// No description provided for @rivalMeterEven.
  ///
  /// In vi, this message translates to:
  /// **'Ngang sức'**
  String get rivalMeterEven;

  /// No description provided for @rivalMeterBehind.
  ///
  /// In vi, this message translates to:
  /// **'Đang bị lấn'**
  String get rivalMeterBehind;

  /// No description provided for @rivalResolvedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã đối phó. Đối thủ chùn lại.'**
  String get rivalResolvedSnack;

  /// No description provided for @rivalIgnoredSnack.
  ///
  /// In vi, this message translates to:
  /// **'Bạn làm ngơ — đối thủ được đà lấn tới.'**
  String get rivalIgnoredSnack;

  /// No description provided for @navArena.
  ///
  /// In vi, this message translates to:
  /// **'Đấu Trường'**
  String get navArena;

  /// No description provided for @navCompete.
  ///
  /// In vi, this message translates to:
  /// **'Thi đấu'**
  String get navCompete;

  /// No description provided for @arenaTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đấu Trường'**
  String get arenaTitle;

  /// No description provided for @arenaIntro.
  ///
  /// In vi, this message translates to:
  /// **'Đấu 1v1 trong 60 giây — ai kiếm nhiều Xu hơn thắng!'**
  String get arenaIntro;

  /// No description provided for @arenaStartButton.
  ///
  /// In vi, this message translates to:
  /// **'Tìm đối thủ'**
  String get arenaStartButton;

  /// No description provided for @arenaModeTap.
  ///
  /// In vi, this message translates to:
  /// **'Đua chạm'**
  String get arenaModeTap;

  /// No description provided for @arenaModeMatch3.
  ///
  /// In vi, this message translates to:
  /// **'Trân Châu Rơi'**
  String get arenaModeMatch3;

  /// No description provided for @arenaMatch3Intro.
  ///
  /// In vi, this message translates to:
  /// **'Ghép 3 hình giống nhau trong 60 giây — ăn nhiều điểm hơn đối thủ thì thắng!'**
  String get arenaMatch3Intro;

  /// No description provided for @arenaMatch3Stuck.
  ///
  /// In vi, this message translates to:
  /// **'Hết nước đi!'**
  String get arenaMatch3Stuck;

  /// No description provided for @arenaQueueWaiting.
  ///
  /// In vi, this message translates to:
  /// **'Đang tìm đối thủ…'**
  String get arenaQueueWaiting;

  /// No description provided for @arenaCancelButton.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ'**
  String get arenaCancelButton;

  /// No description provided for @arenaTapButton.
  ///
  /// In vi, this message translates to:
  /// **'Chạm ly'**
  String get arenaTapButton;

  /// No description provided for @arenaResolving.
  ///
  /// In vi, this message translates to:
  /// **'Đang chốt trận…'**
  String get arenaResolving;

  /// No description provided for @arenaTierButton.
  ///
  /// In vi, this message translates to:
  /// **'Nâng ×2 ({cost} Xu)'**
  String arenaTierButton(String cost);

  /// No description provided for @arenaModeRecipe.
  ///
  /// In vi, this message translates to:
  /// **'PK Công thức'**
  String get arenaModeRecipe;

  /// No description provided for @arenaRecipeIntro.
  ///
  /// In vi, this message translates to:
  /// **'Cùng pha 5 đơn giống nhau — tổng điểm cao hơn đối thủ thì thắng. Xong sớm cả hai sẽ chốt luôn!'**
  String get arenaRecipeIntro;

  /// No description provided for @arenaRecipeStart.
  ///
  /// In vi, this message translates to:
  /// **'Vào pha'**
  String get arenaRecipeStart;

  /// No description provided for @arenaRecipeProgress.
  ///
  /// In vi, this message translates to:
  /// **'Bạn xong {done}/5 đơn · Đối thủ {theirs}/5'**
  String arenaRecipeProgress(int done, int theirs);

  /// No description provided for @arenaRecipeWaiting.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã pha xong! Đang chờ đối thủ…'**
  String get arenaRecipeWaiting;

  /// No description provided for @arenaTimeLeft.
  ///
  /// In vi, this message translates to:
  /// **'Còn {seconds}s'**
  String arenaTimeLeft(int seconds);

  /// No description provided for @arenaOnlineCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} người đang online'**
  String arenaOnlineCount(int count);

  /// No description provided for @arenaYourScore.
  ///
  /// In vi, this message translates to:
  /// **'Điểm của bạn'**
  String get arenaYourScore;

  /// No description provided for @arenaOpponentScore.
  ///
  /// In vi, this message translates to:
  /// **'Đối thủ'**
  String get arenaOpponentScore;

  /// No description provided for @arenaGhostBadge.
  ///
  /// In vi, this message translates to:
  /// **'👻 Bóng ma: bạn đang đấu lại bản ghi của một người chơi. Thưởng giảm, không tính vào BXH.'**
  String get arenaGhostBadge;

  /// No description provided for @arenaResultWin.
  ///
  /// In vi, this message translates to:
  /// **'Bạn thắng! 🎉'**
  String get arenaResultWin;

  /// No description provided for @arenaResultLose.
  ///
  /// In vi, this message translates to:
  /// **'Bạn thua rồi'**
  String get arenaResultLose;

  /// No description provided for @arenaResultDraw.
  ///
  /// In vi, this message translates to:
  /// **'Hoà'**
  String get arenaResultDraw;

  /// No description provided for @arenaResultReward.
  ///
  /// In vi, this message translates to:
  /// **'+{gems} 💎'**
  String arenaResultReward(int gems);

  /// No description provided for @arenaCloseButton.
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get arenaCloseButton;

  /// No description provided for @redeemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã quà tặng'**
  String get redeemTitle;

  /// No description provided for @redeemHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập mã'**
  String get redeemHint;

  /// No description provided for @redeemButton.
  ///
  /// In vi, this message translates to:
  /// **'Nhận quà'**
  String get redeemButton;

  /// No description provided for @redeemSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Nhận thành công +{gems} 💎!'**
  String redeemSuccess(int gems);

  /// No description provided for @redeemAlreadyClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Mã này bạn đã nhận rồi'**
  String get redeemAlreadyClaimed;

  /// No description provided for @redeemInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Mã không hợp lệ'**
  String get redeemInvalid;

  /// No description provided for @cloudSaveMenuTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sao lưu tiến trình'**
  String get cloudSaveMenuTitle;

  /// No description provided for @cloudSaveMenuLinked.
  ///
  /// In vi, this message translates to:
  /// **'Đã liên kết: {email}'**
  String cloudSaveMenuLinked(String email);

  /// No description provided for @cloudSaveMenuUnlinked.
  ///
  /// In vi, this message translates to:
  /// **'Chưa liên kết — có thể mất tiến trình nếu gỡ app'**
  String get cloudSaveMenuUnlinked;

  /// No description provided for @cloudSaveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sao lưu tiến trình'**
  String get cloudSaveTitle;

  /// No description provided for @cloudSaveIntro.
  ///
  /// In vi, this message translates to:
  /// **'Liên kết email để khôi phục được tiến trình nếu gỡ app hoặc đổi máy.'**
  String get cloudSaveIntro;

  /// No description provided for @cloudSaveEmailHint.
  ///
  /// In vi, this message translates to:
  /// **'Email của bạn'**
  String get cloudSaveEmailHint;

  /// No description provided for @cloudSaveSendCode.
  ///
  /// In vi, this message translates to:
  /// **'Gửi mã'**
  String get cloudSaveSendCode;

  /// No description provided for @cloudSaveCodeSentTo.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi mã xác nhận tới {email}'**
  String cloudSaveCodeSentTo(String email);

  /// No description provided for @cloudSaveCheckSpam.
  ///
  /// In vi, this message translates to:
  /// **'Không thấy email? Hãy kiểm tra cả thư mục Spam / Thư rác.'**
  String get cloudSaveCheckSpam;

  /// No description provided for @cloudSaveCodeHint.
  ///
  /// In vi, this message translates to:
  /// **'Mã xác nhận'**
  String get cloudSaveCodeHint;

  /// No description provided for @cloudSaveVerify.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get cloudSaveVerify;

  /// No description provided for @cloudSaveChangeEmail.
  ///
  /// In vi, this message translates to:
  /// **'Đổi email khác'**
  String get cloudSaveChangeEmail;

  /// No description provided for @cloudSaveResend.
  ///
  /// In vi, this message translates to:
  /// **'Gửi lại mã'**
  String get cloudSaveResend;

  /// No description provided for @cloudSaveResendIn.
  ///
  /// In vi, this message translates to:
  /// **'Gửi lại mã ({seconds}s)'**
  String cloudSaveResendIn(int seconds);

  /// No description provided for @cloudSaveConflictTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tìm thấy save khác trên cloud'**
  String get cloudSaveConflictTitle;

  /// No description provided for @cloudSaveConflictLocal.
  ///
  /// In vi, this message translates to:
  /// **'Máy này: {amount} Xu cả đời'**
  String cloudSaveConflictLocal(String amount);

  /// No description provided for @cloudSaveConflictCloud.
  ///
  /// In vi, this message translates to:
  /// **'Trên cloud: {amount} Xu cả đời'**
  String cloudSaveConflictCloud(String amount);

  /// No description provided for @cloudSaveRestoreButton.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục từ cloud'**
  String get cloudSaveRestoreButton;

  /// No description provided for @cloudSaveKeepLocalButton.
  ///
  /// In vi, this message translates to:
  /// **'Giữ máy này'**
  String get cloudSaveKeepLocalButton;

  /// No description provided for @cloudSaveLinkedStatus.
  ///
  /// In vi, this message translates to:
  /// **'Đã liên kết: {email}'**
  String cloudSaveLinkedStatus(String email);

  /// No description provided for @cloudSaveDisconnect.
  ///
  /// In vi, this message translates to:
  /// **'Ngắt kết nối'**
  String get cloudSaveDisconnect;

  /// No description provided for @cloudSaveRetry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get cloudSaveRetry;

  /// No description provided for @leaderboardMenuTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng'**
  String get leaderboardMenuTitle;

  /// No description provided for @leaderboardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng'**
  String get leaderboardTitle;

  /// No description provided for @leaderboardNicknameIntro.
  ///
  /// In vi, this message translates to:
  /// **'Đặt tên hiển thị trên bảng xếp hạng (đổi được sau):'**
  String get leaderboardNicknameIntro;

  /// No description provided for @leaderboardNicknameHint.
  ///
  /// In vi, this message translates to:
  /// **'Tên của bạn'**
  String get leaderboardNicknameHint;

  /// No description provided for @leaderboardSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get leaderboardSubmit;

  /// No description provided for @leaderboardYourRank.
  ///
  /// In vi, this message translates to:
  /// **'Hạng của bạn: #{rank}'**
  String leaderboardYourRank(int rank);

  /// No description provided for @leaderboardStars.
  ///
  /// In vi, this message translates to:
  /// **'{stars} ⭐'**
  String leaderboardStars(String stars);

  /// No description provided for @leaderboardEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai trên bảng xếp hạng — là bạn đây!'**
  String get leaderboardEmpty;

  /// No description provided for @leaderboardRewardSnack.
  ///
  /// In vi, this message translates to:
  /// **'🎉 Bạn đang giữ hạng cao! +{gems} 💎'**
  String leaderboardRewardSnack(int gems);

  /// No description provided for @leaderboardRewardInfo.
  ///
  /// In vi, this message translates to:
  /// **'Top 1: {top1}💎 · Top 2-3: {top23}💎 · Top 4-10: {top410}💎 — mỗi 24 giờ nếu còn giữ hạng'**
  String leaderboardRewardInfo(int top1, int top23, int top410);

  /// No description provided for @leaderboardChangeName.
  ///
  /// In vi, this message translates to:
  /// **'Đổi tên'**
  String get leaderboardChangeName;

  /// No description provided for @leaderboardRetry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get leaderboardRetry;

  /// No description provided for @storySpeedrunMenuTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tốc độ hoàn thành'**
  String get storySpeedrunMenuTitle;

  /// No description provided for @storySpeedrunTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng tốc độ'**
  String get storySpeedrunTitle;

  /// No description provided for @storySpeedrunNotCompletedYet.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa hoàn thành cốt truyện — hoàn thành Chương 18 để được xếp hạng.'**
  String get storySpeedrunNotCompletedYet;

  /// No description provided for @storySpeedrunTabMain.
  ///
  /// In vi, this message translates to:
  /// **'Hồi 1'**
  String get storySpeedrunTabMain;

  /// No description provided for @storySpeedrunTabExt.
  ///
  /// In vi, this message translates to:
  /// **'Hồi 2'**
  String get storySpeedrunTabExt;

  /// No description provided for @storySpeedrunExtNotCompletedYet.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa hoàn thành Hồi 2 — hoàn thành Chương 28 để được xếp hạng.'**
  String get storySpeedrunExtNotCompletedYet;

  /// No description provided for @storySpeedrunTabExt2.
  ///
  /// In vi, this message translates to:
  /// **'Hồi 3'**
  String get storySpeedrunTabExt2;

  /// No description provided for @storySpeedrunExt2NotCompletedYet.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa hoàn thành Hồi 3 — hoàn thành Chương 36 để được xếp hạng.'**
  String get storySpeedrunExt2NotCompletedYet;

  /// No description provided for @accessoryMenuTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sưu tập'**
  String get accessoryMenuTitle;

  /// No description provided for @collectionChip.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập'**
  String get collectionChip;

  /// No description provided for @accessoryInventoryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kho phụ kiện'**
  String get accessoryInventoryTitle;

  /// No description provided for @accessoryInventoryOwned.
  ///
  /// In vi, this message translates to:
  /// **'Đã có {owned}/{total}'**
  String accessoryInventoryOwned(int owned, int total);

  /// No description provided for @accessoryRarityCommon.
  ///
  /// In vi, this message translates to:
  /// **'Thường'**
  String get accessoryRarityCommon;

  /// No description provided for @accessoryRarityRare.
  ///
  /// In vi, this message translates to:
  /// **'Hiếm'**
  String get accessoryRarityRare;

  /// No description provided for @accessoryRarityEpic.
  ///
  /// In vi, this message translates to:
  /// **'Sử thi'**
  String get accessoryRarityEpic;

  /// No description provided for @accessoryRarityLegendary.
  ///
  /// In vi, this message translates to:
  /// **'Huyền thoại'**
  String get accessoryRarityLegendary;

  /// No description provided for @accessoryLbTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng Sưu tập'**
  String get accessoryLbTitle;

  /// No description provided for @accessoryLbCount.
  ///
  /// In vi, this message translates to:
  /// **'{n} phụ kiện'**
  String accessoryLbCount(int n);

  /// No description provided for @accessoryLbTopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhà Sưu Tầm'**
  String get accessoryLbTopTitle;

  /// No description provided for @accessoryLbTitleKing.
  ///
  /// In vi, this message translates to:
  /// **'Vua Phụ Kiện'**
  String get accessoryLbTitleKing;

  /// No description provided for @accessoryLbTitleMaster.
  ///
  /// In vi, this message translates to:
  /// **'Cao Thủ Sưu Tầm'**
  String get accessoryLbTitleMaster;

  /// No description provided for @accessoryLbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ai lên bảng. Sưu tập 1 món là có tên ngay!'**
  String get accessoryLbEmpty;

  /// No description provided for @accessoryLbNoOwned.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có phụ kiện nào — hoàn thành đủ 3 nhiệm vụ ngày để có cơ hội nhận.'**
  String get accessoryLbNoOwned;

  /// No description provided for @accessoryLbError.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được bảng xếp hạng, thử lại sau nhé.'**
  String get accessoryLbError;

  /// No description provided for @accessoryMintLeaf.
  ///
  /// In vi, this message translates to:
  /// **'Lá bạc hà'**
  String get accessoryMintLeaf;

  /// No description provided for @accessoryCupcake.
  ///
  /// In vi, this message translates to:
  /// **'Bánh cupcake'**
  String get accessoryCupcake;

  /// No description provided for @accessoryCookie.
  ///
  /// In vi, this message translates to:
  /// **'Bánh quy'**
  String get accessoryCookie;

  /// No description provided for @accessoryPottedPlant.
  ///
  /// In vi, this message translates to:
  /// **'Chậu cây nhỏ'**
  String get accessoryPottedPlant;

  /// No description provided for @accessoryCandle.
  ///
  /// In vi, this message translates to:
  /// **'Nến thơm'**
  String get accessoryCandle;

  /// No description provided for @accessoryScarf.
  ///
  /// In vi, this message translates to:
  /// **'Khăn quàng'**
  String get accessoryScarf;

  /// No description provided for @accessoryKite.
  ///
  /// In vi, this message translates to:
  /// **'Diều giấy'**
  String get accessoryKite;

  /// No description provided for @accessoryCap.
  ///
  /// In vi, this message translates to:
  /// **'Mũ lưỡi trai'**
  String get accessoryCap;

  /// No description provided for @accessorySeashell.
  ///
  /// In vi, this message translates to:
  /// **'Vỏ sò'**
  String get accessorySeashell;

  /// No description provided for @accessoryMask.
  ///
  /// In vi, this message translates to:
  /// **'Mặt nạ'**
  String get accessoryMask;

  /// No description provided for @accessoryDrum.
  ///
  /// In vi, this message translates to:
  /// **'Trống nhỏ'**
  String get accessoryDrum;

  /// No description provided for @accessoryPalette.
  ///
  /// In vi, this message translates to:
  /// **'Bảng màu'**
  String get accessoryPalette;

  /// No description provided for @accessoryCrystalBall.
  ///
  /// In vi, this message translates to:
  /// **'Quả cầu pha lê'**
  String get accessoryCrystalBall;

  /// No description provided for @accessoryLantern.
  ///
  /// In vi, this message translates to:
  /// **'Đèn lồng cổ'**
  String get accessoryLantern;

  /// No description provided for @accessoryUnicorn.
  ///
  /// In vi, this message translates to:
  /// **'Kỳ lân nhỏ'**
  String get accessoryUnicorn;

  /// No description provided for @accessoryDragon.
  ///
  /// In vi, this message translates to:
  /// **'Rồng nhỏ'**
  String get accessoryDragon;

  /// No description provided for @accessoryBalloon.
  ///
  /// In vi, this message translates to:
  /// **'Bong bóng'**
  String get accessoryBalloon;

  /// No description provided for @accessoryBowtie.
  ///
  /// In vi, this message translates to:
  /// **'Nơ bướm'**
  String get accessoryBowtie;

  /// No description provided for @accessorySunglasses.
  ///
  /// In vi, this message translates to:
  /// **'Kính râm'**
  String get accessorySunglasses;

  /// No description provided for @accessoryUmbrella.
  ///
  /// In vi, this message translates to:
  /// **'Dù nhỏ'**
  String get accessoryUmbrella;

  /// No description provided for @accessoryTeapot.
  ///
  /// In vi, this message translates to:
  /// **'Ấm trà nhỏ'**
  String get accessoryTeapot;

  /// No description provided for @accessoryBell.
  ///
  /// In vi, this message translates to:
  /// **'Chuông nhỏ'**
  String get accessoryBell;

  /// No description provided for @accessoryRibbon.
  ///
  /// In vi, this message translates to:
  /// **'Ruy băng'**
  String get accessoryRibbon;

  /// No description provided for @accessoryBookmark.
  ///
  /// In vi, this message translates to:
  /// **'Bookmark xinh'**
  String get accessoryBookmark;

  /// No description provided for @accessoryWindChime.
  ///
  /// In vi, this message translates to:
  /// **'Chuông gió'**
  String get accessoryWindChime;

  /// No description provided for @accessoryClover.
  ///
  /// In vi, this message translates to:
  /// **'Cỏ bốn lá'**
  String get accessoryClover;

  /// No description provided for @accessoryBubble.
  ///
  /// In vi, this message translates to:
  /// **'Bong bóng xà phòng'**
  String get accessoryBubble;

  /// No description provided for @accessorySticker.
  ///
  /// In vi, this message translates to:
  /// **'Nhãn dán'**
  String get accessorySticker;

  /// No description provided for @accessoryYarn.
  ///
  /// In vi, this message translates to:
  /// **'Cuộn len'**
  String get accessoryYarn;

  /// No description provided for @accessoryFan.
  ///
  /// In vi, this message translates to:
  /// **'Quạt giấy'**
  String get accessoryFan;

  /// No description provided for @accessoryBasket.
  ///
  /// In vi, this message translates to:
  /// **'Giỏ mây'**
  String get accessoryBasket;

  /// No description provided for @accessoryBead.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi hạt'**
  String get accessoryBead;

  /// No description provided for @accessoryLadybug.
  ///
  /// In vi, this message translates to:
  /// **'Bọ rùa nhỏ'**
  String get accessoryLadybug;

  /// No description provided for @accessoryKey.
  ///
  /// In vi, this message translates to:
  /// **'Chìa khoá cổ'**
  String get accessoryKey;

  /// No description provided for @accessoryDiamondStone.
  ///
  /// In vi, this message translates to:
  /// **'Viên đá kim cương'**
  String get accessoryDiamondStone;

  /// No description provided for @accessoryMusicNote.
  ///
  /// In vi, this message translates to:
  /// **'Nốt nhạc nhỏ'**
  String get accessoryMusicNote;

  /// No description provided for @accessoryTelescope.
  ///
  /// In vi, this message translates to:
  /// **'Kính viễn vọng'**
  String get accessoryTelescope;

  /// No description provided for @accessoryAnchor.
  ///
  /// In vi, this message translates to:
  /// **'Mỏ neo'**
  String get accessoryAnchor;

  /// No description provided for @accessoryFeather.
  ///
  /// In vi, this message translates to:
  /// **'Lông vũ'**
  String get accessoryFeather;

  /// No description provided for @accessoryHourglass.
  ///
  /// In vi, this message translates to:
  /// **'Đồng hồ cát'**
  String get accessoryHourglass;

  /// No description provided for @accessoryMap.
  ///
  /// In vi, this message translates to:
  /// **'Bản đồ cổ'**
  String get accessoryMap;

  /// No description provided for @accessoryRing.
  ///
  /// In vi, this message translates to:
  /// **'Nhẫn nhỏ'**
  String get accessoryRing;

  /// No description provided for @accessoryMagicWand.
  ///
  /// In vi, this message translates to:
  /// **'Đũa phép'**
  String get accessoryMagicWand;

  /// No description provided for @accessoryTrident.
  ///
  /// In vi, this message translates to:
  /// **'Đinh ba biển cả'**
  String get accessoryTrident;

  /// No description provided for @accessoryPeacock.
  ///
  /// In vi, this message translates to:
  /// **'Công nhỏ'**
  String get accessoryPeacock;

  /// No description provided for @accessoryComet.
  ///
  /// In vi, this message translates to:
  /// **'Sao chổi'**
  String get accessoryComet;

  /// No description provided for @accessoryButterfly.
  ///
  /// In vi, this message translates to:
  /// **'Bướm pha lê'**
  String get accessoryButterfly;

  /// No description provided for @accessoryAngelWing.
  ///
  /// In vi, this message translates to:
  /// **'Cánh thiên thần'**
  String get accessoryAngelWing;

  /// No description provided for @accessoryPhoenix.
  ///
  /// In vi, this message translates to:
  /// **'Phượng hoàng lửa'**
  String get accessoryPhoenix;

  /// No description provided for @accessoryGalaxy.
  ///
  /// In vi, this message translates to:
  /// **'Dải ngân hà'**
  String get accessoryGalaxy;

  /// No description provided for @accessoryDonut.
  ///
  /// In vi, this message translates to:
  /// **'Bánh donut'**
  String get accessoryDonut;

  /// No description provided for @accessoryLollipop.
  ///
  /// In vi, this message translates to:
  /// **'Kẹo mút'**
  String get accessoryLollipop;

  /// No description provided for @accessoryPretzel.
  ///
  /// In vi, this message translates to:
  /// **'Bánh quy xoắn'**
  String get accessoryPretzel;

  /// No description provided for @accessoryIceCream.
  ///
  /// In vi, this message translates to:
  /// **'Kem ốc quế'**
  String get accessoryIceCream;

  /// No description provided for @accessoryStrawberry.
  ///
  /// In vi, this message translates to:
  /// **'Dâu tây'**
  String get accessoryStrawberry;

  /// No description provided for @accessoryCherry.
  ///
  /// In vi, this message translates to:
  /// **'Anh đào'**
  String get accessoryCherry;

  /// No description provided for @accessoryLemon.
  ///
  /// In vi, this message translates to:
  /// **'Chanh vàng'**
  String get accessoryLemon;

  /// No description provided for @accessoryPeach.
  ///
  /// In vi, this message translates to:
  /// **'Đào'**
  String get accessoryPeach;

  /// No description provided for @accessoryPopcorn.
  ///
  /// In vi, this message translates to:
  /// **'Bắp rang'**
  String get accessoryPopcorn;

  /// No description provided for @accessoryHoneyPot.
  ///
  /// In vi, this message translates to:
  /// **'Hũ mật ong'**
  String get accessoryHoneyPot;

  /// No description provided for @accessoryMilkGlass.
  ///
  /// In vi, this message translates to:
  /// **'Ly sữa'**
  String get accessoryMilkGlass;

  /// No description provided for @accessoryTangerine.
  ///
  /// In vi, this message translates to:
  /// **'Quýt'**
  String get accessoryTangerine;

  /// No description provided for @accessoryChestnut.
  ///
  /// In vi, this message translates to:
  /// **'Hạt dẻ'**
  String get accessoryChestnut;

  /// No description provided for @accessoryMapleLeaf.
  ///
  /// In vi, this message translates to:
  /// **'Lá phong'**
  String get accessoryMapleLeaf;

  /// No description provided for @accessoryCompass.
  ///
  /// In vi, this message translates to:
  /// **'La bàn'**
  String get accessoryCompass;

  /// No description provided for @accessoryRocket.
  ///
  /// In vi, this message translates to:
  /// **'Tên lửa'**
  String get accessoryRocket;

  /// No description provided for @accessoryViolin.
  ///
  /// In vi, this message translates to:
  /// **'Đàn violin'**
  String get accessoryViolin;

  /// No description provided for @accessoryScroll.
  ///
  /// In vi, this message translates to:
  /// **'Cuộn giấy cổ'**
  String get accessoryScroll;

  /// No description provided for @accessoryMicrophone.
  ///
  /// In vi, this message translates to:
  /// **'Micro'**
  String get accessoryMicrophone;

  /// No description provided for @accessoryLotus.
  ///
  /// In vi, this message translates to:
  /// **'Hoa sen'**
  String get accessoryLotus;

  /// No description provided for @accessoryJellyfish.
  ///
  /// In vi, this message translates to:
  /// **'Sứa'**
  String get accessoryJellyfish;

  /// No description provided for @accessoryCamera.
  ///
  /// In vi, this message translates to:
  /// **'Máy ảnh'**
  String get accessoryCamera;

  /// No description provided for @accessoryShield.
  ///
  /// In vi, this message translates to:
  /// **'Khiên'**
  String get accessoryShield;

  /// No description provided for @accessoryAmphora.
  ///
  /// In vi, this message translates to:
  /// **'Bình cổ'**
  String get accessoryAmphora;

  /// No description provided for @accessoryRainbow.
  ///
  /// In vi, this message translates to:
  /// **'Cầu vồng'**
  String get accessoryRainbow;

  /// No description provided for @accessoryFairy.
  ///
  /// In vi, this message translates to:
  /// **'Tiên nữ'**
  String get accessoryFairy;

  /// No description provided for @accessoryDiscoBall.
  ///
  /// In vi, this message translates to:
  /// **'Quả cầu disco'**
  String get accessoryDiscoBall;

  /// No description provided for @accessoryShiningStar.
  ///
  /// In vi, this message translates to:
  /// **'Ngôi sao sáng'**
  String get accessoryShiningStar;

  /// No description provided for @accessoryKraken.
  ///
  /// In vi, this message translates to:
  /// **'Kraken'**
  String get accessoryKraken;

  /// No description provided for @accessoryThunderbolt.
  ///
  /// In vi, this message translates to:
  /// **'Tia chớp thần'**
  String get accessoryThunderbolt;

  /// No description provided for @accessoryIceCube.
  ///
  /// In vi, this message translates to:
  /// **'Đá viên'**
  String get accessoryIceCube;

  /// No description provided for @accessoryCroissant.
  ///
  /// In vi, this message translates to:
  /// **'Bánh sừng bò'**
  String get accessoryCroissant;

  /// No description provided for @accessoryPancakes.
  ///
  /// In vi, this message translates to:
  /// **'Bánh pancake'**
  String get accessoryPancakes;

  /// No description provided for @accessoryWaffle.
  ///
  /// In vi, this message translates to:
  /// **'Bánh waffle'**
  String get accessoryWaffle;

  /// No description provided for @accessoryBagel.
  ///
  /// In vi, this message translates to:
  /// **'Bánh bagel'**
  String get accessoryBagel;

  /// No description provided for @accessoryCakeSlice.
  ///
  /// In vi, this message translates to:
  /// **'Miếng bánh kem'**
  String get accessoryCakeSlice;

  /// No description provided for @accessoryPie.
  ///
  /// In vi, this message translates to:
  /// **'Bánh nướng'**
  String get accessoryPie;

  /// No description provided for @accessoryCandy.
  ///
  /// In vi, this message translates to:
  /// **'Viên kẹo'**
  String get accessoryCandy;

  /// No description provided for @accessoryGrapes.
  ///
  /// In vi, this message translates to:
  /// **'Chùm nho'**
  String get accessoryGrapes;

  /// No description provided for @accessoryWatermelon.
  ///
  /// In vi, this message translates to:
  /// **'Dưa hấu'**
  String get accessoryWatermelon;

  /// No description provided for @accessoryPineapple.
  ///
  /// In vi, this message translates to:
  /// **'Quả dứa'**
  String get accessoryPineapple;

  /// No description provided for @accessoryMango.
  ///
  /// In vi, this message translates to:
  /// **'Xoài'**
  String get accessoryMango;

  /// No description provided for @accessoryKiwi.
  ///
  /// In vi, this message translates to:
  /// **'Quả kiwi'**
  String get accessoryKiwi;

  /// No description provided for @accessoryBanana.
  ///
  /// In vi, this message translates to:
  /// **'Chuối'**
  String get accessoryBanana;

  /// No description provided for @accessoryApple.
  ///
  /// In vi, this message translates to:
  /// **'Quả táo'**
  String get accessoryApple;

  /// No description provided for @accessoryTeddy.
  ///
  /// In vi, this message translates to:
  /// **'Gấu bông'**
  String get accessoryTeddy;

  /// No description provided for @accessoryCrayon.
  ///
  /// In vi, this message translates to:
  /// **'Bút sáp màu'**
  String get accessoryCrayon;

  /// No description provided for @accessoryBucket.
  ///
  /// In vi, this message translates to:
  /// **'Cái xô'**
  String get accessoryBucket;

  /// No description provided for @accessoryGuitar.
  ///
  /// In vi, this message translates to:
  /// **'Đàn guitar'**
  String get accessoryGuitar;

  /// No description provided for @accessoryTrumpet.
  ///
  /// In vi, this message translates to:
  /// **'Kèn trumpet'**
  String get accessoryTrumpet;

  /// No description provided for @accessoryPiano.
  ///
  /// In vi, this message translates to:
  /// **'Đàn piano'**
  String get accessoryPiano;

  /// No description provided for @accessorySaxophone.
  ///
  /// In vi, this message translates to:
  /// **'Kèn saxophone'**
  String get accessorySaxophone;

  /// No description provided for @accessoryBanjo.
  ///
  /// In vi, this message translates to:
  /// **'Đàn banjo'**
  String get accessoryBanjo;

  /// No description provided for @accessoryMicroscope.
  ///
  /// In vi, this message translates to:
  /// **'Kính hiển vi'**
  String get accessoryMicroscope;

  /// No description provided for @accessoryRingedPlanet.
  ///
  /// In vi, this message translates to:
  /// **'Hành tinh có vành đai'**
  String get accessoryRingedPlanet;

  /// No description provided for @accessoryCrescentMoon.
  ///
  /// In vi, this message translates to:
  /// **'Trăng lưỡi liềm'**
  String get accessoryCrescentMoon;

  /// No description provided for @accessoryBowArrow.
  ///
  /// In vi, this message translates to:
  /// **'Cung tên'**
  String get accessoryBowArrow;

  /// No description provided for @accessoryMirror.
  ///
  /// In vi, this message translates to:
  /// **'Gương soi'**
  String get accessoryMirror;

  /// No description provided for @accessoryFerrisWheel.
  ///
  /// In vi, this message translates to:
  /// **'Vòng xoay khổng lồ'**
  String get accessoryFerrisWheel;

  /// No description provided for @accessoryCarousel.
  ///
  /// In vi, this message translates to:
  /// **'Ngựa quay'**
  String get accessoryCarousel;

  /// No description provided for @accessorySwan.
  ///
  /// In vi, this message translates to:
  /// **'Thiên nga'**
  String get accessorySwan;

  /// No description provided for @accessoryFlamingo.
  ///
  /// In vi, this message translates to:
  /// **'Hồng hạc'**
  String get accessoryFlamingo;

  /// No description provided for @accessoryOwl.
  ///
  /// In vi, this message translates to:
  /// **'Cú mèo'**
  String get accessoryOwl;

  /// No description provided for @accessoryWhale.
  ///
  /// In vi, this message translates to:
  /// **'Cá voi'**
  String get accessoryWhale;

  /// No description provided for @accessoryCrown.
  ///
  /// In vi, this message translates to:
  /// **'Vương miện'**
  String get accessoryCrown;

  /// No description provided for @accessoryCircusTent.
  ///
  /// In vi, this message translates to:
  /// **'Lều xiếc'**
  String get accessoryCircusTent;

  /// No description provided for @accessoryPinata.
  ///
  /// In vi, this message translates to:
  /// **'Piñata'**
  String get accessoryPinata;

  /// No description provided for @accessoryCastle.
  ///
  /// In vi, this message translates to:
  /// **'Lâu đài'**
  String get accessoryCastle;

  /// No description provided for @accessoryGenie.
  ///
  /// In vi, this message translates to:
  /// **'Thần đèn'**
  String get accessoryGenie;

  /// No description provided for @accessoryVolcano.
  ///
  /// In vi, this message translates to:
  /// **'Núi lửa'**
  String get accessoryVolcano;

  /// No description provided for @accessoryCarrot.
  ///
  /// In vi, this message translates to:
  /// **'Cà rốt'**
  String get accessoryCarrot;

  /// No description provided for @accessoryCorn.
  ///
  /// In vi, this message translates to:
  /// **'Bắp ngô'**
  String get accessoryCorn;

  /// No description provided for @accessoryTomato.
  ///
  /// In vi, this message translates to:
  /// **'Cà chua'**
  String get accessoryTomato;

  /// No description provided for @accessoryAvocado.
  ///
  /// In vi, this message translates to:
  /// **'Quả bơ'**
  String get accessoryAvocado;

  /// No description provided for @accessoryCoconut.
  ///
  /// In vi, this message translates to:
  /// **'Quả dừa'**
  String get accessoryCoconut;

  /// No description provided for @accessoryBlueberries.
  ///
  /// In vi, this message translates to:
  /// **'Việt quất'**
  String get accessoryBlueberries;

  /// No description provided for @accessoryPear.
  ///
  /// In vi, this message translates to:
  /// **'Quả lê'**
  String get accessoryPear;

  /// No description provided for @accessoryRiceBall.
  ///
  /// In vi, this message translates to:
  /// **'Cơm nắm'**
  String get accessoryRiceBall;

  /// No description provided for @accessoryDumpling.
  ///
  /// In vi, this message translates to:
  /// **'Bánh bao hấp'**
  String get accessoryDumpling;

  /// No description provided for @accessorySushi.
  ///
  /// In vi, this message translates to:
  /// **'Sushi'**
  String get accessorySushi;

  /// No description provided for @accessoryRamen.
  ///
  /// In vi, this message translates to:
  /// **'Tô mì'**
  String get accessoryRamen;

  /// No description provided for @accessoryTaco.
  ///
  /// In vi, this message translates to:
  /// **'Bánh taco'**
  String get accessoryTaco;

  /// No description provided for @accessoryPizza.
  ///
  /// In vi, this message translates to:
  /// **'Bánh pizza'**
  String get accessoryPizza;

  /// No description provided for @accessoryHotDog.
  ///
  /// In vi, this message translates to:
  /// **'Bánh mì xúc xích'**
  String get accessoryHotDog;

  /// No description provided for @accessoryFries.
  ///
  /// In vi, this message translates to:
  /// **'Khoai tây chiên'**
  String get accessoryFries;

  /// No description provided for @accessoryEgg.
  ///
  /// In vi, this message translates to:
  /// **'Quả trứng'**
  String get accessoryEgg;

  /// No description provided for @accessoryBread.
  ///
  /// In vi, this message translates to:
  /// **'Ổ bánh mì'**
  String get accessoryBread;

  /// No description provided for @accessoryButter.
  ///
  /// In vi, this message translates to:
  /// **'Miếng bơ'**
  String get accessoryButter;

  /// No description provided for @accessoryPuzzle.
  ///
  /// In vi, this message translates to:
  /// **'Mảnh ghép'**
  String get accessoryPuzzle;

  /// No description provided for @accessoryDice.
  ///
  /// In vi, this message translates to:
  /// **'Xúc xắc'**
  String get accessoryDice;

  /// No description provided for @accessoryChessPawn.
  ///
  /// In vi, this message translates to:
  /// **'Quân tốt'**
  String get accessoryChessPawn;

  /// No description provided for @accessoryDart.
  ///
  /// In vi, this message translates to:
  /// **'Bia phi tiêu'**
  String get accessoryDart;

  /// No description provided for @accessoryBowling.
  ///
  /// In vi, this message translates to:
  /// **'Bowling'**
  String get accessoryBowling;

  /// No description provided for @accessoryYoYo.
  ///
  /// In vi, this message translates to:
  /// **'Yo-yo'**
  String get accessoryYoYo;

  /// No description provided for @accessoryRollerSkate.
  ///
  /// In vi, this message translates to:
  /// **'Giày trượt patin'**
  String get accessoryRollerSkate;

  /// No description provided for @accessorySkateboard.
  ///
  /// In vi, this message translates to:
  /// **'Ván trượt'**
  String get accessorySkateboard;

  /// No description provided for @accessorySatellite.
  ///
  /// In vi, this message translates to:
  /// **'Vệ tinh'**
  String get accessorySatellite;

  /// No description provided for @accessoryAlembic.
  ///
  /// In vi, this message translates to:
  /// **'Bình chưng cất'**
  String get accessoryAlembic;

  /// No description provided for @accessoryDna.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi DNA'**
  String get accessoryDna;

  /// No description provided for @accessoryTrophy.
  ///
  /// In vi, this message translates to:
  /// **'Cúp vô địch'**
  String get accessoryTrophy;

  /// No description provided for @accessoryLeopard.
  ///
  /// In vi, this message translates to:
  /// **'Báo hoa mai'**
  String get accessoryLeopard;

  /// No description provided for @accessoryElephant.
  ///
  /// In vi, this message translates to:
  /// **'Voi'**
  String get accessoryElephant;

  /// No description provided for @accessoryPanda.
  ///
  /// In vi, this message translates to:
  /// **'Gấu trúc'**
  String get accessoryPanda;

  /// No description provided for @accessoryGiraffe.
  ///
  /// In vi, this message translates to:
  /// **'Hươu cao cổ'**
  String get accessoryGiraffe;

  /// No description provided for @accessoryTurtle.
  ///
  /// In vi, this message translates to:
  /// **'Rùa'**
  String get accessoryTurtle;

  /// No description provided for @accessoryKoala.
  ///
  /// In vi, this message translates to:
  /// **'Gấu koala'**
  String get accessoryKoala;

  /// No description provided for @accessoryPenguin.
  ///
  /// In vi, this message translates to:
  /// **'Chim cánh cụt'**
  String get accessoryPenguin;

  /// No description provided for @accessorySauropod.
  ///
  /// In vi, this message translates to:
  /// **'Khủng long cổ dài'**
  String get accessorySauropod;

  /// No description provided for @accessoryMermaid.
  ///
  /// In vi, this message translates to:
  /// **'Nàng tiên cá'**
  String get accessoryMermaid;

  /// No description provided for @accessoryEagle.
  ///
  /// In vi, this message translates to:
  /// **'Đại bàng'**
  String get accessoryEagle;

  /// No description provided for @marketTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chợ Phụ kiện'**
  String get marketTitle;

  /// No description provided for @marketTabBrowse.
  ///
  /// In vi, this message translates to:
  /// **'Chợ'**
  String get marketTabBrowse;

  /// No description provided for @marketTabMine.
  ///
  /// In vi, this message translates to:
  /// **'Của tôi'**
  String get marketTabMine;

  /// No description provided for @marketRecentSalesHeader.
  ///
  /// In vi, this message translates to:
  /// **'Vừa bán'**
  String get marketRecentSalesHeader;

  /// No description provided for @marketMerchantTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thương gia tuần'**
  String get marketMerchantTitle;

  /// No description provided for @marketFilterAll.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get marketFilterAll;

  /// No description provided for @marketFilterMissing.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có'**
  String get marketFilterMissing;

  /// No description provided for @marketSortPriceAsc.
  ///
  /// In vi, this message translates to:
  /// **'Giá thấp'**
  String get marketSortPriceAsc;

  /// No description provided for @marketBadgeNew.
  ///
  /// In vi, this message translates to:
  /// **'MỚI'**
  String get marketBadgeNew;

  /// No description provided for @marketNeedMore.
  ///
  /// In vi, this message translates to:
  /// **'Thiếu {n} Xu Chợ'**
  String marketNeedMore(int n);

  /// No description provided for @marketNoFilterResults.
  ///
  /// In vi, this message translates to:
  /// **'Không có món nào khớp bộ lọc.'**
  String get marketNoFilterResults;

  /// No description provided for @accessoryRevealNew.
  ///
  /// In vi, this message translates to:
  /// **'Nhận được phụ kiện mới: {name}!'**
  String accessoryRevealNew(String name);

  /// No description provided for @accessoryRevealDuplicate.
  ///
  /// In vi, this message translates to:
  /// **'Trùng {name}: +{gems} 💎 và 1 bản dư bán được ở Chợ'**
  String accessoryRevealDuplicate(String name, int gems);

  /// No description provided for @accessoryEquipHint.
  ///
  /// In vi, this message translates to:
  /// **'Trưng bày {n}/{max} — chạm một món đã có để đặt quanh cốc'**
  String accessoryEquipHint(int n, int max);

  /// No description provided for @accessoryEquipFull.
  ///
  /// In vi, this message translates to:
  /// **'Đã đủ {max} món trưng bày — bỏ chọn một món trước'**
  String accessoryEquipFull(int max);

  /// No description provided for @accessoryFlairHint.
  ///
  /// In vi, this message translates to:
  /// **'Giữ lâu một món để đặt làm huy hiệu bảng xếp hạng'**
  String get accessoryFlairHint;

  /// No description provided for @accessoryFlairSet.
  ///
  /// In vi, this message translates to:
  /// **'Đã đặt {name} làm huy hiệu bảng xếp hạng'**
  String accessoryFlairSet(String name);

  /// No description provided for @accessoryFlairCleared.
  ///
  /// In vi, this message translates to:
  /// **'Đã gỡ huy hiệu bảng xếp hạng'**
  String get accessoryFlairCleared;

  /// No description provided for @accessoryFlairFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không đặt được huy hiệu — món này chưa đồng bộ lên máy chủ hoặc mất mạng'**
  String get accessoryFlairFailed;

  /// No description provided for @marketStarterTitle.
  ///
  /// In vi, this message translates to:
  /// **'Gói Khởi Nghiệp Chợ'**
  String get marketStarterTitle;

  /// No description provided for @marketStarterBody.
  ///
  /// In vi, this message translates to:
  /// **'Tặng 1 phụ kiện Thường + 1 bản dư để bán + 10 Xu Chợ. Chỉ nhận một lần.'**
  String get marketStarterBody;

  /// No description provided for @marketStarterClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận quà'**
  String get marketStarterClaim;

  /// No description provided for @marketStarterDone.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận Gói Khởi Nghiệp! Xem món trong Kho.'**
  String get marketStarterDone;

  /// No description provided for @marketStarterErrCap.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay quà đã hết lượt toàn server — mai quay lại nhé.'**
  String get marketStarterErrCap;

  /// No description provided for @marketStarterErrNet.
  ///
  /// In vi, this message translates to:
  /// **'Không nhận được — kiểm tra mạng rồi thử lại.'**
  String get marketStarterErrNet;

  /// No description provided for @marketIntroTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng đến Chợ!'**
  String get marketIntroTitle;

  /// No description provided for @marketIntroStep1.
  ///
  /// In vi, this message translates to:
  /// **'1. Đổi 💎 hoặc Xu lấy Xu Chợ (nút Đổi) — Xu Chợ chỉ dùng trong Chợ và không đổi ngược lại.'**
  String get marketIntroStep1;

  /// No description provided for @marketIntroStep2.
  ///
  /// In vi, this message translates to:
  /// **'2. Mua phụ kiện người khác đăng bán để hoàn thiện bộ sưu tập.'**
  String get marketIntroStep2;

  /// No description provided for @marketIntroStep3.
  ///
  /// In vi, this message translates to:
  /// **'3. Bán bản dư ở tab Của tôi. Phí sàn chỉ 1%.'**
  String get marketIntroStep3;

  /// No description provided for @marketIntroOk.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiểu'**
  String get marketIntroOk;

  /// No description provided for @collectionTitle10.
  ///
  /// In vi, this message translates to:
  /// **'Người sưu tầm'**
  String get collectionTitle10;

  /// No description provided for @collectionTitle25.
  ///
  /// In vi, this message translates to:
  /// **'Nhà sưu tầm'**
  String get collectionTitle25;

  /// No description provided for @collectionTitle40.
  ///
  /// In vi, this message translates to:
  /// **'Chuyên gia sưu tầm'**
  String get collectionTitle40;

  /// No description provided for @collectionTitle50.
  ///
  /// In vi, this message translates to:
  /// **'Huyền thoại sưu tầm'**
  String get collectionTitle50;

  /// No description provided for @collectionTitle80.
  ///
  /// In vi, this message translates to:
  /// **'Bậc thầy sưu tầm'**
  String get collectionTitle80;

  /// No description provided for @collectionTitle100.
  ///
  /// In vi, this message translates to:
  /// **'Đại gia sưu tầm'**
  String get collectionTitle100;

  /// No description provided for @collectionTitle120.
  ///
  /// In vi, this message translates to:
  /// **'Vua sưu tầm'**
  String get collectionTitle120;

  /// No description provided for @collectionTitle140.
  ///
  /// In vi, this message translates to:
  /// **'Hiền triết sưu tầm'**
  String get collectionTitle140;

  /// No description provided for @collectionTitle160.
  ///
  /// In vi, this message translates to:
  /// **'Thần sưu tầm'**
  String get collectionTitle160;

  /// No description provided for @collectionTitleLabel.
  ///
  /// In vi, this message translates to:
  /// **'Danh hiệu: {title}'**
  String collectionTitleLabel(String title);

  /// No description provided for @collectionMilestoneClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận +{coins}'**
  String collectionMilestoneClaim(int coins);

  /// No description provided for @collectionMilestoneLocked.
  ///
  /// In vi, this message translates to:
  /// **'{count} món · {coins} Xu Chợ'**
  String collectionMilestoneLocked(int count, int coins);

  /// No description provided for @collectionMilestoneDone.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {coins} Xu Chợ và danh hiệu mới!'**
  String collectionMilestoneDone(int coins);

  /// No description provided for @collectionMilestoneErrNet.
  ///
  /// In vi, this message translates to:
  /// **'Không nhận được — kiểm tra mạng rồi thử lại.'**
  String get collectionMilestoneErrNet;

  /// No description provided for @collectionSetsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập'**
  String get collectionSetsTitle;

  /// No description provided for @seasonTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ Mùa'**
  String get seasonTitle;

  /// No description provided for @seasonEntrySub.
  ///
  /// In vi, this message translates to:
  /// **'Còn {days} ngày · bậc {tier}/30'**
  String seasonEntrySub(int days, int tier);

  /// No description provided for @seasonTierLine.
  ///
  /// In vi, this message translates to:
  /// **'Bậc {tier}/{max}'**
  String seasonTierLine(int max, int tier);

  /// No description provided for @seasonDaysLeft.
  ///
  /// In vi, this message translates to:
  /// **'Còn {days} ngày'**
  String seasonDaysLeft(int days);

  /// No description provided for @seasonHint.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm XP từ nhiệm vụ, trò nhỏ, Phó bản, Đấu Trường (tối đa {cap} XP/ngày). Sang mùa mới tiến độ được làm lại — nhớ nhận thưởng!'**
  String seasonHint(int cap);

  /// No description provided for @seasonFreeTrack.
  ///
  /// In vi, this message translates to:
  /// **'Miễn phí'**
  String get seasonFreeTrack;

  /// No description provided for @seasonPremiumTrack.
  ///
  /// In vi, this message translates to:
  /// **'Cao cấp'**
  String get seasonPremiumTrack;

  /// No description provided for @seasonBuyPremium.
  ///
  /// In vi, this message translates to:
  /// **'Mở đường Cao cấp · {gems} 💎'**
  String seasonBuyPremium(int gems);

  /// No description provided for @seasonPremiumOwned.
  ///
  /// In vi, this message translates to:
  /// **'✓ Đã mở đường Cao cấp'**
  String get seasonPremiumOwned;

  /// No description provided for @seasonPremiumBought.
  ///
  /// In vi, this message translates to:
  /// **'Đã mở đường Cao cấp!'**
  String get seasonPremiumBought;

  /// No description provided for @seasonNotEnoughGems.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ 💎'**
  String get seasonNotEnoughGems;

  /// No description provided for @seasonLbTitle.
  ///
  /// In vi, this message translates to:
  /// **'BXH Thẻ Mùa'**
  String get seasonLbTitle;

  /// No description provided for @friendsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bạn bè'**
  String get friendsTitle;

  /// No description provided for @friendsTabList.
  ///
  /// In vi, this message translates to:
  /// **'Bạn bè'**
  String get friendsTabList;

  /// No description provided for @friendsTabRequests.
  ///
  /// In vi, this message translates to:
  /// **'Lời mời'**
  String get friendsTabRequests;

  /// No description provided for @friendsTabAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm bạn'**
  String get friendsTabAdd;

  /// No description provided for @friendsTabRank.
  ///
  /// In vi, this message translates to:
  /// **'BXH'**
  String get friendsTabRank;

  /// No description provided for @friendsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có bạn nào. Qua tab Thêm bạn để tìm theo biệt danh nhé.'**
  String get friendsEmpty;

  /// No description provided for @friendsGiftSend.
  ///
  /// In vi, this message translates to:
  /// **'🎁 Tặng quà'**
  String get friendsGiftSend;

  /// No description provided for @friendsGiftSentToday.
  ///
  /// In vi, this message translates to:
  /// **'Đã tặng hôm nay'**
  String get friendsGiftSentToday;

  /// No description provided for @friendsGiftSentSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã tặng quà! Bạn nhận +{xu} Xu'**
  String friendsGiftSentSnack(String xu);

  /// No description provided for @friendsGiftWaiting.
  ///
  /// In vi, this message translates to:
  /// **'{n} quà từ bạn bè đang chờ'**
  String friendsGiftWaiting(int n);

  /// No description provided for @friendsGiftClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get friendsGiftClaim;

  /// No description provided for @friendsGiftClaimedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {n} quà: +{xu} Xu'**
  String friendsGiftClaimedSnack(int n, String xu);

  /// No description provided for @friendsRemove.
  ///
  /// In vi, this message translates to:
  /// **'Xoá bạn'**
  String get friendsRemove;

  /// No description provided for @friendsRemoveConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Xoá {name} khỏi danh sách bạn?'**
  String friendsRemoveConfirm(String name);

  /// No description provided for @friendsRequestsEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không có lời mời nào.'**
  String get friendsRequestsEmpty;

  /// No description provided for @friendsAccept.
  ///
  /// In vi, this message translates to:
  /// **'Chấp nhận'**
  String get friendsAccept;

  /// No description provided for @friendsDecline.
  ///
  /// In vi, this message translates to:
  /// **'Từ chối'**
  String get friendsDecline;

  /// No description provided for @friendsAccepted.
  ///
  /// In vi, this message translates to:
  /// **'Đã kết bạn với {name}'**
  String friendsAccepted(String name);

  /// No description provided for @friendsSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập biệt danh chính xác'**
  String get friendsSearchHint;

  /// No description provided for @friendsSearchButton.
  ///
  /// In vi, this message translates to:
  /// **'Tìm'**
  String get friendsSearchButton;

  /// No description provided for @friendsSearchEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Không thấy ai tên này. Biệt danh phải khớp chính xác (không phân biệt hoa thường) và người đó cần đã liên kết email.'**
  String get friendsSearchEmpty;

  /// No description provided for @friendsAddButton.
  ///
  /// In vi, this message translates to:
  /// **'Kết bạn'**
  String get friendsAddButton;

  /// No description provided for @friendsRequestSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi lời mời'**
  String get friendsRequestSent;

  /// No description provided for @friendsAlready.
  ///
  /// In vi, this message translates to:
  /// **'Hai bạn đã là bạn bè rồi'**
  String get friendsAlready;

  /// No description provided for @friendsStage.
  ///
  /// In vi, this message translates to:
  /// **'Giai đoạn {n}'**
  String friendsStage(int n);

  /// No description provided for @friendsErrLimit.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách bạn hoặc lời mời đã đầy (tối đa 50 bạn, 30 lời mời đang chờ).'**
  String get friendsErrLimit;

  /// No description provided for @friendsErrNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy người này.'**
  String get friendsErrNotFound;

  /// No description provided for @friendsErrAlreadySent.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã tặng quà cho người này rồi.'**
  String get friendsErrAlreadySent;

  /// No description provided for @friendsErrNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Không kết nối được, thử lại sau nhé.'**
  String get friendsErrNetwork;

  /// No description provided for @friendsRetry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get friendsRetry;

  /// No description provided for @friendsRankIncome.
  ///
  /// In vi, this message translates to:
  /// **'Thu nhập'**
  String get friendsRankIncome;

  /// No description provided for @friendsRankSeason.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ Mùa'**
  String get friendsRankSeason;

  /// No description provided for @friendsRankOrders.
  ///
  /// In vi, this message translates to:
  /// **'Pha theo đơn'**
  String get friendsRankOrders;

  /// No description provided for @friendsRankMe.
  ///
  /// In vi, this message translates to:
  /// **'(bạn)'**
  String get friendsRankMe;

  /// No description provided for @friendsRankEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Kết bạn để so tài với nhau nhé.'**
  String get friendsRankEmpty;

  /// No description provided for @friendShopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quán của {name}'**
  String friendShopTitle(String name);

  /// No description provided for @friendShopDisplay.
  ///
  /// In vi, this message translates to:
  /// **'Đang trưng bày'**
  String get friendShopDisplay;

  /// No description provided for @friendShopDisplayEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa trưng bày món nào.'**
  String get friendShopDisplayEmpty;

  /// No description provided for @friendShopDecor.
  ///
  /// In vi, this message translates to:
  /// **'Trang trí quán'**
  String get friendShopDecor;

  /// No description provided for @friendShopCollection.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập'**
  String get friendShopCollection;

  /// No description provided for @friendShopProfile.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ'**
  String get friendShopProfile;

  /// No description provided for @worldBossTitle.
  ///
  /// In vi, this message translates to:
  /// **'Boss Thế Giới'**
  String get worldBossTitle;

  /// No description provided for @worldBossHow.
  ///
  /// In vi, this message translates to:
  /// **'Boss tuần chỉ xuất hiện vào CHỦ NHẬT (giờ UTC) nhưng thưởng rất hậu. Trong ngày đó, mỗi lần chạm, giây offline và điểm Công thức của bạn đều thành sát thương. Phá mỗi mốc 20% máu là cả server mở quà (💎 + Xu); hạ boss có rương phụ kiện!'**
  String get worldBossHow;

  /// No description provided for @worldBossHp.
  ///
  /// In vi, this message translates to:
  /// **'{cur} / {max} máu'**
  String worldBossHp(String cur, String max);

  /// No description provided for @worldBossMine.
  ///
  /// In vi, this message translates to:
  /// **'Sát thương của bạn: {dmg}'**
  String worldBossMine(String dmg);

  /// No description provided for @worldBossRank.
  ///
  /// In vi, this message translates to:
  /// **'Hạng #{rank}'**
  String worldBossRank(int rank);

  /// No description provided for @worldBossPlayers.
  ///
  /// In vi, this message translates to:
  /// **'{n} người đang đánh'**
  String worldBossPlayers(int n);

  /// No description provided for @worldBossEndsIn.
  ///
  /// In vi, this message translates to:
  /// **'Boss rút lui sau {time}'**
  String worldBossEndsIn(String time);

  /// No description provided for @worldBossOpensIn.
  ///
  /// In vi, this message translates to:
  /// **'Boss xuất hiện sau {time} (Chủ Nhật)'**
  String worldBossOpensIn(String time);

  /// No description provided for @worldBossGuideTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn'**
  String get worldBossGuideTitle;

  /// No description provided for @worldBossGuideClose.
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get worldBossGuideClose;

  /// No description provided for @worldBossTabRewards.
  ///
  /// In vi, this message translates to:
  /// **'Phần thưởng'**
  String get worldBossTabRewards;

  /// No description provided for @worldBossGuideSources.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn sát thương:\n👆 Chạm boss hoặc chạm cốc: {tap} / lần\n💤 Thời gian offline: 1 sát thương mỗi {off} giây\n📖 Điểm Công thức: {rec} / điểm\n📺 Xem quảng cáo: +{ad} (tối đa {adMax} lần/ngày)\n⚡ Tự động đánh: +{auto} / giờ'**
  String worldBossGuideSources(
    int tap,
    int off,
    int rec,
    int ad,
    int adMax,
    int auto,
  );

  /// No description provided for @worldBossGuideRules.
  ///
  /// In vi, this message translates to:
  /// **'Cần ít nhất {n} sát thương của bạn để nhận quà. Mỗi đòn đánh tính cho cả boss ngày lẫn boss tuần; boss tuần chỉ mở Chủ Nhật (giờ UTC), boss ngày đổi lúc 0h UTC.'**
  String worldBossGuideRules(int n);

  /// No description provided for @worldBossPhase.
  ///
  /// In vi, this message translates to:
  /// **'Mốc {pct}% máu'**
  String worldBossPhase(int pct);

  /// No description provided for @worldBossClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get worldBossClaim;

  /// No description provided for @worldBossClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận'**
  String get worldBossClaimed;

  /// No description provided for @worldBossLocked.
  ///
  /// In vi, this message translates to:
  /// **'Chưa phá'**
  String get worldBossLocked;

  /// No description provided for @worldBossNeedDamage.
  ///
  /// In vi, this message translates to:
  /// **'Cần ít nhất {dmg} sát thương để nhận quà'**
  String worldBossNeedDamage(int dmg);

  /// No description provided for @worldBossBoard.
  ///
  /// In vi, this message translates to:
  /// **'Top sát thương'**
  String get worldBossBoard;

  /// No description provided for @worldBossBoardEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ai ra đòn — hãy là người đầu tiên!'**
  String get worldBossBoardEmpty;

  /// No description provided for @worldBossClaimedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {gems} 💎 từ Boss Thế Giới!'**
  String worldBossClaimedSnack(int gems);

  /// No description provided for @worldBossHit.
  ///
  /// In vi, this message translates to:
  /// **'Gửi sát thương'**
  String get worldBossHit;

  /// No description provided for @worldBossDefeated.
  ///
  /// In vi, this message translates to:
  /// **'Boss đã bị hạ! 🎉'**
  String get worldBossDefeated;

  /// No description provided for @worldBossAutoTitle.
  ///
  /// In vi, this message translates to:
  /// **'🤖 Tự động đánh'**
  String get worldBossAutoTitle;

  /// No description provided for @worldBossAutoDesc.
  ///
  /// In vi, this message translates to:
  /// **'Tự động ra đòn mỗi giờ (+{n} sát thương/giờ) tới hết tuần, kể cả khi bạn không mở app.'**
  String worldBossAutoDesc(int n);

  /// No description provided for @worldBossAutoBuy.
  ///
  /// In vi, this message translates to:
  /// **'Bật tuần này · 💎 {gems}'**
  String worldBossAutoBuy(int gems);

  /// No description provided for @worldBossAutoOn.
  ///
  /// In vi, this message translates to:
  /// **'Đang bật đến hết tuần ✓'**
  String get worldBossAutoOn;

  /// No description provided for @worldBossAutoSnack.
  ///
  /// In vi, this message translates to:
  /// **'Đã bật tự động đánh boss tuần này!'**
  String get worldBossAutoSnack;

  /// No description provided for @worldBossNotEnoughGems.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ 💎.'**
  String get worldBossNotEnoughGems;

  /// No description provided for @worldBossAdButton.
  ///
  /// In vi, this message translates to:
  /// **'📺 Xem quảng cáo +{dmg} sát thương ({left}/{max})'**
  String worldBossAdButton(int dmg, int left, int max);

  /// No description provided for @worldBossAdSnack.
  ///
  /// In vi, this message translates to:
  /// **'+{dmg} sát thương lên boss! 💥'**
  String worldBossAdSnack(int dmg);

  /// No description provided for @worldBossAdNone.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay đã hết lượt xem quảng cáo.'**
  String get worldBossAdNone;

  /// No description provided for @worldBossDailyName.
  ///
  /// In vi, this message translates to:
  /// **'🧟 Quái Vật Frankenstein'**
  String get worldBossDailyName;

  /// No description provided for @worldBossTabDay.
  ///
  /// In vi, this message translates to:
  /// **'Boss ngày'**
  String get worldBossTabDay;

  /// No description provided for @worldBossTabWeek.
  ///
  /// In vi, this message translates to:
  /// **'Boss tuần'**
  String get worldBossTabWeek;

  /// No description provided for @worldBossDayXu.
  ///
  /// In vi, this message translates to:
  /// **'{min} phút thu nhập'**
  String worldBossDayXu(int min);

  /// No description provided for @worldBossDayHow.
  ///
  /// In vi, this message translates to:
  /// **'Boss ngày nhỏ hơn và đổi mỗi ngày (0h UTC). Mỗi sát thương bạn gây ra tính cho CẢ boss ngày lẫn boss tuần. Phá mốc để nhận thu nhập, hạ boss thêm 💎.'**
  String get worldBossDayHow;

  /// No description provided for @worldBossDayClaimedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {xu} Xu từ boss ngày!'**
  String worldBossDayClaimedSnack(String xu);

  /// No description provided for @worldBossName0.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Trân Châu'**
  String get worldBossName0;

  /// No description provided for @worldBossName1.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Đường Đen'**
  String get worldBossName1;

  /// No description provided for @worldBossName2.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Matcha'**
  String get worldBossName2;

  /// No description provided for @worldBossName3.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Trà Đắng'**
  String get worldBossName3;

  /// No description provided for @worldBossName4.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Sữa'**
  String get worldBossName4;

  /// No description provided for @worldBossName5.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Thạch Dừa'**
  String get worldBossName5;

  /// No description provided for @worldBossName6.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Ớt Lửa'**
  String get worldBossName6;

  /// No description provided for @worldBossName7.
  ///
  /// In vi, this message translates to:
  /// **'🐺 Sói Chúa Trà Sữa'**
  String get worldBossName7;

  /// No description provided for @branchTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chi nhánh'**
  String get branchTitle;

  /// No description provided for @branchIntro.
  ///
  /// In vi, this message translates to:
  /// **'Mở chi nhánh ở các thành phố: mỗi chi nhánh tự tích doanh thu (tối đa 8 giờ, cả lúc offline) bằng một phần thu nhập quán chính. Bấm Thu về để nhận — thi thoảng gặp giờ cao điểm ×3!'**
  String get branchIntro;

  /// No description provided for @branchCollectAll.
  ///
  /// In vi, this message translates to:
  /// **'Thu về'**
  String get branchCollectAll;

  /// No description provided for @branchPendingTotal.
  ///
  /// In vi, this message translates to:
  /// **'Đang chờ: {xu} Xu'**
  String branchPendingTotal(String xu);

  /// No description provided for @branchCollected.
  ///
  /// In vi, this message translates to:
  /// **'Thu được {xu} Xu từ chi nhánh!'**
  String branchCollected(String xu);

  /// No description provided for @branchRush.
  ///
  /// In vi, this message translates to:
  /// **'Giờ cao điểm ×3 ở {n} chi nhánh! 🔥'**
  String branchRush(int n);

  /// No description provided for @branchSetsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập chi nhánh'**
  String get branchSetsTitle;

  /// No description provided for @branchSetsHint.
  ///
  /// In vi, this message translates to:
  /// **'Mở đủ chi nhánh của một châu lục, rồi nâng tất cả lên cấp tối đa (thưởng gấp đôi). Mỗi mốc nhận một lần.'**
  String get branchSetsHint;

  /// No description provided for @branchSetAll.
  ///
  /// In vi, this message translates to:
  /// **'Toàn cầu'**
  String get branchSetAll;

  /// No description provided for @branchSetTier1.
  ///
  /// In vi, this message translates to:
  /// **'Mở đủ'**
  String get branchSetTier1;

  /// No description provided for @branchSetTier2.
  ///
  /// In vi, this message translates to:
  /// **'Cấp tối đa'**
  String get branchSetTier2;

  /// No description provided for @branchSetReward.
  ///
  /// In vi, this message translates to:
  /// **'{gems} 💎 + {hours}h thu nhập'**
  String branchSetReward(int gems, String hours);

  /// No description provided for @branchSetClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get branchSetClaim;

  /// No description provided for @branchSetClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận {gems} 💎!'**
  String branchSetClaimed(int gems);

  /// No description provided for @branchManagerTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý chi nhánh'**
  String get branchManagerTitle;

  /// No description provided for @branchManagerDesc.
  ///
  /// In vi, this message translates to:
  /// **'Tự thu mọi chi nhánh mỗi {mins} phút khi bạn đang chơi và giữ kho tới {hours} giờ khi bạn vắng.'**
  String branchManagerDesc(int mins, int hours);

  /// No description provided for @branchManagerActive.
  ///
  /// In vi, this message translates to:
  /// **'Còn khoảng {days} ngày hợp đồng.'**
  String branchManagerActive(int days);

  /// No description provided for @branchManagerNone.
  ///
  /// In vi, this message translates to:
  /// **'Chưa thuê quản lý.'**
  String get branchManagerNone;

  /// No description provided for @branchManagerHire.
  ///
  /// In vi, this message translates to:
  /// **'Thuê {days} ngày · {gems} 💎'**
  String branchManagerHire(int days, int gems);

  /// No description provided for @branchManagerFail.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ 💎 hoặc hợp đồng đã tối đa 30 ngày.'**
  String get branchManagerFail;

  /// No description provided for @branchEvent0.
  ///
  /// In vi, this message translates to:
  /// **'Lễ hội'**
  String get branchEvent0;

  /// No description provided for @branchEvent1.
  ///
  /// In vi, this message translates to:
  /// **'Đoàn khách'**
  String get branchEvent1;

  /// No description provided for @branchEvent2.
  ///
  /// In vi, this message translates to:
  /// **'Ngôi sao ghé thăm'**
  String get branchEvent2;

  /// No description provided for @branchEventBody.
  ///
  /// In vi, this message translates to:
  /// **'{type}! Nhận ngay {hours} giờ thu nhập (hết sau vài giờ).'**
  String branchEventBody(String type, String hours);

  /// No description provided for @branchEventClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get branchEventClaim;

  /// No description provided for @branchEventClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {xu} Xu từ sự kiện!'**
  String branchEventClaimed(String xu);

  /// No description provided for @branchSpecTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chuyên ngành (cấp tối đa)'**
  String get branchSpecTitle;

  /// No description provided for @branchSpecExport.
  ///
  /// In vi, this message translates to:
  /// **'🚢 Xuất khẩu: thu về +25%'**
  String get branchSpecExport;

  /// No description provided for @branchSpecTourism.
  ///
  /// In vi, this message translates to:
  /// **'🧳 Du lịch: +20% cơ hội cao điểm'**
  String get branchSpecTourism;

  /// No description provided for @branchSpecRespec.
  ///
  /// In vi, this message translates to:
  /// **'Chọn lần đầu miễn phí, đổi lại tốn {gems} 💎.'**
  String branchSpecRespec(int gems);

  /// No description provided for @branchSpecFail.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ 💎 để đổi chuyên ngành.'**
  String get branchSpecFail;

  /// No description provided for @branchSkinTitle.
  ///
  /// In vi, this message translates to:
  /// **'Giao diện bản đồ'**
  String get branchSkinTitle;

  /// No description provided for @branchSkin0.
  ///
  /// In vi, this message translates to:
  /// **'Cổ điển'**
  String get branchSkin0;

  /// No description provided for @branchSkin1.
  ///
  /// In vi, this message translates to:
  /// **'Mùa đông'**
  String get branchSkin1;

  /// No description provided for @branchSkin2.
  ///
  /// In vi, this message translates to:
  /// **'Tết'**
  String get branchSkin2;

  /// No description provided for @branchSkin3.
  ///
  /// In vi, this message translates to:
  /// **'Hoa anh đào'**
  String get branchSkin3;

  /// No description provided for @branchQuestTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ chi nhánh'**
  String get branchQuestTitle;

  /// No description provided for @branchQuestHint.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới mỗi ngày (0h UTC). Tự thu của Quản lý không tính nhiệm vụ thu tay.'**
  String get branchQuestHint;

  /// No description provided for @branchQuest0.
  ///
  /// In vi, this message translates to:
  /// **'Thu doanh thu {n} lần'**
  String branchQuest0(int n);

  /// No description provided for @branchQuest1.
  ///
  /// In vi, this message translates to:
  /// **'Gặp giờ cao điểm {n} lần'**
  String branchQuest1(int n);

  /// No description provided for @branchQuest2.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp chi nhánh {n} lần'**
  String branchQuest2(int n);

  /// No description provided for @branchQuest3.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {n} sự kiện chi nhánh'**
  String branchQuest3(int n);

  /// No description provided for @branchQuestAll.
  ///
  /// In vi, this message translates to:
  /// **'Xong cả 4 nhiệm vụ'**
  String get branchQuestAll;

  /// No description provided for @branchEmpireBonus.
  ///
  /// In vi, this message translates to:
  /// **'Tổng cấp chi nhánh {lvl} → +{pct}% thu nhập quán chính (giữ nguyên khi Nhượng quyền)'**
  String branchEmpireBonus(int lvl, String pct);

  /// No description provided for @prestigeBranchKept.
  ///
  /// In vi, this message translates to:
  /// **'✅ Chi nhánh được GIỮ NGUYÊN (tổng cấp {lvl} → +{pct}% thu nhập quán chính).'**
  String prestigeBranchKept(int lvl, String pct);

  /// No description provided for @branchStallsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quầy riêng (+{pct}% doanh thu mỗi cấp)'**
  String branchStallsTitle(int pct);

  /// No description provided for @branchStall0.
  ///
  /// In vi, this message translates to:
  /// **'Quầy trà'**
  String get branchStall0;

  /// No description provided for @branchStall1.
  ///
  /// In vi, this message translates to:
  /// **'Quầy topping'**
  String get branchStall1;

  /// No description provided for @branchStall2.
  ///
  /// In vi, this message translates to:
  /// **'Giao hàng'**
  String get branchStall2;

  /// No description provided for @branchStallLocked.
  ///
  /// In vi, this message translates to:
  /// **'cần chi nhánh cấp {lvl}'**
  String branchStallLocked(int lvl);

  /// No description provided for @branchLbTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng Chi nhánh'**
  String get branchLbTitle;

  /// No description provided for @branchLbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ai trên bảng Chi nhánh. Mở chi nhánh đầu tiên rồi mở lại bảng để lên top (cần tài khoản đã liên kết email).'**
  String get branchLbEmpty;

  /// No description provided for @branchLbRow.
  ///
  /// In vi, this message translates to:
  /// **'{lvl} cấp · {open}/{total} nơi'**
  String branchLbRow(int lvl, int open, int total);

  /// No description provided for @branchRouteBtn.
  ///
  /// In vi, this message translates to:
  /// **'Tuyến ({n})'**
  String branchRouteBtn(int n);

  /// No description provided for @branchRouteTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tuyến thương mại'**
  String get branchRouteTitle;

  /// No description provided for @branchRouteDesc.
  ///
  /// In vi, this message translates to:
  /// **'Nối 2 chi nhánh đã mở: doanh thu thu về của cả hai tăng +{same}% mỗi cấp (khác châu lục +{cross}%, giá gấp đôi). Mỗi chi nhánh tối đa {max} tuyến.'**
  String branchRouteDesc(int same, int cross, int max);

  /// No description provided for @branchRouteNone.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tuyến nào.'**
  String get branchRouteNone;

  /// No description provided for @branchRouteLevel.
  ///
  /// In vi, this message translates to:
  /// **'Cấp {level}/{max} · +{pct}% doanh thu cả hai nơi'**
  String branchRouteLevel(int level, int max, int pct);

  /// No description provided for @branchRouteNewTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mở tuyến mới'**
  String get branchRouteNewTitle;

  /// No description provided for @branchRoutePickA.
  ///
  /// In vi, this message translates to:
  /// **'Từ'**
  String get branchRoutePickA;

  /// No description provided for @branchRoutePickB.
  ///
  /// In vi, this message translates to:
  /// **'Đến'**
  String get branchRoutePickB;

  /// No description provided for @branchRouteOpen.
  ///
  /// In vi, this message translates to:
  /// **'Mở tuyến · {cost} Xu'**
  String branchRouteOpen(String cost);

  /// No description provided for @branchRouteUpgrade.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp · {cost} Xu'**
  String branchRouteUpgrade(String cost);

  /// No description provided for @branchRouteMax.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa'**
  String get branchRouteMax;

  /// No description provided for @branchRouteFail.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ Xu hoặc không nối được.'**
  String get branchRouteFail;

  /// No description provided for @branchNothing.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có gì để thu.'**
  String get branchNothing;

  /// No description provided for @branchLevel.
  ///
  /// In vi, this message translates to:
  /// **'Cấp {lvl}/{max}'**
  String branchLevel(int lvl, int max);

  /// No description provided for @branchRate.
  ///
  /// In vi, this message translates to:
  /// **'+{pct}% thu nhập/giây'**
  String branchRate(String pct);

  /// No description provided for @branchPending.
  ///
  /// In vi, this message translates to:
  /// **'Chờ thu: {xu} Xu'**
  String branchPending(String xu);

  /// No description provided for @branchFull.
  ///
  /// In vi, this message translates to:
  /// **'Đầy rồi — thu về kẻo phí!'**
  String get branchFull;

  /// No description provided for @branchOpen.
  ///
  /// In vi, this message translates to:
  /// **'Mở · {cost}'**
  String branchOpen(String cost);

  /// No description provided for @branchUpgrade.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp · {cost}'**
  String branchUpgrade(String cost);

  /// No description provided for @branchPayback.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn vốn ~{time}'**
  String branchPayback(String time);

  /// No description provided for @branchMaxed.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa'**
  String get branchMaxed;

  /// No description provided for @branchNeedStage.
  ///
  /// In vi, this message translates to:
  /// **'Cần đạt giai đoạn {stage}'**
  String branchNeedStage(int stage);

  /// No description provided for @branchGala.
  ///
  /// In vi, this message translates to:
  /// **'Khai trương! Tặng {xu} Xu 🎉'**
  String branchGala(String xu);

  /// No description provided for @branchNotEnough.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ Xu.'**
  String get branchNotEnough;

  /// No description provided for @branchCitySaigon.
  ///
  /// In vi, this message translates to:
  /// **'Sài Gòn'**
  String get branchCitySaigon;

  /// No description provided for @branchCityHanoi.
  ///
  /// In vi, this message translates to:
  /// **'Hà Nội'**
  String get branchCityHanoi;

  /// No description provided for @branchCityTokyo.
  ///
  /// In vi, this message translates to:
  /// **'Tokyo'**
  String get branchCityTokyo;

  /// No description provided for @branchCitySeoul.
  ///
  /// In vi, this message translates to:
  /// **'Seoul'**
  String get branchCitySeoul;

  /// No description provided for @branchCityBangkok.
  ///
  /// In vi, this message translates to:
  /// **'Bangkok'**
  String get branchCityBangkok;

  /// No description provided for @branchCityParis.
  ///
  /// In vi, this message translates to:
  /// **'Paris'**
  String get branchCityParis;

  /// No description provided for @branchCityNewyork.
  ///
  /// In vi, this message translates to:
  /// **'New York'**
  String get branchCityNewyork;

  /// No description provided for @branchCityDubai.
  ///
  /// In vi, this message translates to:
  /// **'Dubai'**
  String get branchCityDubai;

  /// No description provided for @branchCityDanang.
  ///
  /// In vi, this message translates to:
  /// **'Đà Nẵng'**
  String get branchCityDanang;

  /// No description provided for @branchCitySingapore.
  ///
  /// In vi, this message translates to:
  /// **'Singapore'**
  String get branchCitySingapore;

  /// No description provided for @branchCityHongkong.
  ///
  /// In vi, this message translates to:
  /// **'Hồng Kông'**
  String get branchCityHongkong;

  /// No description provided for @branchCitySydney.
  ///
  /// In vi, this message translates to:
  /// **'Sydney'**
  String get branchCitySydney;

  /// No description provided for @branchCityIstanbul.
  ///
  /// In vi, this message translates to:
  /// **'Istanbul'**
  String get branchCityIstanbul;

  /// No description provided for @branchCityLondon.
  ///
  /// In vi, this message translates to:
  /// **'London'**
  String get branchCityLondon;

  /// No description provided for @branchCityRio.
  ///
  /// In vi, this message translates to:
  /// **'Rio de Janeiro'**
  String get branchCityRio;

  /// No description provided for @branchCityCairo.
  ///
  /// In vi, this message translates to:
  /// **'Cairo'**
  String get branchCityCairo;

  /// No description provided for @branchCityMoon.
  ///
  /// In vi, this message translates to:
  /// **'Mặt Trăng'**
  String get branchCityMoon;

  /// No description provided for @branchCount.
  ///
  /// In vi, this message translates to:
  /// **'Đã mở {n}/{total} chi nhánh'**
  String branchCount(int n, int total);

  /// No description provided for @branchPerkCap.
  ///
  /// In vi, this message translates to:
  /// **'Kho chứa +{v} giờ'**
  String branchPerkCap(String v);

  /// No description provided for @branchPerkRush.
  ///
  /// In vi, this message translates to:
  /// **'Cơ hội giờ cao điểm +{v}%'**
  String branchPerkRush(String v);

  /// No description provided for @branchPerkCollect.
  ///
  /// In vi, this message translates to:
  /// **'Thu về thêm +{v}% Xu'**
  String branchPerkCollect(String v);

  /// No description provided for @branchPerkDiscount.
  ///
  /// In vi, this message translates to:
  /// **'Giảm {v}% giá chi nhánh'**
  String branchPerkDiscount(String v);

  /// No description provided for @branchPerkRate.
  ///
  /// In vi, this message translates to:
  /// **'Doanh thu mọi chi nhánh +{v}%'**
  String branchPerkRate(String v);

  /// No description provided for @branchPerkMax.
  ///
  /// In vi, this message translates to:
  /// **'khi đạt tối đa'**
  String get branchPerkMax;

  /// No description provided for @branchPerkHint.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi chi nhánh có hiệu ứng signature riêng, mạnh dần theo cấp (đủ ở cấp 10) và cộng dồn giữa các thành phố.'**
  String get branchPerkHint;

  /// No description provided for @branchViewMap.
  ///
  /// In vi, this message translates to:
  /// **'Bản đồ'**
  String get branchViewMap;

  /// No description provided for @branchViewList.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách'**
  String get branchViewList;

  /// No description provided for @branchContAsia.
  ///
  /// In vi, this message translates to:
  /// **'Châu Á'**
  String get branchContAsia;

  /// No description provided for @branchContEurope.
  ///
  /// In vi, this message translates to:
  /// **'Châu Âu'**
  String get branchContEurope;

  /// No description provided for @branchContAfrica.
  ///
  /// In vi, this message translates to:
  /// **'Châu Phi'**
  String get branchContAfrica;

  /// No description provided for @branchContNorthAmerica.
  ///
  /// In vi, this message translates to:
  /// **'Bắc Mỹ'**
  String get branchContNorthAmerica;

  /// No description provided for @branchContSouthAmerica.
  ///
  /// In vi, this message translates to:
  /// **'Nam Mỹ'**
  String get branchContSouthAmerica;

  /// No description provided for @branchContOceania.
  ///
  /// In vi, this message translates to:
  /// **'Châu Đại Dương'**
  String get branchContOceania;

  /// No description provided for @raidTab.
  ///
  /// In vi, this message translates to:
  /// **'Đột kích'**
  String get raidTab;

  /// No description provided for @raidIntro.
  ///
  /// In vi, this message translates to:
  /// **'Gửi đội đột kích sang quán bạn bè! Thắng thua do sức mạnh quán (món trưng bày + giai đoạn) và may rủi. Không ai mất Xu: thắng thì bạn có thưởng lớn, bị chặn thì người phòng thủ có thưởng. Mỗi ngày {n} lượt, mỗi bạn 1 lượt.'**
  String raidIntro(int n);

  /// No description provided for @raidLeft.
  ///
  /// In vi, this message translates to:
  /// **'Còn {n} lượt hôm nay'**
  String raidLeft(int n);

  /// No description provided for @raidButton.
  ///
  /// In vi, this message translates to:
  /// **'Đột kích'**
  String get raidButton;

  /// No description provided for @raidPower.
  ///
  /// In vi, this message translates to:
  /// **'Sức mạnh quán: {n}'**
  String raidPower(int n);

  /// No description provided for @raidChance.
  ///
  /// In vi, this message translates to:
  /// **'Tỉ lệ thắng ~{pct}%'**
  String raidChance(int pct);

  /// No description provided for @raidWin.
  ///
  /// In vi, this message translates to:
  /// **'Đột kích thành công! 🎉 +{xu} Xu'**
  String raidWin(String xu);

  /// No description provided for @raidBlocked.
  ///
  /// In vi, this message translates to:
  /// **'Bị chặn rồi! 🛡️ Tiền an ủi +{xu} Xu'**
  String raidBlocked(String xu);

  /// No description provided for @raidLogWin.
  ///
  /// In vi, this message translates to:
  /// **'{name} đột kích quán bạn thành công'**
  String raidLogWin(String name);

  /// No description provided for @raidLogBlocked.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã chặn được {name}! 🛡️'**
  String raidLogBlocked(String name);

  /// No description provided for @raidLogEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ai đột kích quán bạn.'**
  String get raidLogEmpty;

  /// No description provided for @raidClaimDefense.
  ///
  /// In vi, this message translates to:
  /// **'Nhận thưởng phòng thủ ({n})'**
  String raidClaimDefense(int n);

  /// No description provided for @raidDefenseSnack.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {xu} Xu thưởng phòng thủ!'**
  String raidDefenseSnack(String xu);

  /// No description provided for @friendsErrRaidLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hết lượt đột kích hôm nay.'**
  String get friendsErrRaidLimit;

  /// No description provided for @friendsErrRaidAlready.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã đột kích quán này rồi.'**
  String get friendsErrRaidAlready;

  /// No description provided for @seasonLbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ai trên bảng mùa này. Kiếm XP Thẻ Mùa rồi mở lại để lên bảng (cần tài khoản liên kết email).'**
  String get seasonLbEmpty;

  /// No description provided for @playerTitleChampion.
  ///
  /// In vi, this message translates to:
  /// **'Quán Quân Mùa'**
  String get playerTitleChampion;

  /// No description provided for @playerTitleChampionHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhận thưởng top 3 BXH Thẻ Mùa'**
  String get playerTitleChampionHint;

  /// No description provided for @seasonRewardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng mùa trước'**
  String get seasonRewardTitle;

  /// No description provided for @seasonRewardLine.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đạt hạng #{rank} BXH Thẻ Mùa mùa trước!'**
  String seasonRewardLine(int rank);

  /// No description provided for @seasonRewardClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {gems} 💎'**
  String seasonRewardClaim(int gems);

  /// No description provided for @seasonRewardGot.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận {gems} 💎 thưởng mùa!'**
  String seasonRewardGot(int gems);

  /// No description provided for @seasonRewardFail.
  ///
  /// In vi, this message translates to:
  /// **'Không nhận được thưởng. Thử lại sau nhé.'**
  String get seasonRewardFail;

  /// No description provided for @seasonItemsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Độc quyền Thẻ Mùa (bậc 20 miễn phí · bậc 30 Cao cấp)'**
  String get seasonItemsTitle;

  /// No description provided for @accessorySeasonSakura.
  ///
  /// In vi, this message translates to:
  /// **'Hoa Anh Đào Mùa'**
  String get accessorySeasonSakura;

  /// No description provided for @accessorySeasonPaperLantern.
  ///
  /// In vi, this message translates to:
  /// **'Đèn Giấy Mùa'**
  String get accessorySeasonPaperLantern;

  /// No description provided for @accessorySeasonSunflower.
  ///
  /// In vi, this message translates to:
  /// **'Hướng Dương Mùa'**
  String get accessorySeasonSunflower;

  /// No description provided for @accessorySeasonIsland.
  ///
  /// In vi, this message translates to:
  /// **'Đảo Nhiệt Đới Mùa'**
  String get accessorySeasonIsland;

  /// No description provided for @accessorySeasonAutumnLeaf.
  ///
  /// In vi, this message translates to:
  /// **'Lá Thu Mùa'**
  String get accessorySeasonAutumnLeaf;

  /// No description provided for @accessorySeasonMoonView.
  ///
  /// In vi, this message translates to:
  /// **'Ngắm Trăng Mùa'**
  String get accessorySeasonMoonView;

  /// No description provided for @accessorySeasonSnowflake.
  ///
  /// In vi, this message translates to:
  /// **'Bông Tuyết Mùa'**
  String get accessorySeasonSnowflake;

  /// No description provided for @accessorySeasonMountain.
  ///
  /// In vi, this message translates to:
  /// **'Đỉnh Núi Mùa'**
  String get accessorySeasonMountain;

  /// No description provided for @seasonGot.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {text}'**
  String seasonGot(String text);

  /// No description provided for @dailyItemTitle.
  ///
  /// In vi, this message translates to:
  /// **'Món của ngày'**
  String get dailyItemTitle;

  /// No description provided for @dailyItemNew.
  ///
  /// In vi, this message translates to:
  /// **'Món còn thiếu trong bộ sưu tập'**
  String get dailyItemNew;

  /// No description provided for @dailyItemOwned.
  ///
  /// In vi, this message translates to:
  /// **'Đã có — mua sẽ được bản dư'**
  String get dailyItemOwned;

  /// No description provided for @collectionSetDone.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {coins} Xu Chợ cho bộ sưu tập!'**
  String collectionSetDone(int coins);

  /// No description provided for @marketPriceLast.
  ///
  /// In vi, this message translates to:
  /// **'Bán gần nhất: {n}'**
  String marketPriceLast(int n);

  /// No description provided for @marketPriceLowest.
  ///
  /// In vi, this message translates to:
  /// **'Rẻ nhất đang bán: {n}'**
  String marketPriceLowest(int n);

  /// No description provided for @marketPriceAvg.
  ///
  /// In vi, this message translates to:
  /// **'TB 7 ngày: {n}'**
  String marketPriceAvg(int n);

  /// No description provided for @marketWishAdd.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào danh sách muốn có'**
  String get marketWishAdd;

  /// No description provided for @marketWishRemove.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ khỏi danh sách muốn có'**
  String get marketWishRemove;

  /// No description provided for @marketWishFull.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách muốn có đã đầy ({max} món)'**
  String marketWishFull(int max);

  /// No description provided for @marketFeeFreeNote.
  ///
  /// In vi, this message translates to:
  /// **'Cuối tuần miễn phí: bạn nhận đủ {proceeds} Xu Chợ'**
  String marketFeeFreeNote(int proceeds);

  /// No description provided for @marketWeekendBanner.
  ///
  /// In vi, this message translates to:
  /// **'🎉 Cuối tuần: phí Chợ 0% & tăng tỉ lệ rớt phụ kiện hiếm!'**
  String get marketWeekendBanner;

  /// No description provided for @collectionPeekTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập của {name}'**
  String collectionPeekTitle(String name);

  /// No description provided for @collectionPeekError.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được bộ sưu tập — thử lại sau nhé.'**
  String get collectionPeekError;

  /// No description provided for @collectionShareTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Khoe bộ sưu tập'**
  String get collectionShareTooltip;

  /// No description provided for @collectionShareText.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đã sưu tầm {owned}/{total} phụ kiện trong Boba Empire! {items}'**
  String collectionShareText(int owned, int total, String items);

  /// No description provided for @collectionShareCopied.
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép — dán vào tin nhắn để khoe!'**
  String get collectionShareCopied;

  /// No description provided for @collectionCardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thẻ khoe bộ sưu tập'**
  String get collectionCardTitle;

  /// No description provided for @collectionShareImage.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ ảnh'**
  String get collectionShareImage;

  /// No description provided for @collectionShareCopy.
  ///
  /// In vi, this message translates to:
  /// **'Sao chép chữ'**
  String get collectionShareCopy;

  /// No description provided for @collectionShareFailed.
  ///
  /// In vi, this message translates to:
  /// **'Không chia sẻ được — thử sao chép chữ nhé.'**
  String get collectionShareFailed;

  /// No description provided for @whatsNewTitle.
  ///
  /// In vi, this message translates to:
  /// **'Có gì mới ở {version}'**
  String whatsNewTitle(String version);

  /// No description provided for @whatsNewTodo.
  ///
  /// In vi, this message translates to:
  /// **'👉 Màn chính gợi ý việc đáng làm nhất, chạm là tới ngay'**
  String get whatsNewTodo;

  /// No description provided for @whatsNewStage4.
  ///
  /// In vi, this message translates to:
  /// **'⭐ Giai đoạn 4 mở rẻ hơn 5 lần, có lời nhắc khi nên Nhượng quyền'**
  String get whatsNewStage4;

  /// No description provided for @whatsNewFestivals.
  ///
  /// In vi, this message translates to:
  /// **'🎉 Sắp tới có 3 dịp lễ mới với 12 phụ kiện độc quyền: Songkran, Ngày Trà Sữa, Lễ hội mùa hè'**
  String get whatsNewFestivals;

  /// No description provided for @whatsNewLater.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get whatsNewLater;

  /// No description provided for @whatsNewOpen.
  ///
  /// In vi, this message translates to:
  /// **'Chơi thử'**
  String get whatsNewOpen;

  /// No description provided for @marketWallet.
  ///
  /// In vi, this message translates to:
  /// **'{n} Xu Chợ'**
  String marketWallet(int n);

  /// No description provided for @marketError.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được Chợ, thử lại sau nhé.'**
  String get marketError;

  /// No description provided for @marketEmptyBrowse.
  ///
  /// In vi, this message translates to:
  /// **'Chợ chưa có ai đăng bán gì.'**
  String get marketEmptyBrowse;

  /// No description provided for @marketBuyButton.
  ///
  /// In vi, this message translates to:
  /// **'Mua'**
  String get marketBuyButton;

  /// No description provided for @marketBoughtToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã mua!'**
  String get marketBoughtToast;

  /// No description provided for @marketConfirmBuy.
  ///
  /// In vi, this message translates to:
  /// **'Mua với giá {price} Xu Chợ?'**
  String marketConfirmBuy(int price);

  /// No description provided for @marketPriceTag.
  ///
  /// In vi, this message translates to:
  /// **'{price} Xu Chợ'**
  String marketPriceTag(int price);

  /// No description provided for @marketMyListingsHeader.
  ///
  /// In vi, this message translates to:
  /// **'Đang đăng bán'**
  String get marketMyListingsHeader;

  /// No description provided for @marketEmptyMine.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa đăng bán món nào.'**
  String get marketEmptyMine;

  /// No description provided for @marketExpiresIn.
  ///
  /// In vi, this message translates to:
  /// **'Hết hạn sau {t}'**
  String marketExpiresIn(String t);

  /// No description provided for @marketListExpiryNote.
  ///
  /// In vi, this message translates to:
  /// **'Tin đăng tồn tại tối đa {days} ngày; hết hạn món sẽ tự về kho của bạn.'**
  String marketListExpiryNote(int days);

  /// No description provided for @marketExpiredToast.
  ///
  /// In vi, this message translates to:
  /// **'{n} món hết hạn đăng đã về kho của bạn.'**
  String marketExpiredToast(int n);

  /// No description provided for @swapTab.
  ///
  /// In vi, this message translates to:
  /// **'Trao đổi'**
  String get swapTab;

  /// No description provided for @swapCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo đề nghị'**
  String get swapCreate;

  /// No description provided for @swapCreateOk.
  ///
  /// In vi, this message translates to:
  /// **'Đăng đề nghị'**
  String get swapCreateOk;

  /// No description provided for @swapIntro.
  ///
  /// In vi, this message translates to:
  /// **'Đổi món lấy món với người khác — không tốn Xu Chợ. Món bạn đưa được giữ lại cho tới khi có người nhận (tối đa {days} ngày, hết hạn sẽ tự về kho).'**
  String swapIntro(int days);

  /// No description provided for @swapEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có đề nghị trao đổi nào. Hãy tạo đề nghị đầu tiên!'**
  String get swapEmpty;

  /// No description provided for @swapMine.
  ///
  /// In vi, this message translates to:
  /// **'Đề nghị trao đổi của tôi'**
  String get swapMine;

  /// No description provided for @swapMineEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa đăng đề nghị nào.'**
  String get swapMineEmpty;

  /// No description provided for @swapGive.
  ///
  /// In vi, this message translates to:
  /// **'Đưa'**
  String get swapGive;

  /// No description provided for @swapWant.
  ///
  /// In vi, this message translates to:
  /// **'Cần'**
  String get swapWant;

  /// No description provided for @swapAccept.
  ///
  /// In vi, this message translates to:
  /// **'Đổi'**
  String get swapAccept;

  /// No description provided for @swapNeedItem.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có món cần'**
  String get swapNeedItem;

  /// No description provided for @swapCancel.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ'**
  String get swapCancel;

  /// No description provided for @swapPickGive.
  ///
  /// In vi, this message translates to:
  /// **'Chọn món bạn đưa'**
  String get swapPickGive;

  /// No description provided for @swapPickWant.
  ///
  /// In vi, this message translates to:
  /// **'Chọn món bạn muốn'**
  String get swapPickWant;

  /// No description provided for @swapPickSearch.
  ///
  /// In vi, this message translates to:
  /// **'Tìm theo tên'**
  String get swapPickSearch;

  /// No description provided for @swapPickNone.
  ///
  /// In vi, this message translates to:
  /// **'Không có món nào.'**
  String get swapPickNone;

  /// No description provided for @swapMaxNote.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa {n} đề nghị cùng lúc.'**
  String swapMaxNote(int n);

  /// No description provided for @swapConfirmTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận đổi'**
  String get swapConfirmTitle;

  /// No description provided for @swapConfirmBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn nhận {give} và đưa {want}?'**
  String swapConfirmBody(String give, String want);

  /// No description provided for @swapCreatedToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã đăng đề nghị trao đổi!'**
  String get swapCreatedToast;

  /// No description provided for @swapDoneToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi xong! Bạn nhận được {name}.'**
  String swapDoneToast(String name);

  /// No description provided for @swapCancelledToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã huỷ đề nghị, món đã về kho.'**
  String get swapCancelledToast;

  /// No description provided for @swapCollectedToast.
  ///
  /// In vi, this message translates to:
  /// **'{n} món từ trao đổi đã về kho của bạn.'**
  String swapCollectedToast(int n);

  /// No description provided for @swapErrNotOwned.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có món này (thử mở lại Chợ để đối chiếu).'**
  String get swapErrNotOwned;

  /// No description provided for @swapErrNotOwnedWant.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có món người ta cần.'**
  String get swapErrNotOwnedWant;

  /// No description provided for @swapErrTooMany.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đang có quá nhiều đề nghị mở (tối đa {n}).'**
  String swapErrTooMany(int n);

  /// No description provided for @swapErrNotOpen.
  ///
  /// In vi, this message translates to:
  /// **'Đề nghị này vừa được nhận hoặc đã huỷ — danh sách đã cập nhật.'**
  String get swapErrNotOpen;

  /// No description provided for @swapErrOwn.
  ///
  /// In vi, this message translates to:
  /// **'Không thể tự nhận đề nghị của chính mình.'**
  String get swapErrOwn;

  /// No description provided for @swapErrInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Đề nghị không hợp lệ.'**
  String get swapErrInvalid;

  /// No description provided for @swapErrNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Không kết nối được, thử lại sau nhé.'**
  String get swapErrNetwork;

  /// No description provided for @marketCancelButton.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ đăng'**
  String get marketCancelButton;

  /// No description provided for @marketCancelledToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã huỷ đăng.'**
  String get marketCancelledToast;

  /// No description provided for @marketExtendButton.
  ///
  /// In vi, this message translates to:
  /// **'Gia hạn thêm {days} ngày (xem QC)'**
  String marketExtendButton(int days);

  /// No description provided for @marketExtendedToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã gia hạn tin đăng.'**
  String get marketExtendedToast;

  /// No description provided for @essenceEarned.
  ///
  /// In vi, this message translates to:
  /// **'+{n} 🧪 Tinh chất'**
  String essenceEarned(int n);

  /// No description provided for @masteryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bí quyết'**
  String get masteryTitle;

  /// No description provided for @masteryEssence.
  ///
  /// In vi, this message translates to:
  /// **'🧪 {n} Tinh chất'**
  String masteryEssence(int n);

  /// No description provided for @masteryHint.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm Tinh chất từ trò nhỏ, rồi nâng Bí quyết để tăng thu nhập của từng giai đoạn. Giữ nguyên khi Nhượng quyền.'**
  String get masteryHint;

  /// No description provided for @masteryBonus.
  ///
  /// In vi, this message translates to:
  /// **'+{pct}% thu nhập'**
  String masteryBonus(String pct);

  /// No description provided for @masteryBuy.
  ///
  /// In vi, this message translates to:
  /// **'Nâng · {cost} 🧪'**
  String masteryBuy(int cost);

  /// No description provided for @masteryMaxed.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa'**
  String get masteryMaxed;

  /// No description provided for @guildDungeonTitle.
  ///
  /// In vi, this message translates to:
  /// **'Phó bản Hội'**
  String get guildDungeonTitle;

  /// No description provided for @guildDungeonCardSub.
  ///
  /// In vi, this message translates to:
  /// **'Đã qua {cleared}/3 ải'**
  String guildDungeonCardSub(int cleared);

  /// No description provided for @guildDungeonStage.
  ///
  /// In vi, this message translates to:
  /// **'Ải {n}/3'**
  String guildDungeonStage(int n);

  /// No description provided for @guildDungeonBarTap.
  ///
  /// In vi, this message translates to:
  /// **'Chạm ly'**
  String get guildDungeonBarTap;

  /// No description provided for @guildDungeonBarOff.
  ///
  /// In vi, this message translates to:
  /// **'Gác đêm'**
  String get guildDungeonBarOff;

  /// No description provided for @guildDungeonBarRec.
  ///
  /// In vi, this message translates to:
  /// **'Công thức'**
  String get guildDungeonBarRec;

  /// No description provided for @guildDungeonRoleTap.
  ///
  /// In vi, this message translates to:
  /// **'Thợ chạm'**
  String get guildDungeonRoleTap;

  /// No description provided for @guildDungeonRoleOff.
  ///
  /// In vi, this message translates to:
  /// **'Người gác đêm'**
  String get guildDungeonRoleOff;

  /// No description provided for @guildDungeonRoleRec.
  ///
  /// In vi, this message translates to:
  /// **'Đầu bếp'**
  String get guildDungeonRoleRec;

  /// No description provided for @guildDungeonRoleHeader.
  ///
  /// In vi, this message translates to:
  /// **'Vai trò tuần này'**
  String get guildDungeonRoleHeader;

  /// No description provided for @guildDungeonRoleHint.
  ///
  /// In vi, this message translates to:
  /// **'Đóng góp đúng vai được ×1.5. Đổi vai được 1 lần trong tuần.'**
  String get guildDungeonRoleHint;

  /// No description provided for @guildDungeonRoleLockedNote.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã dùng lượt đổi vai tuần này.'**
  String get guildDungeonRoleLockedNote;

  /// No description provided for @guildDungeonNoRole.
  ///
  /// In vi, this message translates to:
  /// **'Chưa chọn vai — chọn một vai để được ×1.5.'**
  String get guildDungeonNoRole;

  /// No description provided for @guildDungeonHint.
  ///
  /// In vi, this message translates to:
  /// **'Cả ba thanh phải đầy mới qua ải; thanh nào dư không bù cho thanh khác.'**
  String get guildDungeonHint;

  /// No description provided for @guildDungeonHours.
  ///
  /// In vi, this message translates to:
  /// **'{n} giờ'**
  String guildDungeonHours(String n);

  /// No description provided for @guildDungeonCleared.
  ///
  /// In vi, this message translates to:
  /// **'Đã qua'**
  String get guildDungeonCleared;

  /// No description provided for @guildDungeonClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận · {coins} Xu Hội'**
  String guildDungeonClaim(int coins);

  /// No description provided for @guildDungeonClaimFinal.
  ///
  /// In vi, this message translates to:
  /// **'Nhận · {coins} Xu Hội + {gems} 💎 + rương'**
  String guildDungeonClaimFinal(int coins, int gems);

  /// No description provided for @guildDungeonClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận'**
  String get guildDungeonClaimed;

  /// No description provided for @guildDungeonNeedMin.
  ///
  /// In vi, this message translates to:
  /// **'Hãy đóng góp một ít (chạm, offline hoặc Công thức) để nhận thưởng.'**
  String get guildDungeonNeedMin;

  /// No description provided for @guildDungeonClaimedSnack.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng ải: +{coins} Xu Hội, +{gems} 💎'**
  String guildDungeonClaimedSnack(int coins, int gems);

  /// No description provided for @guildDungeonClaimedSnackChest.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng ải: +{coins} Xu Hội, +{gems} 💎, {item}'**
  String guildDungeonClaimedSnackChest(int coins, int gems, String item);

  /// No description provided for @guildDungeonBoard.
  ///
  /// In vi, this message translates to:
  /// **'Đóng góp của hội viên'**
  String get guildDungeonBoard;

  /// No description provided for @guildDungeonErrLocked.
  ///
  /// In vi, this message translates to:
  /// **'Hội chưa qua ải này.'**
  String get guildDungeonErrLocked;

  /// No description provided for @guildDungeonErrRoleLocked.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã đổi vai một lần trong tuần này rồi.'**
  String get guildDungeonErrRoleLocked;

  /// No description provided for @guildDungeonNudgeTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc trong chat'**
  String get guildDungeonNudgeTooltip;

  /// No description provided for @guildDungeonNudge.
  ///
  /// In vi, this message translates to:
  /// **'thanh {bar} còn thiếu, giúp một tay nhé!'**
  String guildDungeonNudge(String bar);

  /// No description provided for @refineTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Tinh luyện'**
  String get refineTooltip;

  /// No description provided for @refineButton.
  ///
  /// In vi, this message translates to:
  /// **'Tinh luyện'**
  String get refineButton;

  /// No description provided for @refineLevelLabel.
  ///
  /// In vi, this message translates to:
  /// **'Cấp {level}/{max}'**
  String refineLevelLabel(int level, int max);

  /// No description provided for @refinePoints.
  ///
  /// In vi, this message translates to:
  /// **'Điểm trong bộ trang bị: {from} → {to}'**
  String refinePoints(String from, String to);

  /// No description provided for @refineCostSpares.
  ///
  /// In vi, this message translates to:
  /// **'Bản dư của món này: {have}/{need}'**
  String refineCostSpares(int have, int need);

  /// No description provided for @refineCostEssence.
  ///
  /// In vi, this message translates to:
  /// **'🧪 Tinh chất: {have}/{need}'**
  String refineCostEssence(int have, int need);

  /// No description provided for @refineMaxed.
  ///
  /// In vi, this message translates to:
  /// **'Đã đạt cấp tối đa'**
  String get refineMaxed;

  /// No description provided for @refineDone.
  ///
  /// In vi, this message translates to:
  /// **'Đã tinh luyện lên cấp {level}'**
  String refineDone(int level);

  /// No description provided for @refineNote.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi cấp +25% điểm của món trong bộ trang bị, không nâng trần buff của họ. Cấp không chuyển theo khi bán hay đổi món.'**
  String get refineNote;

  /// No description provided for @refineErrSpares.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ bản dư của món này.'**
  String get refineErrSpares;

  /// No description provided for @refineErrEssence.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ Tinh chất.'**
  String get refineErrEssence;

  /// No description provided for @loadoutTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bộ trang bị'**
  String get loadoutTitle;

  /// No description provided for @loadoutHint.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi họ cho một buff: 🔥 chạm · ✨ thu nhập · 🌿 offline · 💎 giá nâng cấp. Mang nhiều món cùng họ để có combo.'**
  String get loadoutHint;

  /// No description provided for @loadoutEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có buff nào. Chạm một món trong bộ sưu tập để trang bị.'**
  String get loadoutEmpty;

  /// No description provided for @loadoutBuffTap.
  ///
  /// In vi, this message translates to:
  /// **'🔥 Chạm +{pct}%'**
  String loadoutBuffTap(String pct);

  /// No description provided for @loadoutBuffIncome.
  ///
  /// In vi, this message translates to:
  /// **'✨ Thu nhập +{pct}%'**
  String loadoutBuffIncome(String pct);

  /// No description provided for @loadoutBuffOffline.
  ///
  /// In vi, this message translates to:
  /// **'🌿 Offline +{pct}%'**
  String loadoutBuffOffline(String pct);

  /// No description provided for @loadoutBuffDiscount.
  ///
  /// In vi, this message translates to:
  /// **'💎 Giá nâng cấp −{pct}%'**
  String loadoutBuffDiscount(String pct);

  /// No description provided for @loadoutComboSuffix.
  ///
  /// In vi, this message translates to:
  /// **' · combo ×{mult}'**
  String loadoutComboSuffix(String mult);

  /// No description provided for @loadoutLockNote.
  ///
  /// In vi, this message translates to:
  /// **'🔒 Đang khoá đổi: còn {minutes} phút'**
  String loadoutLockNote(int minutes);

  /// No description provided for @loadoutLockedTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trang bị đang khoá'**
  String get loadoutLockedTitle;

  /// No description provided for @loadoutLockedBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn vừa đổi trang bị. Còn {minutes} phút nữa mới tháo/thay tiếp được (lấp ô trống thì được ngay). Mở khoá ngay?'**
  String loadoutLockedBody(int minutes);

  /// No description provided for @loadoutUnlockAd.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC để mở khoá'**
  String get loadoutUnlockAd;

  /// No description provided for @loadoutUnlockFree.
  ///
  /// In vi, this message translates to:
  /// **'Mở khoá'**
  String get loadoutUnlockFree;

  /// No description provided for @loadoutUnlockedToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã mở khoá — đổi trang bị thoải mái!'**
  String get loadoutUnlockedToast;

  /// No description provided for @loadoutRemoveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tháo {name}?'**
  String loadoutRemoveTitle(String name);

  /// No description provided for @loadoutRemoveBody.
  ///
  /// In vi, this message translates to:
  /// **'Sau khi tháo, bạn không tháo/thay món khác được trong {minutes} phút (lấp ô trống vẫn được).'**
  String loadoutRemoveBody(int minutes);

  /// No description provided for @loadoutRemoveConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Tháo'**
  String get loadoutRemoveConfirm;

  /// No description provided for @loadoutFamilyTap.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệt huyết · tăng giá trị chạm'**
  String get loadoutFamilyTap;

  /// No description provided for @loadoutFamilyIncome.
  ///
  /// In vi, this message translates to:
  /// **'Lấp lánh · tăng thu nhập tự động'**
  String get loadoutFamilyIncome;

  /// No description provided for @loadoutFamilyOffline.
  ///
  /// In vi, this message translates to:
  /// **'Yên bình · tăng thu nhập khi vắng mặt'**
  String get loadoutFamilyOffline;

  /// No description provided for @loadoutFamilyDiscount.
  ///
  /// In vi, this message translates to:
  /// **'Tinh tế · giảm giá nâng cấp'**
  String get loadoutFamilyDiscount;

  /// No description provided for @marketSellableHeader.
  ///
  /// In vi, this message translates to:
  /// **'Phụ kiện có thể đăng bán'**
  String get marketSellableHeader;

  /// No description provided for @marketEmptySellable.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có phụ kiện nào để đăng bán.'**
  String get marketEmptySellable;

  /// No description provided for @marketListedToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã đăng bán!'**
  String get marketListedToast;

  /// No description provided for @marketListButton.
  ///
  /// In vi, this message translates to:
  /// **'Đăng bán'**
  String get marketListButton;

  /// No description provided for @marketPriceLabel.
  ///
  /// In vi, this message translates to:
  /// **'Giá (Xu Chợ)'**
  String get marketPriceLabel;

  /// No description provided for @marketListFeeNote.
  ///
  /// In vi, this message translates to:
  /// **'Bạn sẽ nhận {proceeds} Xu Chợ sau khi trừ phí sàn 1% (−{fee})'**
  String marketListFeeNote(int proceeds, int fee);

  /// No description provided for @marketConvertButton.
  ///
  /// In vi, this message translates to:
  /// **'Đổi'**
  String get marketConvertButton;

  /// No description provided for @marketConvertTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đổi lấy Xu Chợ'**
  String get marketConvertTitle;

  /// No description provided for @marketConvertAmountLabel.
  ///
  /// In vi, this message translates to:
  /// **'Số Xu Chợ muốn đổi'**
  String get marketConvertAmountLabel;

  /// No description provided for @marketConvertCostGems.
  ///
  /// In vi, this message translates to:
  /// **'Tốn: {cost} 💎'**
  String marketConvertCostGems(String cost);

  /// No description provided for @marketConvertCostMoney.
  ///
  /// In vi, this message translates to:
  /// **'Tốn: {cost} 💰'**
  String marketConvertCostMoney(String cost);

  /// No description provided for @marketConvertSuccessToast.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi!'**
  String get marketConvertSuccessToast;

  /// No description provided for @marketConvertFailToast.
  ///
  /// In vi, this message translates to:
  /// **'Đổi thất bại — không đủ số dư hoặc lỗi mạng.'**
  String get marketConvertFailToast;

  /// No description provided for @storySpeedrunEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai hoàn thành cốt truyện — là bạn đây!'**
  String get storySpeedrunEmpty;

  /// No description provided for @arenaLeaderboardMenuTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng PK'**
  String get arenaLeaderboardMenuTitle;

  /// No description provided for @arenaLeaderboardTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảng xếp hạng PK'**
  String get arenaLeaderboardTitle;

  /// No description provided for @arenaLeaderboardNotPlayedYet.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa đấu trận nào — thắng 1 trận Đấu Trường để xuất hiện ở đây.'**
  String get arenaLeaderboardNotPlayedYet;

  /// No description provided for @arenaLeaderboardRecord.
  ///
  /// In vi, this message translates to:
  /// **'{wins} thắng - {losses} bại'**
  String arenaLeaderboardRecord(int wins, int losses);

  /// No description provided for @ascensionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ Nguyên'**
  String get ascensionTitle;

  /// No description provided for @ascensionOpen.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ Nguyên ⏳'**
  String get ascensionOpen;

  /// No description provided for @ascensionIntro.
  ///
  /// In vi, this message translates to:
  /// **'Đổi toàn bộ Sao và perk Kho Sao lấy ⏳ Điểm Kỷ Nguyên — perk vĩnh viễn mạnh hơn. Bạn sẽ chơi lại từ đầu.'**
  String get ascensionIntro;

  /// No description provided for @ascensionProgress.
  ///
  /// In vi, this message translates to:
  /// **'Tiến độ tới ngưỡng mở: {percent}%'**
  String ascensionProgress(int percent);

  /// No description provided for @ascensionPointsNow.
  ///
  /// In vi, this message translates to:
  /// **'Điểm đang có'**
  String get ascensionPointsNow;

  /// No description provided for @ascensionPointsGain.
  ///
  /// In vi, this message translates to:
  /// **'Nhận nếu Kỷ Nguyên hoá'**
  String get ascensionPointsGain;

  /// No description provided for @ascensionPointsValue.
  ///
  /// In vi, this message translates to:
  /// **'{points} ⏳'**
  String ascensionPointsValue(int points);

  /// No description provided for @ascensionWarning.
  ///
  /// In vi, this message translates to:
  /// **'⚠️ Reset Sao, mọi perk Kho Sao, Xu, cấp nâng cấp và giai đoạn. Giữ 💎, thành tựu, cốt truyện. Sao trên bảng xếp hạng về 0 (thứ hạng theo tổng thu nhập không đổi).'**
  String get ascensionWarning;

  /// No description provided for @ascensionConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ Nguyên hoá (+{points} ⏳)'**
  String ascensionConfirm(int points);

  /// No description provided for @ascensionNotEnough.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ điều kiện'**
  String get ascensionNotEnough;

  /// No description provided for @ascensionSuccess.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu Kỷ Nguyên mới! +{points} ⏳'**
  String ascensionSuccess(int points);

  /// No description provided for @ascensionShopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Perk Kỷ Nguyên ⏳'**
  String get ascensionShopTitle;

  /// No description provided for @ascensionShopSpendable.
  ///
  /// In vi, this message translates to:
  /// **'Còn {points} ⏳ để tiêu'**
  String ascensionShopSpendable(int points);

  /// No description provided for @ascensionCost.
  ///
  /// In vi, this message translates to:
  /// **'{cost} ⏳'**
  String ascensionCost(int cost);

  /// No description provided for @ascensionMaxed.
  ///
  /// In vi, this message translates to:
  /// **'Tối đa'**
  String get ascensionMaxed;

  /// No description provided for @ascensionIncomeName.
  ///
  /// In vi, this message translates to:
  /// **'Nguồn năng lượng'**
  String get ascensionIncomeName;

  /// No description provided for @ascensionIncomeDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}% thu nhập mỗi cấp'**
  String ascensionIncomeDesc(int percent);

  /// No description provided for @ascensionStarBonusName.
  ///
  /// In vi, this message translates to:
  /// **'Ngôi sao rực rỡ'**
  String get ascensionStarBonusName;

  /// No description provided for @ascensionStarBonusDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}% sức mạnh mỗi Sao, mỗi cấp'**
  String ascensionStarBonusDesc(int percent);

  /// No description provided for @ascensionStarGainName.
  ///
  /// In vi, this message translates to:
  /// **'Tinh tú dồi dào'**
  String get ascensionStarGainName;

  /// No description provided for @ascensionStarGainDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{percent}% tốc độ tích Sao, mỗi cấp'**
  String ascensionStarGainDesc(int percent);

  /// No description provided for @achAscend.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ Nguyên hoá lần đầu'**
  String get achAscend;

  /// No description provided for @dailyQuestsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ ngày'**
  String get dailyQuestsTitle;

  /// No description provided for @dailyQuestsChip.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ'**
  String get dailyQuestsChip;

  /// No description provided for @chHeader.
  ///
  /// In vi, this message translates to:
  /// **'🔥 Thử thách (khó — thưởng cao)'**
  String get chHeader;

  /// No description provided for @chCat.
  ///
  /// In vi, this message translates to:
  /// **'Bắt {n} mèo Mưa vàng'**
  String chCat(int n);

  /// No description provided for @chVip.
  ///
  /// In vi, this message translates to:
  /// **'Phục vụ {n} khách VIP'**
  String chVip(int n);

  /// No description provided for @chBonusLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xong cả 2 thử thách'**
  String get chBonusLabel;

  /// No description provided for @lbrTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng top tuần'**
  String get lbrTitle;

  /// No description provided for @lbrIntro.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi tuần, top 3 của mỗi bảng tích lũy (Thu nhập, Trân Châu Rơi, Sưu tập, VIP, Thợ pha chế, Pha theo đơn) nhận {first} / {second} / {third} 💎. Bảng được chốt vào đầu tuần (thứ Hai, giờ UTC); thưởng còn nhận được thêm một tuần.'**
  String lbrIntro(int first, int second, int third);

  /// No description provided for @lbrEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có thưởng — hãy leo lên top 3 các bảng xếp hạng!'**
  String get lbrEmpty;

  /// No description provided for @lbrRow.
  ///
  /// In vi, this message translates to:
  /// **'{board} · tuần {week}'**
  String lbrRow(String board, String week);

  /// No description provided for @lbrClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {n} 💎'**
  String lbrClaim(int n);

  /// No description provided for @lbrGot.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận {n} 💎 thưởng top tuần!'**
  String lbrGot(int n);

  /// No description provided for @lbrErrGone.
  ///
  /// In vi, this message translates to:
  /// **'Phần thưởng đã hết hạn hoặc không còn.'**
  String get lbrErrGone;

  /// No description provided for @lbrBoardIncome.
  ///
  /// In vi, this message translates to:
  /// **'Thu nhập'**
  String get lbrBoardIncome;

  /// No description provided for @lbrBoardPearls.
  ///
  /// In vi, this message translates to:
  /// **'Trân Châu Rơi'**
  String get lbrBoardPearls;

  /// No description provided for @lbrBoardCollection.
  ///
  /// In vi, this message translates to:
  /// **'Sưu tập'**
  String get lbrBoardCollection;

  /// No description provided for @lbrBoardVip.
  ///
  /// In vi, this message translates to:
  /// **'VIP'**
  String get lbrBoardVip;

  /// No description provided for @dailyQuestsBonusLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xong cả 3 nhiệm vụ'**
  String get dailyQuestsBonusLabel;

  /// No description provided for @dailyQuestsResetsIn.
  ///
  /// In vi, this message translates to:
  /// **'Đổi nhiệm vụ sau {time}'**
  String dailyQuestsResetsIn(Object time);

  /// No description provided for @dailyQuestClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận'**
  String get dailyQuestClaimed;

  /// No description provided for @dqTap.
  ///
  /// In vi, this message translates to:
  /// **'Chạm ly {n} lần'**
  String dqTap(int n);

  /// No description provided for @dqBuy.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp {n} lần'**
  String dqBuy(int n);

  /// No description provided for @dqEarn.
  ///
  /// In vi, this message translates to:
  /// **'Kiếm {amount} Xu'**
  String dqEarn(Object amount);

  /// No description provided for @dqCat.
  ///
  /// In vi, this message translates to:
  /// **'Bắt mèo Mưa vàng'**
  String get dqCat;

  /// No description provided for @dqVip.
  ///
  /// In vi, this message translates to:
  /// **'Phục vụ khách VIP'**
  String get dqVip;

  /// No description provided for @dqSpin.
  ///
  /// In vi, this message translates to:
  /// **'Quay vòng quay may mắn'**
  String get dqSpin;

  /// No description provided for @weeklyQuestsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ tuần'**
  String get weeklyQuestsTitle;

  /// No description provided for @weeklyQuestsOpen.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ tuần 🗓️'**
  String get weeklyQuestsOpen;

  /// No description provided for @wqPrestige.
  ///
  /// In vi, this message translates to:
  /// **'Nhượng quyền {n} lần'**
  String wqPrestige(int n);

  /// No description provided for @wqM3Win.
  ///
  /// In vi, this message translates to:
  /// **'Thắng {n} màn Trân Châu Rơi'**
  String wqM3Win(int n);

  /// No description provided for @wqTrade.
  ///
  /// In vi, this message translates to:
  /// **'Giao dịch {n} lần ở Chợ (đăng bán hoặc mua)'**
  String wqTrade(int n);

  /// No description provided for @wqDailyDone.
  ///
  /// In vi, this message translates to:
  /// **'Nhận thưởng {n} nhiệm vụ ngày'**
  String wqDailyDone(int n);

  /// No description provided for @wqSpin.
  ///
  /// In vi, this message translates to:
  /// **'Quay vòng quay {n} lần'**
  String wqSpin(int n);

  /// No description provided for @wqBuy.
  ///
  /// In vi, this message translates to:
  /// **'Mua nâng cấp {n} lần'**
  String wqBuy(int n);

  /// No description provided for @weeklyChestLabel.
  ///
  /// In vi, this message translates to:
  /// **'Rương tuần: xong cả 3 → +1 phụ kiện Hiếm trở lên'**
  String get weeklyChestLabel;

  /// No description provided for @monthlyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thử thách tháng'**
  String get monthlyTitle;

  /// No description provided for @mcTap.
  ///
  /// In vi, this message translates to:
  /// **'Chạm ly {target} lần'**
  String mcTap(int target);

  /// No description provided for @mcBuy.
  ///
  /// In vi, this message translates to:
  /// **'Nâng cấp {target} lần'**
  String mcBuy(int target);

  /// No description provided for @mcCollect.
  ///
  /// In vi, this message translates to:
  /// **'Sưu tập thêm {target} phụ kiện'**
  String mcCollect(int target);

  /// No description provided for @monthlyChestLabel.
  ///
  /// In vi, this message translates to:
  /// **'Rương tháng: xong cả 3 → +1 phụ kiện Sử thi trở lên'**
  String get monthlyChestLabel;

  /// No description provided for @weeklyResetsIn.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới sau {time}'**
  String weeklyResetsIn(String time);

  /// No description provided for @notifyOfflineFullTitle.
  ///
  /// In vi, this message translates to:
  /// **'Kho Xu đã đầy! 🧋'**
  String get notifyOfflineFullTitle;

  /// No description provided for @notifyOfflineFullBody.
  ///
  /// In vi, this message translates to:
  /// **'Quán ngừng tích Xu mất rồi — ghé nhận và mở ca mới nào.'**
  String get notifyOfflineFullBody;

  /// No description provided for @notifyDailyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ngày mới, việc mới 📋'**
  String get notifyDailyTitle;

  /// No description provided for @notifyDailyBody.
  ///
  /// In vi, this message translates to:
  /// **'Điểm danh, 1 lượt quay miễn phí và 3 nhiệm vụ hôm nay đang chờ bạn.'**
  String get notifyDailyBody;

  /// No description provided for @notifyD3Title.
  ///
  /// In vi, this message translates to:
  /// **'Quán vắng bạn 3 ngày rồi 🧋'**
  String get notifyD3Title;

  /// No description provided for @notifyD3Body.
  ///
  /// In vi, this message translates to:
  /// **'Kho Xu đã đầy từ lâu, đơn hàng vẫn đang chờ — ghé qua thu dọn nhé.'**
  String get notifyD3Body;

  /// No description provided for @notifyD3GiftBody.
  ///
  /// In vi, this message translates to:
  /// **'Quà chào mừng trở lại +{gems} 💎 đang chờ — ghé qua nhận và thu Xu nhé.'**
  String notifyD3GiftBody(int gems);

  /// No description provided for @notifyD7GiftBody.
  ///
  /// In vi, this message translates to:
  /// **'Quà chào mừng trở lại +{gems} 💎, Kỷ Nguyên và bao nhiêu thứ mới đang chờ bạn.'**
  String notifyD7GiftBody(int gems);

  /// No description provided for @notifyD7Title.
  ///
  /// In vi, this message translates to:
  /// **'Đã 1 tuần rồi đó! 🧋'**
  String get notifyD7Title;

  /// No description provided for @notifyD7Body.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ Nguyên, Trân Châu Rơi và bao nhiêu thứ mới đang chờ bạn quay lại.'**
  String get notifyD7Body;

  /// No description provided for @eventBannerLabel.
  ///
  /// In vi, this message translates to:
  /// **'🎉 Sự kiện: ×{mult} thu nhập! Còn {timeLeft}'**
  String eventBannerLabel(String mult, String timeLeft);

  /// No description provided for @navMatch3.
  ///
  /// In vi, this message translates to:
  /// **'Trò chơi'**
  String get navMatch3;

  /// No description provided for @m3Title.
  ///
  /// In vi, this message translates to:
  /// **'Trân Châu Rơi'**
  String get m3Title;

  /// No description provided for @m3Level.
  ///
  /// In vi, this message translates to:
  /// **'Màn {n}'**
  String m3Level(int n);

  /// No description provided for @m3Locked.
  ///
  /// In vi, this message translates to:
  /// **'Chưa mở'**
  String get m3Locked;

  /// No description provided for @m3MovesLeft.
  ///
  /// In vi, this message translates to:
  /// **'Còn {n} nước'**
  String m3MovesLeft(int n);

  /// No description provided for @m3Score.
  ///
  /// In vi, this message translates to:
  /// **'Điểm'**
  String get m3Score;

  /// No description provided for @m3Win.
  ///
  /// In vi, this message translates to:
  /// **'Qua màn!'**
  String get m3Win;

  /// No description provided for @m3Lose.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đạt mục tiêu'**
  String get m3Lose;

  /// No description provided for @m3Retry.
  ///
  /// In vi, this message translates to:
  /// **'Chơi lại'**
  String get m3Retry;

  /// No description provided for @m3Next.
  ///
  /// In vi, this message translates to:
  /// **'Màn sau'**
  String get m3Next;

  /// No description provided for @m3Back.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách màn'**
  String get m3Back;

  /// No description provided for @m3Reward.
  ///
  /// In vi, this message translates to:
  /// **'Thưởng'**
  String get m3Reward;

  /// No description provided for @m3NoReward.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận thưởng màn này rồi'**
  String get m3NoReward;

  /// No description provided for @m3LeaveTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thoát ván này?'**
  String get m3LeaveTitle;

  /// No description provided for @m3LeaveBody.
  ///
  /// In vi, this message translates to:
  /// **'Ván đang chơi được giữ cho tới khi bạn tắt app.'**
  String get m3LeaveBody;

  /// No description provided for @m3LeaveStay.
  ///
  /// In vi, this message translates to:
  /// **'Chơi tiếp'**
  String get m3LeaveStay;

  /// No description provided for @m3LeaveConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Thoát'**
  String get m3LeaveConfirm;

  /// No description provided for @accessoryHowToTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn sưu tầm'**
  String get accessoryHowToTitle;

  /// No description provided for @accessoryHowToButton.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn'**
  String get accessoryHowToButton;

  /// No description provided for @accessoryHtp1.
  ///
  /// In vi, this message translates to:
  /// **'🎯 Mục tiêu: sưu tập đủ các món. Món đang mang quanh cốc cho buff nhỏ theo họ (🔥 chạm · ✨ thu nhập · 🌿 offline · 💎 giá nâng cấp); mang nhiều món cùng họ để có combo. Tháo/thay có thời gian chờ — xem quảng cáo để mở khoá ngay. Khoe với bạn bè và lên bảng xếp hạng Sưu tập.'**
  String get accessoryHtp1;

  /// No description provided for @accessoryHtp2.
  ///
  /// In vi, this message translates to:
  /// **'🎁 Cách nhận: xong cả 3 nhiệm vụ ngày · qua màn mốc Trân Châu Rơi (10/30/60) · ô rương của vòng quay thường · mỗi lần Kỷ Nguyên hoá · mua Gói phụ kiện bằng 💎.'**
  String get accessoryHtp2;

  /// No description provided for @accessoryHtp3.
  ///
  /// In vi, this message translates to:
  /// **'🎰 Vòng quay phụ kiện: mỗi lượt xem 1 quảng cáo hoặc dùng 💎. Lượt xem quảng cáo có giới hạn mỗi ngày.'**
  String get accessoryHtp3;

  /// No description provided for @accessoryHtp4.
  ///
  /// In vi, this message translates to:
  /// **'✨ Độ hiếm: Thường → Hiếm → Sử thi → Huyền thoại. Cuối tuần và dịp lễ tăng tỉ lệ Sử thi/Huyền thoại; Gói Hiếm/Sử thi bảo đảm độ hiếm tối thiểu; dịp lễ có Gói Lễ Hội với món độc quyền.'**
  String get accessoryHtp4;

  /// No description provided for @accessoryHtp5.
  ///
  /// In vi, this message translates to:
  /// **'♻️ Rớt trùng món đã có: nhận {gems} 💎 và thêm 1 bản dư để đem bán ở Chợ.'**
  String accessoryHtp5(int gems);

  /// No description provided for @accessoryHtp6.
  ///
  /// In vi, this message translates to:
  /// **'🏬 Chợ: bán bản dư lấy Xu Chợ, mua món còn thiếu của người chơi khác (phí sàn 1%). Xu Chợ nạp bằng Xu hoặc 💎, không đổi ngược lại.'**
  String get accessoryHtp6;

  /// No description provided for @accessoryHtp7.
  ///
  /// In vi, this message translates to:
  /// **'🏅 Mốc sưu tập (10/25/40/50/80/100/120/140/160 món) tặng Xu Chợ. Thêm món muốn có vào danh sách để theo dõi, xếp hạng tính theo số món khác nhau.'**
  String get accessoryHtp7;

  /// No description provided for @accessoryHtp8.
  ///
  /// In vi, this message translates to:
  /// **'👆 Chạm một món đã có để trưng bày quanh cốc ở màn chính.'**
  String get accessoryHtp8;

  /// No description provided for @m3AdMoves.
  ///
  /// In vi, this message translates to:
  /// **'Xem QC: +{n} nước'**
  String m3AdMoves(int n);

  /// No description provided for @m3KeepPlaying.
  ///
  /// In vi, this message translates to:
  /// **'Chơi nốt'**
  String get m3KeepPlaying;

  /// No description provided for @m3Pause.
  ///
  /// In vi, this message translates to:
  /// **'Tạm nghỉ'**
  String get m3Pause;

  /// No description provided for @m3GoalReached.
  ///
  /// In vi, this message translates to:
  /// **'Đạt mục tiêu!'**
  String get m3GoalReached;

  /// No description provided for @m3NeedScore.
  ///
  /// In vi, this message translates to:
  /// **'Còn thiếu {n} điểm nữa là {star}★'**
  String m3NeedScore(String n, int star);

  /// No description provided for @m3NeedCollect.
  ///
  /// In vi, this message translates to:
  /// **'Còn thiếu {n} ô {icon} nữa là {star}★'**
  String m3NeedCollect(int n, String icon, int star);

  /// No description provided for @m3HowToTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chơi Trân Châu Rơi'**
  String get m3HowToTitle;

  /// No description provided for @m3HtpSwap.
  ///
  /// In vi, this message translates to:
  /// **'🔄 Đổi hai ô KỀ NHAU (chạm ô này rồi chạm ô kia, hoặc vuốt) để xếp 3 ô cùng loại trở lên. Nước không tạo được dãy thì không tính.'**
  String get m3HtpSwap;

  /// No description provided for @m3HtpGoal.
  ///
  /// In vi, this message translates to:
  /// **'🎯 Mỗi màn có một mục tiêu: đạt đủ điểm, hoặc thu thập đủ số ô của một loại. Mục tiêu hiện ngay trên thanh đầu màn.'**
  String get m3HtpGoal;

  /// No description provided for @m3HtpMoves.
  ///
  /// In vi, this message translates to:
  /// **'👣 Số nước có hạn. Hết nước là kết thúc màn, nên ưu tiên nước ăn được nhiều ô.'**
  String get m3HtpMoves;

  /// No description provided for @m3HtpChain.
  ///
  /// In vi, this message translates to:
  /// **'⛓️ Ô bị xoá làm các ô trên rơi xuống; nếu chúng lại tạo dãy mới thì nổ dây chuyền — bước sau ăn điểm gấp bội.'**
  String get m3HtpChain;

  /// No description provided for @m3HtpSpecial.
  ///
  /// In vi, this message translates to:
  /// **'💥 Xếp 4 ô tạo BOM CHÉO (nổ cả hàng và cột). Xếp từ 5 ô tạo BOM MÀU 🌈 (nổ sạch mọi ô cùng loại). Ghép chúng như ô thường để kích nổ.'**
  String get m3HtpSpecial;

  /// No description provided for @m3HtpStars.
  ///
  /// In vi, this message translates to:
  /// **'⭐ Ba ngôi sao trên thanh là ba mốc. Chạm mốc đầu là qua màn; muốn thêm sao thì bấm \"Chơi nốt\" để dùng nốt số nước còn lại.'**
  String get m3HtpStars;

  /// No description provided for @m3HtpReward.
  ///
  /// In vi, this message translates to:
  /// **'🎁 Thưởng chỉ trả LẦN ĐẦU đạt mỗi mốc sao. Chơi lại màn cũ để luyện thì không nhận thêm.'**
  String get m3HtpReward;

  /// No description provided for @m3LbTitle.
  ///
  /// In vi, this message translates to:
  /// **'BXH Trân Châu Rơi'**
  String get m3LbTitle;

  /// No description provided for @m3LbStars.
  ///
  /// In vi, this message translates to:
  /// **'{n} ⭐'**
  String m3LbStars(int n);

  /// No description provided for @m3LbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai lên bảng. Chơi vài màn là bạn đứng đầu!'**
  String get m3LbEmpty;

  /// No description provided for @m3LbNoStars.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có sao nào — qua một màn là được lên bảng.'**
  String get m3LbNoStars;

  /// No description provided for @m3LbLevels.
  ///
  /// In vi, this message translates to:
  /// **'{n} màn'**
  String m3LbLevels(int n);

  /// No description provided for @m3LbError.
  ///
  /// In vi, this message translates to:
  /// **'Không tải được bảng xếp hạng, thử lại sau nhé.'**
  String get m3LbError;

  /// No description provided for @eventBanner.
  ///
  /// In vi, this message translates to:
  /// **'🎉 Sự kiện {name}'**
  String eventBanner(String name);

  /// No description provided for @eventTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sự kiện {name}'**
  String eventTitle(String name);

  /// No description provided for @eventEndsIn.
  ///
  /// In vi, this message translates to:
  /// **'Kết thúc sau {time}'**
  String eventEndsIn(String time);

  /// No description provided for @eventPoints.
  ///
  /// In vi, this message translates to:
  /// **'Điểm sự kiện: {n}'**
  String eventPoints(int n);

  /// No description provided for @eventRedeemHint.
  ///
  /// In vi, this message translates to:
  /// **'Làm nhiệm vụ để lấy điểm, đổi món độc quyền miễn phí. Điểm không đủ đổi cả bộ — hãy chọn món bạn thích!'**
  String get eventRedeemHint;

  /// No description provided for @eventRedeemCost.
  ///
  /// In vi, this message translates to:
  /// **'{cost} điểm'**
  String eventRedeemCost(int cost);

  /// No description provided for @eventLbTitle.
  ///
  /// In vi, this message translates to:
  /// **'BXH Sự kiện'**
  String get eventLbTitle;

  /// No description provided for @eventLbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai lên bảng. Chạm vài cái là bạn đứng đầu!'**
  String get eventLbEmpty;

  /// No description provided for @eventLbNoScore.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa có điểm — chạm ly, bắt mèo, phục vụ VIP để lên bảng.'**
  String get eventLbNoScore;

  /// No description provided for @eventLbMyScore.
  ///
  /// In vi, this message translates to:
  /// **'Điểm của bạn: {n}'**
  String eventLbMyScore(int n);

  /// No description provided for @eventLbScore.
  ///
  /// In vi, this message translates to:
  /// **'{n} điểm'**
  String eventLbScore(int n);

  /// No description provided for @eventBuff.
  ///
  /// In vi, this message translates to:
  /// **'Doanh thu ×{mult} trong suốt sự kiện'**
  String eventBuff(String mult);

  /// No description provided for @guildTitle.
  ///
  /// In vi, this message translates to:
  /// **'Hội'**
  String get guildTitle;

  /// No description provided for @communityTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cộng đồng'**
  String get communityTitle;

  /// No description provided for @decorTitle.
  ///
  /// In vi, this message translates to:
  /// **'Trang trí quán'**
  String get decorTitle;

  /// No description provided for @decorHint.
  ///
  /// In vi, this message translates to:
  /// **'Chạm ô để đặt hoặc mua món. Mỗi món +0,5% thu nhập; 3 món cùng chủ đề +2%, đủ 5 món +6%.'**
  String get decorHint;

  /// No description provided for @decorBonus.
  ///
  /// In vi, this message translates to:
  /// **'thu nhập từ trang trí'**
  String get decorBonus;

  /// No description provided for @decorTheme0.
  ///
  /// In vi, this message translates to:
  /// **'Cổ điển'**
  String get decorTheme0;

  /// No description provided for @decorTheme1.
  ///
  /// In vi, this message translates to:
  /// **'Zen Nhật'**
  String get decorTheme1;

  /// No description provided for @decorTheme2.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệt đới'**
  String get decorTheme2;

  /// No description provided for @decorTheme3.
  ///
  /// In vi, this message translates to:
  /// **'Neon'**
  String get decorTheme3;

  /// No description provided for @decorSlotSign.
  ///
  /// In vi, this message translates to:
  /// **'Bảng hiệu'**
  String get decorSlotSign;

  /// No description provided for @decorSlotWall.
  ///
  /// In vi, this message translates to:
  /// **'Tranh tường'**
  String get decorSlotWall;

  /// No description provided for @decorSlotCounter.
  ///
  /// In vi, this message translates to:
  /// **'Quầy'**
  String get decorSlotCounter;

  /// No description provided for @decorSlotFloor.
  ///
  /// In vi, this message translates to:
  /// **'Sàn'**
  String get decorSlotFloor;

  /// No description provided for @decorPlace.
  ///
  /// In vi, this message translates to:
  /// **'Đặt'**
  String get decorPlace;

  /// No description provided for @decorRemove.
  ///
  /// In vi, this message translates to:
  /// **'Gỡ món'**
  String get decorRemove;

  /// No description provided for @vipPerksTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quyền lợi VIP'**
  String get vipPerksTitle;

  /// No description provided for @vipPerksOpen.
  ///
  /// In vi, this message translates to:
  /// **'Xem quyền lợi các cấp VIP'**
  String get vipPerksOpen;

  /// No description provided for @vipPerksNext.
  ///
  /// In vi, this message translates to:
  /// **'Còn {exp} EXP để lên {name}'**
  String vipPerksNext(String exp, String name);

  /// No description provided for @vipPerksMax.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã đạt cấp VIP cao nhất 👑'**
  String get vipPerksMax;

  /// No description provided for @vipPerksUnlocks.
  ///
  /// In vi, this message translates to:
  /// **'Mở khoá'**
  String get vipPerksUnlocks;

  /// No description provided for @vipPerksTitleTag.
  ///
  /// In vi, this message translates to:
  /// **'Danh hiệu ở bảng xếp hạng'**
  String get vipPerksTitleTag;

  /// No description provided for @statsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thống kê của tôi'**
  String get statsTitle;

  /// No description provided for @statsOpen.
  ///
  /// In vi, this message translates to:
  /// **'Thống kê & ảnh khoe'**
  String get statsOpen;

  /// No description provided for @statsDays.
  ///
  /// In vi, this message translates to:
  /// **'Ngày chơi'**
  String get statsDays;

  /// No description provided for @statsLifetime.
  ///
  /// In vi, this message translates to:
  /// **'Tổng Xu kiếm được'**
  String get statsLifetime;

  /// No description provided for @statsTaps.
  ///
  /// In vi, this message translates to:
  /// **'Lượt chạm'**
  String get statsTaps;

  /// No description provided for @statsBuys.
  ///
  /// In vi, this message translates to:
  /// **'Lượt nâng cấp'**
  String get statsBuys;

  /// No description provided for @statsAscensions.
  ///
  /// In vi, this message translates to:
  /// **'Số Kỷ Nguyên'**
  String get statsAscensions;

  /// No description provided for @statsChapter.
  ///
  /// In vi, this message translates to:
  /// **'Chương truyện'**
  String get statsChapter;

  /// No description provided for @statsItems.
  ///
  /// In vi, this message translates to:
  /// **'Phụ kiện sưu tập'**
  String get statsItems;

  /// No description provided for @statsVip.
  ///
  /// In vi, this message translates to:
  /// **'Cấp VIP'**
  String get statsVip;

  /// No description provided for @statsBestStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi ôn công thức dài nhất'**
  String get statsBestStreak;

  /// No description provided for @statsShareText.
  ///
  /// In vi, this message translates to:
  /// **'Mình đã chơi Boba Empire {days} ngày và kiếm tổng cộng {lifetime} Xu! 🧋'**
  String statsShareText(int days, String lifetime);

  /// No description provided for @legacyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Di sản'**
  String get legacyTitle;

  /// No description provided for @legacyLocked.
  ///
  /// In vi, this message translates to:
  /// **'Mở sau khi Kỷ Nguyên hoá lần thứ 4'**
  String get legacyLocked;

  /// No description provided for @legacyIncomeName.
  ///
  /// In vi, this message translates to:
  /// **'Di sản thu nhập'**
  String get legacyIncomeName;

  /// No description provided for @legacyIncomeDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{pct}% thu nhập mỗi cấp, không giới hạn thực tế'**
  String legacyIncomeDesc(int pct);

  /// No description provided for @legacyTapName.
  ///
  /// In vi, this message translates to:
  /// **'Di sản chạm'**
  String get legacyTapName;

  /// No description provided for @legacyTapDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{pct}% Xu mỗi lần chạm mỗi cấp'**
  String legacyTapDesc(int pct);

  /// No description provided for @deliveryTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thời tiết & Giao hàng'**
  String get deliveryTitle;

  /// No description provided for @weatherName0.
  ///
  /// In vi, this message translates to:
  /// **'Nắng nóng'**
  String get weatherName0;

  /// No description provided for @weatherName1.
  ///
  /// In vi, this message translates to:
  /// **'Trời mưa'**
  String get weatherName1;

  /// No description provided for @weatherName2.
  ///
  /// In vi, this message translates to:
  /// **'Trời lạnh'**
  String get weatherName2;

  /// No description provided for @weatherName3.
  ///
  /// In vi, this message translates to:
  /// **'Dịu mát'**
  String get weatherName3;

  /// No description provided for @weatherMenu0.
  ///
  /// In vi, this message translates to:
  /// **'Trà đá'**
  String get weatherMenu0;

  /// No description provided for @weatherMenu1.
  ///
  /// In vi, this message translates to:
  /// **'Trà nóng'**
  String get weatherMenu1;

  /// No description provided for @weatherMenu2.
  ///
  /// In vi, this message translates to:
  /// **'Sữa nóng'**
  String get weatherMenu2;

  /// No description provided for @weatherMenu3.
  ///
  /// In vi, this message translates to:
  /// **'Trà trái cây'**
  String get weatherMenu3;

  /// No description provided for @weatherHint.
  ///
  /// In vi, this message translates to:
  /// **'Chọn menu hợp thời tiết để nhận thưởng lớn hơn (mỗi khung 3 giờ chọn một lần).'**
  String get weatherHint;

  /// No description provided for @weatherChanges.
  ///
  /// In vi, this message translates to:
  /// **'Đổi sau {time}'**
  String weatherChanges(String time);

  /// No description provided for @weatherPicked.
  ///
  /// In vi, this message translates to:
  /// **'Đã chọn cho khung giờ này'**
  String get weatherPicked;

  /// No description provided for @weatherRight.
  ///
  /// In vi, this message translates to:
  /// **'Hợp thời tiết! +{xu} 🪙'**
  String weatherRight(String xu);

  /// No description provided for @weatherWrong.
  ///
  /// In vi, this message translates to:
  /// **'Vẫn bán được, +{xu} 🪙'**
  String weatherWrong(String xu);

  /// No description provided for @deliveryHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhận đơn giao hàng: cược Xu, giao xong sau vài giờ. Thành công thì nhận lại nhiều hơn, thất bại mất tiền cược.'**
  String get deliveryHint;

  /// No description provided for @deliveryTierHours.
  ///
  /// In vi, this message translates to:
  /// **'{hours} giờ'**
  String deliveryTierHours(int hours);

  /// No description provided for @deliveryStart.
  ///
  /// In vi, this message translates to:
  /// **'Nhận · cược {stake} 🪙'**
  String deliveryStart(String stake);

  /// No description provided for @deliveryRunning.
  ///
  /// In vi, this message translates to:
  /// **'Đang giao… còn {time}'**
  String deliveryRunning(String time);

  /// No description provided for @deliveryReady.
  ///
  /// In vi, this message translates to:
  /// **'Giao xong! Bấm để nhận kết quả'**
  String get deliveryReady;

  /// No description provided for @deliveryWin.
  ///
  /// In vi, this message translates to:
  /// **'Giao thành công! +{xu} 🪙'**
  String deliveryWin(String xu);

  /// No description provided for @deliveryLose.
  ///
  /// In vi, this message translates to:
  /// **'Giao thất bại, mất tiền cược'**
  String get deliveryLose;

  /// No description provided for @regularsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Khách quen'**
  String get regularsTitle;

  /// No description provided for @regularsIntro.
  ///
  /// In vi, this message translates to:
  /// **'Khách quen ghé quán mỗi ngày. Mời họ đúng món họ thích để thân thiết hơn — mỗi cấp tăng thu nhập và thưởng 💎.'**
  String get regularsIntro;

  /// No description provided for @regularsVisiting.
  ///
  /// In vi, this message translates to:
  /// **'Ghé hôm nay'**
  String get regularsVisiting;

  /// No description provided for @regularsServed.
  ///
  /// In vi, this message translates to:
  /// **'Đã phục vụ'**
  String get regularsServed;

  /// No description provided for @regularsWants.
  ///
  /// In vi, this message translates to:
  /// **'Thích: {drink}'**
  String regularsWants(String drink);

  /// No description provided for @regularsUnknown.
  ///
  /// In vi, this message translates to:
  /// **'Chưa biết món họ thích'**
  String get regularsUnknown;

  /// No description provided for @regularsGain.
  ///
  /// In vi, this message translates to:
  /// **'+{points} thân thiết'**
  String regularsGain(int points);

  /// No description provided for @regularsFav.
  ///
  /// In vi, this message translates to:
  /// **'Đúng món họ thích! ✨'**
  String get regularsFav;

  /// No description provided for @regularsLevelUp.
  ///
  /// In vi, this message translates to:
  /// **'Lên cấp {level}! 🎉'**
  String regularsLevelUp(int level);

  /// No description provided for @regularsPick.
  ///
  /// In vi, this message translates to:
  /// **'Chọn đồ uống cho {name} · {cost} 🪙'**
  String regularsPick(String cost, String name);

  /// No description provided for @regularsNoMoney.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ Xu'**
  String get regularsNoMoney;

  /// No description provided for @myShopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quán của tôi'**
  String get myShopTitle;

  /// No description provided for @weeklyEventsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Sự kiện tuần'**
  String get weeklyEventsTitle;

  /// No description provided for @auctionTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đấu giá cuối tuần'**
  String get auctionTitle;

  /// No description provided for @auctionIntro.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi tuần một món độc quyền. Đặt giá bằng 💎 từ thứ 6 đến hết Chủ nhật; ai cao nhất khi hết giờ nhận món. Bị vượt giá thì được hoàn 💎.'**
  String get auctionIntro;

  /// No description provided for @auctionClosed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa mở — quay lại từ thứ 6'**
  String get auctionClosed;

  /// No description provided for @auctionTop.
  ///
  /// In vi, this message translates to:
  /// **'Giá cao nhất: {bid} 💎'**
  String auctionTop(int bid);

  /// No description provided for @auctionNoBids.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ai đặt giá'**
  String get auctionNoBids;

  /// No description provided for @auctionLeadYou.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đang dẫn đầu'**
  String get auctionLeadYou;

  /// No description provided for @auctionLead.
  ///
  /// In vi, this message translates to:
  /// **'Dẫn đầu: {nick}'**
  String auctionLead(String nick);

  /// No description provided for @auctionBid.
  ///
  /// In vi, this message translates to:
  /// **'Đặt giá · {gems} 💎'**
  String auctionBid(int gems);

  /// No description provided for @auctionEnds.
  ///
  /// In vi, this message translates to:
  /// **'Hết giờ sau {time}'**
  String auctionEnds(String time);

  /// No description provided for @auctionLow.
  ///
  /// In vi, this message translates to:
  /// **'Giá phải cao hơn giá hiện tại'**
  String get auctionLow;

  /// No description provided for @auctionNeedGems.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ 💎'**
  String get auctionNeedGems;

  /// No description provided for @auctionError.
  ///
  /// In vi, this message translates to:
  /// **'Không đặt giá được, thử lại sau'**
  String get auctionError;

  /// No description provided for @petTitle.
  ///
  /// In vi, this message translates to:
  /// **'Linh vật'**
  String get petTitle;

  /// No description provided for @petIntro.
  ///
  /// In vi, this message translates to:
  /// **'Nhận nuôi linh vật để nó nhặt Xu giúp bạn. Quay lại thu Xu (tối đa 2 giờ).'**
  String get petIntro;

  /// No description provided for @petAdopt.
  ///
  /// In vi, this message translates to:
  /// **'Nhận nuôi · {gems} 💎'**
  String petAdopt(int gems);

  /// No description provided for @petCollect.
  ///
  /// In vi, this message translates to:
  /// **'Nhặt {xu} 🪙'**
  String petCollect(String xu);

  /// No description provided for @staffTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhân viên'**
  String get staffTitle;

  /// No description provided for @staffRole0.
  ///
  /// In vi, this message translates to:
  /// **'Barista (GĐ 1-3)'**
  String get staffRole0;

  /// No description provided for @staffRole1.
  ///
  /// In vi, this message translates to:
  /// **'Pha chế (GĐ 4-6)'**
  String get staffRole1;

  /// No description provided for @staffRole2.
  ///
  /// In vi, this message translates to:
  /// **'Thu ngân (GĐ 7-9)'**
  String get staffRole2;

  /// No description provided for @staffRole3.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý ca (GĐ 10-12)'**
  String get staffRole3;

  /// No description provided for @staffRole4.
  ///
  /// In vi, this message translates to:
  /// **'Giám sát (GĐ 13-15)'**
  String get staffRole4;

  /// No description provided for @staffRole5.
  ///
  /// In vi, this message translates to:
  /// **'Bếp trưởng (GĐ 16-18)'**
  String get staffRole5;

  /// No description provided for @staffDesc.
  ///
  /// In vi, this message translates to:
  /// **'Tăng +{pct}% thu nhập các nguồn thu phụ trách'**
  String staffDesc(int pct);

  /// No description provided for @staffHire.
  ///
  /// In vi, this message translates to:
  /// **'Thuê · {gems} 💎'**
  String staffHire(int gems);

  /// No description provided for @guildIntro.
  ///
  /// In vi, this message translates to:
  /// **'Lập hội hoặc vào hội để cùng hoàn thành mục tiêu tuần và nhận thưởng.'**
  String get guildIntro;

  /// No description provided for @guildCreate.
  ///
  /// In vi, this message translates to:
  /// **'Tạo hội'**
  String get guildCreate;

  /// No description provided for @guildJoin.
  ///
  /// In vi, this message translates to:
  /// **'Vào'**
  String get guildJoin;

  /// No description provided for @guildMembersCount.
  ///
  /// In vi, this message translates to:
  /// **'{n}/{max} thành viên'**
  String guildMembersCount(int n, int max);

  /// No description provided for @guildWeekTotal.
  ///
  /// In vi, this message translates to:
  /// **'Tuần này: {n} điểm'**
  String guildWeekTotal(int n);

  /// No description provided for @guildNameLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tên hội (3-20 ký tự)'**
  String get guildNameLabel;

  /// No description provided for @guildTagLabel.
  ///
  /// In vi, this message translates to:
  /// **'Tag (2-4 chữ/số)'**
  String get guildTagLabel;

  /// No description provided for @guildLeave.
  ///
  /// In vi, this message translates to:
  /// **'Rời hội'**
  String get guildLeave;

  /// No description provided for @guildLeaveConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Rời hội này? Điểm tuần của bạn sẽ không còn tính cho hội.'**
  String get guildLeaveConfirm;

  /// No description provided for @guildKick.
  ///
  /// In vi, this message translates to:
  /// **'Mời ra'**
  String get guildKick;

  /// No description provided for @guildKickConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Mời {name} ra khỏi hội?'**
  String guildKickConfirm(String name);

  /// No description provided for @guildReport.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo hội'**
  String get guildReport;

  /// No description provided for @guildReportSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi báo cáo, cảm ơn bạn.'**
  String get guildReportSent;

  /// No description provided for @guildGoalTitle.
  ///
  /// In vi, this message translates to:
  /// **'Mục tiêu tuần'**
  String get guildGoalTitle;

  /// No description provided for @guildClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận'**
  String get guildClaim;

  /// No description provided for @guildHowToTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cách kiếm điểm Hội'**
  String get guildHowToTitle;

  /// No description provided for @guildHowTo.
  ///
  /// In vi, this message translates to:
  /// **'⭐ Điểm Hội = hoạt động của BẠN trong tuần: chạm ly +1, bắt mèo +50, phục vụ khách VIP +50.\n🎯 Điểm của cả hội cộng lại để mở các mốc thưởng; điểm tuần reset thứ Hai 00:00 UTC.\n🎁 Cần đóng góp ≥{n} điểm cá nhân mới được nhận thưởng mốc.'**
  String guildHowTo(int n);

  /// No description provided for @guildNeedPoints.
  ///
  /// In vi, this message translates to:
  /// **'Cần đóng góp ≥{n} điểm để nhận'**
  String guildNeedPoints(int n);

  /// No description provided for @guildYourPoints.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đóng góp: {n} điểm'**
  String guildYourPoints(int n);

  /// No description provided for @guildOwner.
  ///
  /// In vi, this message translates to:
  /// **'Chủ hội'**
  String get guildOwner;

  /// No description provided for @guildEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có hội công khai nào. Hãy tạo hội đầu tiên!'**
  String get guildEmpty;

  /// No description provided for @guildErrNameTaken.
  ///
  /// In vi, this message translates to:
  /// **'Tên hội đã có người dùng.'**
  String get guildErrNameTaken;

  /// No description provided for @guildErrFull.
  ///
  /// In vi, this message translates to:
  /// **'Hội đã đủ thành viên.'**
  String get guildErrFull;

  /// No description provided for @guildExpandButton.
  ///
  /// In vi, this message translates to:
  /// **'Mở rộng lên {max} chỗ · {cost} 💎'**
  String guildExpandButton(int cost, int max);

  /// No description provided for @guildExpandConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Mở rộng hội lên {max} thành viên với {cost} 💎?'**
  String guildExpandConfirm(int cost, int max);

  /// No description provided for @guildExpandAction.
  ///
  /// In vi, this message translates to:
  /// **'Mở rộng'**
  String get guildExpandAction;

  /// No description provided for @guildExpandDone.
  ///
  /// In vi, this message translates to:
  /// **'Hội giờ chứa tối đa {max} thành viên!'**
  String guildExpandDone(int max);

  /// No description provided for @guildExpandMaxed.
  ///
  /// In vi, this message translates to:
  /// **'Hội đã ở sức chứa tối đa.'**
  String get guildExpandMaxed;

  /// No description provided for @guildErrAlready.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đang ở trong một hội rồi.'**
  String get guildErrAlready;

  /// No description provided for @guildErrInvalid.
  ///
  /// In vi, this message translates to:
  /// **'Tên hoặc tag không hợp lệ.'**
  String get guildErrInvalid;

  /// No description provided for @guildErrNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy hội (có thể hội đã đóng).'**
  String get guildErrNotFound;

  /// No description provided for @guildErrContribution.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần đóng góp thêm điểm trong tuần này.'**
  String get guildErrContribution;

  /// No description provided for @guildErrNetwork.
  ///
  /// In vi, this message translates to:
  /// **'Không kết nối được, thử lại sau nhé.'**
  String get guildErrNetwork;

  /// No description provided for @guildLbTitle.
  ///
  /// In vi, this message translates to:
  /// **'BXH Hội'**
  String get guildLbTitle;

  /// No description provided for @guildLbEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Tuần này chưa hội nào có điểm.'**
  String get guildLbEmpty;

  /// No description provided for @guildRewardGot.
  ///
  /// In vi, this message translates to:
  /// **'Nhận +{gems} 💎'**
  String guildRewardGot(int gems);

  /// No description provided for @guildRewardGotAccessory.
  ///
  /// In vi, this message translates to:
  /// **'Nhận +{gems} 💎 và {name}'**
  String guildRewardGotAccessory(int gems, String name);

  /// No description provided for @guildPoints.
  ///
  /// In vi, this message translates to:
  /// **'{n} điểm'**
  String guildPoints(int n);

  /// No description provided for @guildCreateCost.
  ///
  /// In vi, this message translates to:
  /// **'Phí tạo hội: {n} 💎'**
  String guildCreateCost(int n);

  /// No description provided for @guildErrGems.
  ///
  /// In vi, this message translates to:
  /// **'Cần {n} 💎 để tạo hội.'**
  String guildErrGems(int n);

  /// No description provided for @guildApprovalSwitch.
  ///
  /// In vi, this message translates to:
  /// **'Cần chủ hội duyệt khi xin vào'**
  String get guildApprovalSwitch;

  /// No description provided for @guildRequestJoin.
  ///
  /// In vi, this message translates to:
  /// **'Xin vào'**
  String get guildRequestJoin;

  /// No description provided for @guildRequestSent.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi yêu cầu, chờ chủ hội duyệt.'**
  String get guildRequestSent;

  /// No description provided for @guildRequestPending.
  ///
  /// In vi, this message translates to:
  /// **'Chờ duyệt'**
  String get guildRequestPending;

  /// No description provided for @guildRequestsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu vào hội ({n})'**
  String guildRequestsTitle(int n);

  /// No description provided for @guildAccept.
  ///
  /// In vi, this message translates to:
  /// **'Duyệt'**
  String get guildAccept;

  /// No description provided for @guildReject.
  ///
  /// In vi, this message translates to:
  /// **'Từ chối'**
  String get guildReject;

  /// No description provided for @guildErrApproval.
  ///
  /// In vi, this message translates to:
  /// **'Hội này cần chủ hội duyệt — hãy bấm \"Xin vào\".'**
  String get guildErrApproval;

  /// No description provided for @guildErrNicknameTaken.
  ///
  /// In vi, this message translates to:
  /// **'Trong hội này đã có người dùng tên đó, hãy chọn tên khác.'**
  String get guildErrNicknameTaken;

  /// No description provided for @guildErrRequestsFull.
  ///
  /// In vi, this message translates to:
  /// **'Hội đang có quá nhiều yêu cầu chờ duyệt.'**
  String get guildErrRequestsFull;

  /// No description provided for @cloudSaveConflictGems.
  ///
  /// In vi, this message translates to:
  /// **'💎 Máy này: {local} · Trên cloud: {cloud}'**
  String cloudSaveConflictGems(String local, String cloud);

  /// No description provided for @cloudRemindTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bảo vệ tiến độ của bạn'**
  String get cloudRemindTitle;

  /// No description provided for @cloudRemindBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa liên kết email. Nếu đổi máy hoặc cài lại game, tiến độ (Xu, 💎, phụ kiện, Xu Chợ) sẽ MẤT. Liên kết email chỉ mất 1 phút và miễn phí.'**
  String get cloudRemindBody;

  /// No description provided for @cloudRemindLink.
  ///
  /// In vi, this message translates to:
  /// **'Liên kết ngay'**
  String get cloudRemindLink;

  /// No description provided for @cloudRemindLater.
  ///
  /// In vi, this message translates to:
  /// **'Để sau'**
  String get cloudRemindLater;

  /// No description provided for @ftueTap.
  ///
  /// In vi, this message translates to:
  /// **'Chạm vào ly để pha trà và kiếm Xu!'**
  String get ftueTap;

  /// No description provided for @ftueBuy.
  ///
  /// In vi, this message translates to:
  /// **'Đủ Xu rồi! Mua nâng cấp đầu tiên để Xu tự chảy mỗi giây.'**
  String get ftueBuy;

  /// No description provided for @ftueExplain.
  ///
  /// In vi, this message translates to:
  /// **'Tuyệt! Giờ Xu tự tăng mỗi giây, kể cả khi bạn đóng app. Mua thêm nâng cấp để kiếm nhanh hơn, rồi gom đủ {cost} Xu để mở {stage}!'**
  String ftueExplain(String cost, String stage);

  /// No description provided for @ftueOk.
  ///
  /// In vi, this message translates to:
  /// **'Đã hiểu'**
  String get ftueOk;

  /// No description provided for @ftueSkip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get ftueSkip;

  /// No description provided for @accessoryGuildFlag.
  ///
  /// In vi, this message translates to:
  /// **'Cờ hội'**
  String get accessoryGuildFlag;

  /// No description provided for @accessoryGuildCastle.
  ///
  /// In vi, this message translates to:
  /// **'Lâu đài hội'**
  String get accessoryGuildCastle;

  /// No description provided for @accessoryGuildWolf.
  ///
  /// In vi, this message translates to:
  /// **'Sói hội'**
  String get accessoryGuildWolf;

  /// No description provided for @accessoryGuildDragon.
  ///
  /// In vi, this message translates to:
  /// **'Rồng hội'**
  String get accessoryGuildDragon;

  /// No description provided for @accessoryGuildFox.
  ///
  /// In vi, this message translates to:
  /// **'Cáo hội'**
  String get accessoryGuildFox;

  /// No description provided for @accessoryGuildTiger.
  ///
  /// In vi, this message translates to:
  /// **'Hổ hội'**
  String get accessoryGuildTiger;

  /// No description provided for @accessoryGuildShark.
  ///
  /// In vi, this message translates to:
  /// **'Cá mập hội'**
  String get accessoryGuildShark;

  /// No description provided for @accessoryGuildTrex.
  ///
  /// In vi, this message translates to:
  /// **'Khủng long hội'**
  String get accessoryGuildTrex;

  /// No description provided for @accessoryGuildBoar.
  ///
  /// In vi, this message translates to:
  /// **'Heo rừng hội'**
  String get accessoryGuildBoar;

  /// No description provided for @accessoryGuildBear.
  ///
  /// In vi, this message translates to:
  /// **'Gấu hội'**
  String get accessoryGuildBear;

  /// No description provided for @accessoryGuildScorpion.
  ///
  /// In vi, this message translates to:
  /// **'Bò cạp hội'**
  String get accessoryGuildScorpion;

  /// No description provided for @accessoryGuildMoai.
  ///
  /// In vi, this message translates to:
  /// **'Tượng đá hội'**
  String get accessoryGuildMoai;

  /// No description provided for @guildChatTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chat hội'**
  String get guildChatTitle;

  /// No description provided for @guildChatEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tin nào. Hãy là người nói câu đầu tiên!'**
  String get guildChatEmpty;

  /// No description provided for @guildChatHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhắn cho cả hội…'**
  String get guildChatHint;

  /// No description provided for @guildChatAttach.
  ///
  /// In vi, this message translates to:
  /// **'Gửi ảnh'**
  String get guildChatAttach;

  /// No description provided for @guildChatImageTooBig.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh quá lớn (tối đa 350KB sau khi nén), hãy chọn ảnh khác.'**
  String get guildChatImageTooBig;

  /// No description provided for @guildChatSend.
  ///
  /// In vi, this message translates to:
  /// **'Gửi'**
  String get guildChatSend;

  /// No description provided for @guildChatPinned.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo'**
  String get guildChatPinned;

  /// No description provided for @guildChatPin.
  ///
  /// In vi, this message translates to:
  /// **'Ghim'**
  String get guildChatPin;

  /// No description provided for @guildChatUnpin.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ ghim'**
  String get guildChatUnpin;

  /// No description provided for @guildChatDelete.
  ///
  /// In vi, this message translates to:
  /// **'Xoá tin'**
  String get guildChatDelete;

  /// No description provided for @guildChatReport.
  ///
  /// In vi, this message translates to:
  /// **'Báo cáo tin'**
  String get guildChatReport;

  /// No description provided for @guildChatReported.
  ///
  /// In vi, this message translates to:
  /// **'Đã báo cáo tin nhắn. Bạn sẽ không còn thấy tin này.'**
  String get guildChatReported;

  /// No description provided for @guildMembersHeader.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên'**
  String get guildMembersHeader;

  /// No description provided for @guildMemberSearchHint.
  ///
  /// In vi, this message translates to:
  /// **'Tìm thành viên'**
  String get guildMemberSearchHint;

  /// No description provided for @guildMemberNoMatch.
  ///
  /// In vi, this message translates to:
  /// **'Không có thành viên nào khớp.'**
  String get guildMemberNoMatch;

  /// No description provided for @guildRoleOwner.
  ///
  /// In vi, this message translates to:
  /// **'Chủ hội'**
  String get guildRoleOwner;

  /// No description provided for @guildRoleOfficer.
  ///
  /// In vi, this message translates to:
  /// **'Phó hội'**
  String get guildRoleOfficer;

  /// No description provided for @guildRoleMember.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên'**
  String get guildRoleMember;

  /// No description provided for @guildMemberMention.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc trong chat'**
  String get guildMemberMention;

  /// No description provided for @guildMemberProfile.
  ///
  /// In vi, this message translates to:
  /// **'Xem hồ sơ'**
  String get guildMemberProfile;

  /// No description provided for @guildQuestsSection.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ Hội'**
  String get guildQuestsSection;

  /// No description provided for @guildQuestsSectionHint.
  ///
  /// In vi, this message translates to:
  /// **'Làm mới mỗi thứ Hai 00:00 UTC · thưởng Xu Hội'**
  String get guildQuestsSectionHint;

  /// No description provided for @guildManage.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý'**
  String get guildManage;

  /// No description provided for @guildPromote.
  ///
  /// In vi, this message translates to:
  /// **'Bổ nhiệm phó hội'**
  String get guildPromote;

  /// No description provided for @guildDemote.
  ///
  /// In vi, this message translates to:
  /// **'Bãi nhiệm phó hội'**
  String get guildDemote;

  /// No description provided for @guildTransfer.
  ///
  /// In vi, this message translates to:
  /// **'Nhường chức chủ hội'**
  String get guildTransfer;

  /// No description provided for @guildTeamTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ chung tuần này'**
  String get guildTeamTitle;

  /// No description provided for @guildTeamProgress.
  ///
  /// In vi, this message translates to:
  /// **'{active} / {need} người đã đạt'**
  String guildTeamProgress(int active, int need);

  /// No description provided for @guildTeamHint.
  ///
  /// In vi, this message translates to:
  /// **'Một nửa hội (ít nhất 2 người) cùng đạt {n} điểm tuần thì ai đạt mức này đều nhận thưởng. Rủ nhau chơi nhé!'**
  String guildTeamHint(int n);

  /// No description provided for @guildTeamClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {n} Xu Hội'**
  String guildTeamClaim(int n);

  /// No description provided for @guildTeamGot.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận {n} Xu Hội từ nhiệm vụ chung!'**
  String guildTeamGot(int n);

  /// No description provided for @guildErrTeamNotReached.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ người trong hội đạt mức điểm.'**
  String get guildErrTeamNotReached;

  /// No description provided for @guildErrTeamLow.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần đạt ít nhất {n} điểm tuần để nhận thưởng.'**
  String guildErrTeamLow(int n);

  /// No description provided for @guildFundTitle.
  ///
  /// In vi, this message translates to:
  /// **'Quỹ hội tuần này'**
  String get guildFundTitle;

  /// No description provided for @guildFundMine.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã góp {n} 💎'**
  String guildFundMine(int n);

  /// No description provided for @guildFundClaim.
  ///
  /// In vi, this message translates to:
  /// **'Nhận {n} Xu Hội'**
  String guildFundClaim(int n);

  /// No description provided for @guildFundHint.
  ///
  /// In vi, this message translates to:
  /// **'Cả hội cùng nạp 💎 để đạt mục tiêu (tăng theo số thành viên). Mỗi người cần góp ít nhất {min} 💎 mới nhận được thưởng.'**
  String guildFundHint(int min);

  /// No description provided for @guildFundGot.
  ///
  /// In vi, this message translates to:
  /// **'Đã nhận {n} Xu Hội từ quỹ hội!'**
  String guildFundGot(int n);

  /// No description provided for @guildErrFundNotReached.
  ///
  /// In vi, this message translates to:
  /// **'Quỹ hội chưa đạt mục tiêu.'**
  String get guildErrFundNotReached;

  /// No description provided for @guildErrFundLow.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần góp ít nhất {n} 💎 vào quỹ để nhận thưởng.'**
  String guildErrFundLow(int n);

  /// No description provided for @guildFundProgress.
  ///
  /// In vi, this message translates to:
  /// **'{progress} / {target} 💎'**
  String guildFundProgress(int progress, int target);

  /// No description provided for @guildTransferConfirm.
  ///
  /// In vi, this message translates to:
  /// **'Nhường chức chủ hội cho {name}? Bạn sẽ trở thành thành viên thường.'**
  String guildTransferConfirm(String name);

  /// No description provided for @guildErrNotAllowed.
  ///
  /// In vi, this message translates to:
  /// **'Bạn không đủ quyền với người này.'**
  String get guildErrNotAllowed;

  /// No description provided for @guildErrOfficersFull.
  ///
  /// In vi, this message translates to:
  /// **'Hội đã đủ {n} phó hội.'**
  String guildErrOfficersFull(int n);

  /// No description provided for @guildActivityTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhật ký hội'**
  String get guildActivityTitle;

  /// No description provided for @guildActivityEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có hoạt động nào.'**
  String get guildActivityEmpty;

  /// No description provided for @guildEvJoined.
  ///
  /// In vi, this message translates to:
  /// **'{name} đã vào hội'**
  String guildEvJoined(String name);

  /// No description provided for @guildEvLeft.
  ///
  /// In vi, this message translates to:
  /// **'{name} đã rời hội'**
  String guildEvLeft(String name);

  /// No description provided for @guildEvKicked.
  ///
  /// In vi, this message translates to:
  /// **'{actor} đã mời {target} ra khỏi hội'**
  String guildEvKicked(String actor, String target);

  /// No description provided for @guildEvPromoted.
  ///
  /// In vi, this message translates to:
  /// **'{actor} đã bổ nhiệm {target} làm phó hội'**
  String guildEvPromoted(String actor, String target);

  /// No description provided for @guildEvDemoted.
  ///
  /// In vi, this message translates to:
  /// **'{actor} đã bãi nhiệm phó hội {target}'**
  String guildEvDemoted(String actor, String target);

  /// No description provided for @guildEvTransferred.
  ///
  /// In vi, this message translates to:
  /// **'{actor} đã nhường chức chủ hội cho {target}'**
  String guildEvTransferred(String actor, String target);

  /// No description provided for @guildErrChatRate.
  ///
  /// In vi, this message translates to:
  /// **'Bạn gửi quá nhanh, chờ vài giây nhé.'**
  String get guildErrChatRate;

  /// No description provided for @guildErrTextBlocked.
  ///
  /// In vi, this message translates to:
  /// **'Tin nhắn chứa từ không được phép.'**
  String get guildErrTextBlocked;

  /// No description provided for @guildErrDailyLimit.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn đã nạp tối đa {n} 💎.'**
  String guildErrDailyLimit(int n);

  /// No description provided for @guildErrCoins.
  ///
  /// In vi, this message translates to:
  /// **'Không đủ Xu Hội.'**
  String get guildErrCoins;

  /// No description provided for @guildErrOwned.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã có vật phẩm này.'**
  String get guildErrOwned;

  /// No description provided for @guildErrBuffMaxed.
  ///
  /// In vi, this message translates to:
  /// **'Buff của hội đã đạt mức tối đa, hãy chờ bớt.'**
  String get guildErrBuffMaxed;

  /// No description provided for @guildErrClaimed.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã nhận phần thưởng này rồi.'**
  String get guildErrClaimed;

  /// No description provided for @guildErrInvalidInput.
  ///
  /// In vi, this message translates to:
  /// **'Thao tác không hợp lệ.'**
  String get guildErrInvalidInput;

  /// No description provided for @guildShopButton.
  ///
  /// In vi, this message translates to:
  /// **'Cửa hàng hội'**
  String get guildShopButton;

  /// No description provided for @guildShopTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cửa hàng hội'**
  String get guildShopTitle;

  /// No description provided for @guildCoinsLabel.
  ///
  /// In vi, this message translates to:
  /// **'Xu Hội: {n}'**
  String guildCoinsLabel(int n);

  /// No description provided for @guildDonateTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nạp 💎 lấy Xu Hội'**
  String get guildDonateTitle;

  /// No description provided for @guildDonateHint.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay: {used}/{cap} 💎 · 1 💎 = 1 Xu Hội'**
  String guildDonateHint(int used, int cap);

  /// No description provided for @guildDonateGems.
  ///
  /// In vi, this message translates to:
  /// **'{n} 💎'**
  String guildDonateGems(int n);

  /// No description provided for @guildDonated.
  ///
  /// In vi, this message translates to:
  /// **'Đã nạp, nhận +{n} Xu Hội'**
  String guildDonated(int n);

  /// No description provided for @guildQuestsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhiệm vụ hội tuần này'**
  String get guildQuestsTitle;

  /// No description provided for @guildQuestProgress.
  ///
  /// In vi, this message translates to:
  /// **'Đóng góp {need} điểm trong tuần ({have}/{need})'**
  String guildQuestProgress(int have, int need);

  /// No description provided for @guildQuestReward.
  ///
  /// In vi, this message translates to:
  /// **'+{n} Xu Hội'**
  String guildQuestReward(int n);

  /// No description provided for @guildQuestGot.
  ///
  /// In vi, this message translates to:
  /// **'Nhận +{n} Xu Hội'**
  String guildQuestGot(int n);

  /// No description provided for @guildItemsTitle.
  ///
  /// In vi, this message translates to:
  /// **'Phụ kiện độc quyền của hội'**
  String get guildItemsTitle;

  /// No description provided for @guildItemPrice.
  ///
  /// In vi, this message translates to:
  /// **'{n} Xu'**
  String guildItemPrice(int n);

  /// No description provided for @guildItemOwned.
  ///
  /// In vi, this message translates to:
  /// **'Đã có'**
  String get guildItemOwned;

  /// No description provided for @guildItemBought.
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi! Phụ kiện nằm trong Kho.'**
  String get guildItemBought;

  /// No description provided for @guildBuffTitle.
  ///
  /// In vi, this message translates to:
  /// **'Buff thu nhập cả hội'**
  String get guildBuffTitle;

  /// No description provided for @guildBuffDesc.
  ///
  /// In vi, this message translates to:
  /// **'+{pct}% Xu trong {hours} giờ cho mọi thành viên (không áp khi offline)'**
  String guildBuffDesc(int pct, int hours);

  /// No description provided for @guildBuffLeft.
  ///
  /// In vi, this message translates to:
  /// **'Còn {time}'**
  String guildBuffLeft(String time);

  /// No description provided for @guildBuffBought.
  ///
  /// In vi, this message translates to:
  /// **'Đã kích hoạt buff cho cả hội!'**
  String get guildBuffBought;

  /// No description provided for @guildStreakLine.
  ///
  /// In vi, this message translates to:
  /// **'🔥 {n} tuần liên tiếp đủ 3 mốc'**
  String guildStreakLine(int n);

  /// No description provided for @guildBuffLine.
  ///
  /// In vi, this message translates to:
  /// **'⚡ Buff hội +{pct}% · còn {time}'**
  String guildBuffLine(int pct, String time);

  /// No description provided for @guildLbTabTotal.
  ///
  /// In vi, this message translates to:
  /// **'Tổng'**
  String get guildLbTabTotal;

  /// No description provided for @guildLbTabAvg.
  ///
  /// In vi, this message translates to:
  /// **'Trung bình'**
  String get guildLbTabAvg;

  /// No description provided for @guildLbTabStreak.
  ///
  /// In vi, this message translates to:
  /// **'Chuỗi'**
  String get guildLbTabStreak;

  /// No description provided for @guildLbAvgNote.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ tính hội từ {n} thành viên trở lên'**
  String guildLbAvgNote(int n);

  /// No description provided for @guildAvgPerMember.
  ///
  /// In vi, this message translates to:
  /// **'{n}/người'**
  String guildAvgPerMember(int n);

  /// No description provided for @guildStreakWeeks.
  ///
  /// In vi, this message translates to:
  /// **'{n} tuần'**
  String guildStreakWeeks(int n);

  /// No description provided for @guildLbStreakNote.
  ///
  /// In vi, this message translates to:
  /// **'Số tuần liên tiếp cả hội đạt đủ 3 mốc'**
  String get guildLbStreakNote;

  /// No description provided for @guildLbStreakEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa hội nào có chuỗi tuần.'**
  String get guildLbStreakEmpty;

  /// No description provided for @guildLbAvgEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa hội nào đủ điều kiện xếp hạng trung bình.'**
  String get guildLbAvgEmpty;

  /// No description provided for @recipeOrderOrders.
  ///
  /// In vi, this message translates to:
  /// **'Pha theo đơn'**
  String get recipeOrderOrders;

  /// No description provided for @recipeOrderAsk.
  ///
  /// In vi, this message translates to:
  /// **'Khách gọi: {drink}'**
  String recipeOrderAsk(String drink);

  /// No description provided for @recipeOrderGuideFull.
  ///
  /// In vi, this message translates to:
  /// **'Công thức mẫu'**
  String get recipeOrderGuideFull;

  /// No description provided for @recipeOrderGuideNames.
  ///
  /// In vi, this message translates to:
  /// **'Nguyên liệu cần dùng (tự nhớ lượng)'**
  String get recipeOrderGuideNames;

  /// No description provided for @recipeOrderGuideCount.
  ///
  /// In vi, this message translates to:
  /// **'Món này có {n} nguyên liệu — tự nhớ nhé!'**
  String recipeOrderGuideCount(int n);

  /// No description provided for @recipeOrderGuideNone.
  ///
  /// In vi, this message translates to:
  /// **'Không gợi ý — pha theo trí nhớ!'**
  String get recipeOrderGuideNone;

  /// No description provided for @recipeOrderTray.
  ///
  /// In vi, this message translates to:
  /// **'Khay nguyên liệu — kéo vào ly hoặc chạm để chọn'**
  String get recipeOrderTray;

  /// No description provided for @recipeOrderCupEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Ly còn trống'**
  String get recipeOrderCupEmpty;

  /// No description provided for @recipeOrderSetAmount.
  ///
  /// In vi, this message translates to:
  /// **'Lượng {name}'**
  String recipeOrderSetAmount(String name);

  /// No description provided for @recipeOrderPour.
  ///
  /// In vi, this message translates to:
  /// **'Cho vào ly'**
  String get recipeOrderPour;

  /// No description provided for @recipeOrderRemove.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ ra'**
  String get recipeOrderRemove;

  /// No description provided for @recipeOrderPreparing.
  ///
  /// In vi, this message translates to:
  /// **'Đang pha…'**
  String get recipeOrderPreparing;

  /// No description provided for @recipeOrderSending.
  ///
  /// In vi, this message translates to:
  /// **'Đang gửi…'**
  String get recipeOrderSending;

  /// No description provided for @recipeOrderConfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Đã xác nhận'**
  String get recipeOrderConfirmed;

  /// No description provided for @recipeOrderUnconfirmed.
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác nhận'**
  String get recipeOrderUnconfirmed;

  /// No description provided for @recipeOrderServe.
  ///
  /// In vi, this message translates to:
  /// **'Phục vụ'**
  String get recipeOrderServe;

  /// No description provided for @recipeOrderPerfect.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn hảo! Đúng từng lượng'**
  String get recipeOrderPerfect;

  /// No description provided for @recipeOrderGood.
  ///
  /// In vi, this message translates to:
  /// **'Đạt — còn lệch chút lượng'**
  String get recipeOrderGood;

  /// No description provided for @recipeOrderFail.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đúng món'**
  String get recipeOrderFail;

  /// No description provided for @recipeOrderMissing.
  ///
  /// In vi, this message translates to:
  /// **'Thiếu {name} ({amount})'**
  String recipeOrderMissing(String amount, String name);

  /// No description provided for @recipeOrderExtra.
  ///
  /// In vi, this message translates to:
  /// **'Thừa {name} — không có trong công thức'**
  String recipeOrderExtra(String name);

  /// No description provided for @recipeOrderOff.
  ///
  /// In vi, this message translates to:
  /// **'{name}: bạn cho {mine}, đúng là {right}'**
  String recipeOrderOff(String mine, String name, String right);

  /// No description provided for @recipeOrderHint.
  ///
  /// In vi, this message translates to:
  /// **'Gợi ý: chạm nguyên liệu đã cho để sửa lượng'**
  String get recipeOrderHint;

  /// No description provided for @rlbTabQuiz.
  ///
  /// In vi, this message translates to:
  /// **'Trắc nghiệm'**
  String get rlbTabQuiz;

  /// No description provided for @rlbOrderEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có ai trên bảng. Hãy là người đầu tiên pha hoàn hảo một món không cần công thức mẫu!'**
  String get rlbOrderEmpty;

  /// No description provided for @rlbNoPerfect.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa pha hoàn hảo món nào (không nhìn công thức mẫu) nên chưa có tên trên bảng.'**
  String get rlbNoPerfect;

  /// No description provided for @rlbPerfect.
  ///
  /// In vi, this message translates to:
  /// **'Hoàn hảo {n} món'**
  String rlbPerfect(int n);

  /// No description provided for @recipeOrderHold.
  ///
  /// In vi, this message translates to:
  /// **'Giữ để rót'**
  String get recipeOrderHold;

  /// No description provided for @recipeOrderPourAgain.
  ///
  /// In vi, this message translates to:
  /// **'Rót lại'**
  String get recipeOrderPourAgain;

  /// No description provided for @recipeOrderCombo.
  ///
  /// In vi, this message translates to:
  /// **'🔥 Combo ×{n}'**
  String recipeOrderCombo(int n);

  /// No description provided for @recipeOrderComboTip.
  ///
  /// In vi, this message translates to:
  /// **'Combo ×{combo}: tip +{cash} Xu!'**
  String recipeOrderComboTip(String cash, int combo);

  /// No description provided for @rlbTabDaily.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get rlbTabDaily;

  /// No description provided for @rlbDailyEmpty.
  ///
  /// In vi, this message translates to:
  /// **'Chưa ai nộp điểm hôm nay. Làm thử thách để lên bảng đầu tiên!'**
  String get rlbDailyEmpty;

  /// No description provided for @rlbNoDaily.
  ///
  /// In vi, this message translates to:
  /// **'Làm Thử thách hôm nay để có tên trên bảng.'**
  String get rlbNoDaily;

  /// No description provided for @rlbDailyScore.
  ///
  /// In vi, this message translates to:
  /// **'{n} điểm'**
  String rlbDailyScore(Object n);

  /// No description provided for @recipeDailyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thử thách hôm nay'**
  String get recipeDailyTitle;

  /// No description provided for @recipeDailyOpen.
  ///
  /// In vi, this message translates to:
  /// **'3 đơn khó, không gợi ý — mỗi ngày một lần'**
  String get recipeDailyOpen;

  /// No description provided for @recipeDailyDone.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay bạn được {score}/300 điểm'**
  String recipeDailyDone(Object score);

  /// No description provided for @recipeDailyOrderScore.
  ///
  /// In vi, this message translates to:
  /// **'Điểm đơn này: {n}/100'**
  String recipeDailyOrderScore(Object n);

  /// No description provided for @recipeDailyTotal.
  ///
  /// In vi, this message translates to:
  /// **'{n}/300 điểm'**
  String recipeDailyTotal(Object n);

  /// No description provided for @recipeDailyAlready.
  ///
  /// In vi, this message translates to:
  /// **'Bạn đã làm thử thách hôm nay. Mai quay lại nhé — đề mới mỗi ngày!'**
  String get recipeDailyAlready;

  /// No description provided for @recipeDailyBoard.
  ///
  /// In vi, this message translates to:
  /// **'Xem bảng hôm nay'**
  String get recipeDailyBoard;

  /// No description provided for @recipeDailyIntro.
  ///
  /// In vi, this message translates to:
  /// **'Đề giống nhau cho mọi người, không gợi ý, lượng phải đúng từng mức. Chỉ làm được một lần mỗi ngày.'**
  String get recipeDailyIntro;

  /// No description provided for @recipeOrderRush.
  ///
  /// In vi, this message translates to:
  /// **'Giờ cao điểm'**
  String get recipeOrderRush;

  /// No description provided for @recipeOrderRushSub.
  ///
  /// In vi, this message translates to:
  /// **'Khách chỉ chờ một lúc: giao kịp giờ và hoàn hảo thì có tip thêm. Hết giờ, ly pha dở bị chấm luôn.'**
  String get recipeOrderRushSub;

  /// No description provided for @recipeOrderTimeUp.
  ///
  /// In vi, this message translates to:
  /// **'⏰ Hết giờ! Khách bỏ đi, ly bị chấm như đang có.'**
  String get recipeOrderTimeUp;

  /// No description provided for @recipeOrderRushTip.
  ///
  /// In vi, this message translates to:
  /// **'⏱ Giao kịp giờ! Tip +{cash} Xu!'**
  String recipeOrderRushTip(String cash);

  /// No description provided for @recipeOrderFestival.
  ///
  /// In vi, this message translates to:
  /// **'Đơn lễ hội: {name}'**
  String recipeOrderFestival(String name);

  /// No description provided for @recipeOrderFestivalTip.
  ///
  /// In vi, this message translates to:
  /// **'🎁 Đơn lễ hội hoàn hảo! Tip +{cash} Xu!'**
  String recipeOrderFestivalTip(String cash);

  /// No description provided for @recipeOrderShare.
  ///
  /// In vi, this message translates to:
  /// **'Khoe ly này'**
  String get recipeOrderShare;

  /// No description provided for @cupShareTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ly hoàn hảo'**
  String get cupShareTitle;

  /// No description provided for @cupSharePerfect.
  ///
  /// In vi, this message translates to:
  /// **'Pha hoàn hảo!'**
  String get cupSharePerfect;

  /// No description provided for @cupShareText.
  ///
  /// In vi, this message translates to:
  /// **'Mình vừa pha hoàn hảo {name} trong Boba Empire! 🧋'**
  String cupShareText(String name);

  /// No description provided for @recipeCounterNext.
  ///
  /// In vi, this message translates to:
  /// **'Thạo {count} món để mở thêm 1 chỗ trưng bày'**
  String recipeCounterNext(int count);

  /// No description provided for @lbrBoardOrders.
  ///
  /// In vi, this message translates to:
  /// **'Pha theo đơn'**
  String get lbrBoardOrders;

  /// No description provided for @storySpeedrunTabExt3.
  ///
  /// In vi, this message translates to:
  /// **'Hồi 4'**
  String get storySpeedrunTabExt3;

  /// No description provided for @storySpeedrunExt3NotCompletedYet.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa hoàn thành Hồi 4 — hoàn thành Chương 46 để được xếp hạng.'**
  String get storySpeedrunExt3NotCompletedYet;

  /// No description provided for @storyCondRecipes.
  ///
  /// In vi, this message translates to:
  /// **'Thạo {n} món ở {game}'**
  String storyCondRecipes(int n, String game);

  /// No description provided for @storyCondOrders.
  ///
  /// In vi, this message translates to:
  /// **'Pha hoàn hảo {n} món ở {game}'**
  String storyCondOrders(int n, String game);

  /// No description provided for @storyCondDaily.
  ///
  /// In vi, this message translates to:
  /// **'Làm {game} trong {n} ngày'**
  String storyCondDaily(int n, String game);

  /// No description provided for @lbrBoardDaily.
  ///
  /// In vi, this message translates to:
  /// **'Thử thách ngày'**
  String get lbrBoardDaily;

  /// No description provided for @lbrBoardArena.
  ///
  /// In vi, this message translates to:
  /// **'Giải đấu Đấu Trường'**
  String get lbrBoardArena;

  /// No description provided for @lbrDailyNote.
  ///
  /// In vi, this message translates to:
  /// **'Thử thách ngày: top 10 theo TỔNG điểm cả tuần trước cũng có thưởng — hạng 1-3 như trên, hạng 4-10 nhận {rest} 💎.'**
  String lbrDailyNote(int rest);

  /// No description provided for @rlbDailyWeeklyHint.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi tuần, top 10 theo tổng điểm Thử thách ngày của cả tuần nhận 💎 (chốt vào đầu tuần sau, giờ UTC).'**
  String get rlbDailyWeeklyHint;

  /// No description provided for @howToTooltip.
  ///
  /// In vi, this message translates to:
  /// **'Cách chơi'**
  String get howToTooltip;

  /// No description provided for @howToRecipesTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cách chơi: Công thức pha chế'**
  String get howToRecipesTitle;

  /// No description provided for @howToRecipes1.
  ///
  /// In vi, this message translates to:
  /// **'Học công thức bằng cách ÔN CÁCH QUÃNG: mỗi ngày game gọi những món đến hạn ôn, bạn trả lời vài câu hỏi.'**
  String get howToRecipes1;

  /// No description provided for @howToRecipes2.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi món có 4 bậc: Mới → Quen → Thuộc → Thạo. Đúng thì lên bậc và hẹn ôn lại sau {a} / {b} / {c} ngày; sai thì hạ một bậc và ôn lại ngay.'**
  String howToRecipes2(int a, int b, int c);

  /// No description provided for @howToRecipes3.
  ///
  /// In vi, this message translates to:
  /// **'Câu hỏi khó dần theo bậc: bậc Mới điền nguyên liệu còn thiếu, bậc Quen đoán lượng, bậc Thuộc/Thạo chọn công thức đầy đủ đúng.'**
  String get howToRecipes3;

  /// No description provided for @howToRecipes4.
  ///
  /// In vi, this message translates to:
  /// **'Ôn món chưa tới hạn chỉ để luyện tập: không tính bậc và không có thưởng. Có thể xem quảng cáo để nhận gợi ý (câu đó không tính bậc).'**
  String get howToRecipes4;

  /// No description provided for @howToRecipes5.
  ///
  /// In vi, this message translates to:
  /// **'Lần đầu đạt mỗi bậc nhận Xu; lần đầu đạt Thạo nhận thêm 💎. Đạt các mốc số món Thạo (5, 10, 20…) nhận rương phụ kiện.'**
  String get howToRecipes5;

  /// No description provided for @howToRecipes6.
  ///
  /// In vi, this message translates to:
  /// **'Ôn mỗi ngày để giữ 🔥 chuỗi ôn và nhận 💎 ở các mốc 3 / 7 / 14 / 30 ngày; lỡ đứt chuỗi có thể cứu bằng 💎. Thuộc {n} món của một nhóm thì mở nhóm công thức kế tiếp.'**
  String howToRecipes6(int n);

  /// No description provided for @howToOrdersTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cách chơi: Pha theo đơn'**
  String get howToOrdersTitle;

  /// No description provided for @howToOrders1.
  ///
  /// In vi, this message translates to:
  /// **'Khách gọi một món: kéo (hoặc chạm) nguyên liệu từ khay vào ly rồi chọn lượng.'**
  String get howToOrders1;

  /// No description provided for @howToOrders2.
  ///
  /// In vi, this message translates to:
  /// **'Ở bảng chọn lượng, chạm lên thước hoặc GIỮ nút rót để lượng tăng dần; bậc thấp có vạch chia gợi ý.'**
  String get howToOrders2;

  /// No description provided for @howToOrders3.
  ///
  /// In vi, this message translates to:
  /// **'Bấm Phục vụ: ly được đậy nắp, lắc rồi chấm từng nguyên liệu — đúng lượng, lệch 1 mức, sai lượng, thiếu hoặc thừa.'**
  String get howToOrders3;

  /// No description provided for @howToOrders4.
  ///
  /// In vi, this message translates to:
  /// **'Món càng thuộc càng ít gợi ý: bậc Mới có công thức mẫu và vạch xanh, Quen chỉ hiện tên nguyên liệu, Thuộc chỉ cho biết số lượng, Thạo không gợi ý. Bậc Mới/Quen cho lệch 1 mức, Thuộc/Thạo phải đúng từng mức.'**
  String get howToOrders4;

  /// No description provided for @howToOrders5.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả ghi vào bậc thuộc của món như câu trắc nghiệm. Xem quảng cáo để hiện công thức mẫu (đơn đó không tính bậc).'**
  String get howToOrders5;

  /// No description provided for @howToOrders6.
  ///
  /// In vi, this message translates to:
  /// **'Pha hoàn hảo nhiều đơn liên tiếp mà không dùng gợi ý để có 🔥 combo và tip Xu (chỉ với món đến hạn ôn).'**
  String get howToOrders6;

  /// No description provided for @howToOrders7.
  ///
  /// In vi, this message translates to:
  /// **'Bật ⏱ Giờ cao điểm ở đơn đầu: khách chỉ kiên nhẫn một lúc. Giao kịp giờ và hoàn hảo thì có thêm tip; hết giờ, ly bị chấm như đang có.'**
  String get howToOrders7;

  /// No description provided for @howToOrders8.
  ///
  /// In vi, this message translates to:
  /// **'Trong dịp lễ, cuối buổi có thêm đơn lễ hội (tip lớn hơn). Pha hoàn hảo thì bấm “Khoe ly này” để chia sẻ ảnh ly. Số món pha hoàn hảo không xem công thức mẫu được xếp hạng.'**
  String get howToOrders8;

  /// No description provided for @howToDailyTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cách chơi: Thử thách hằng ngày'**
  String get howToDailyTitle;

  /// No description provided for @howToDaily1.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi ngày có 3 đơn khó, GIỐNG NHAU cho mọi người chơi trên thế giới.'**
  String get howToDaily1;

  /// No description provided for @howToDaily2.
  ///
  /// In vi, this message translates to:
  /// **'Không có gợi ý, có nhiều nguyên liệu gây nhiễu và phải đúng từng mức. Không ghi bậc thuộc của món.'**
  String get howToDaily2;

  /// No description provided for @howToDaily3.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi đơn tối đa 100 điểm (đúng 1, lệch 1 mức một nửa, thiếu 0, thừa bị trừ). Tổng tối đa {max} điểm.'**
  String howToDaily3(int max);

  /// No description provided for @howToDaily4.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi ngày chỉ làm MỘT lần: xong nhận {gems} 💎 và Xu theo điểm; điểm đã nộp không sửa được.'**
  String howToDaily4(int gems);

  /// No description provided for @howToDaily5.
  ///
  /// In vi, this message translates to:
  /// **'Tab “Hôm nay” ở bảng xếp hạng xếp theo điểm hôm nay. Mỗi tuần, top 10 theo TỔNG điểm cả tuần nhận 💎 (cần liên kết email).'**
  String get howToDaily5;

  /// No description provided for @notifyAskTitle.
  ///
  /// In vi, this message translates to:
  /// **'Báo bạn khi kho Xu đầy?'**
  String get notifyAskTitle;

  /// No description provided for @notifyAskBody.
  ///
  /// In vi, this message translates to:
  /// **'Quán vẫn bán khi bạn đi vắng, nhưng kho Xu có giới hạn. Bật thông báo để về nhận kịp lúc. Mỗi ngày chỉ vài lời nhắc.'**
  String get notifyAskBody;

  /// No description provided for @notifyAskYes.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc tôi'**
  String get notifyAskYes;

  /// No description provided for @coachPick.
  ///
  /// In vi, this message translates to:
  /// **'Chạm {name} trong khay để cho vào ly'**
  String coachPick(String name);

  /// No description provided for @coachFix.
  ///
  /// In vi, this message translates to:
  /// **'{name} chưa đúng lượng. Chạm vào để sửa thành {amount}'**
  String coachFix(String name, String amount);

  /// No description provided for @coachRemove.
  ///
  /// In vi, this message translates to:
  /// **'Món này không có {name}. Chạm vào rồi bấm “Bỏ ra”'**
  String coachRemove(String name);

  /// No description provided for @coachServe.
  ///
  /// In vi, this message translates to:
  /// **'Đủ rồi! Bấm “Phục vụ” để giao ly cho khách'**
  String get coachServe;

  /// No description provided for @coachPour.
  ///
  /// In vi, this message translates to:
  /// **'Giữ nút “Giữ để rót” tới khi đủ {amount}'**
  String coachPour(String amount);

  /// No description provided for @coachPourOk.
  ///
  /// In vi, this message translates to:
  /// **'Đủ {amount} rồi! Bấm “Cho vào ly”'**
  String coachPourOk(String amount);

  /// No description provided for @coachPourOver.
  ///
  /// In vi, this message translates to:
  /// **'Hơi nhiều rồi. Kéo thanh trượt về {amount}'**
  String coachPourOver(String amount);

  /// No description provided for @unlockNeed.
  ///
  /// In vi, this message translates to:
  /// **'Còn {cost} Xu nữa là mở {stage}'**
  String unlockNeed(String cost, String stage);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'en',
    'es',
    'id',
    'ko',
    'pt',
    'th',
    'vi',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'id':
      return AppLocalizationsId();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'th':
      return AppLocalizationsTh();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
