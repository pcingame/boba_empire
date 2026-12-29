// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Boba Empire';

  @override
  String get tapBrew => 'Toca para preparar';

  @override
  String get coinsSuffix => ' Monedas';

  @override
  String incomePerSecond(String amount) {
    return '+$amount / seg';
  }

  @override
  String get instantCashButton => 'Dinero instantáneo';

  @override
  String instantCashSnack(String amount) {
    return '¡Dinero instantáneo! +$amount Monedas';
  }

  @override
  String get adNotReadySnack =>
      'El anuncio aún no está listo, inténtalo de nuevo en un momento';

  @override
  String stageHeader(String name) {
    return '🏪 $name';
  }

  @override
  String unlockStageButton(String cost) {
    return 'Desbloquear $cost Monedas';
  }

  @override
  String globalBonusChip(int percent) {
    return '🌐 +$percent%';
  }

  @override
  String generatorSubtitle(String amount) {
    return '+$amount Monedas/seg por nivel';
  }

  @override
  String buyButton(String cost) {
    return '$cost Monedas';
  }

  @override
  String get buyModeMax => 'MAX';

  @override
  String boostChip(int seconds) {
    return '🔥 x3 · ${seconds}s';
  }

  @override
  String vipSnack(String cash, int gems) {
    return '¡Cliente VIP! +$cash Monedas, +$gems 💎';
  }

  @override
  String iapGemsSnack(String amount) {
    return 'Recibido +$amount 💎';
  }

  @override
  String get iapRemoveAdsSnack => 'Anuncios eliminados. ¡Gracias!';

  @override
  String iapStarterSnack(String amount) {
    return 'Paquete inicial: +$amount 💎';
  }

  @override
  String get genTraDen => 'Té Negro';

  @override
  String get genTranChau => 'Perlas de Tapioca';

  @override
  String get genThach => 'Gelatina de Hierbas';

  @override
  String get genPudding => 'Pudín';

  @override
  String get genKemNuong => 'Té con Leche Crème Brûlée';

  @override
  String get genMatcha => 'Cubo de Matcha';

  @override
  String get stage1 => 'Carrito Callejero';

  @override
  String get stage2 => 'Quiosco Pequeño';

  @override
  String get stage3 => 'Cadena de Cafés de Lujo';

  @override
  String gemShopTitle(String gems) {
    return 'Tienda 💎 (tienes $gems)';
  }

  @override
  String get gemBoostName => 'Aumento de ingresos';

  @override
  String gemBoostDesc(int percent) {
    return '+$percent% de ingresos permanentes por nivel';
  }

  @override
  String get offlineCapName => 'Refrigerador sin conexión';

  @override
  String offlineCapDesc(int hours) {
    return '+${hours}h de límite sin conexión por nivel';
  }

  @override
  String gemItemLevel(String name, int level) {
    return '$name  Nv.$level';
  }

  @override
  String gemCost(int cost) {
    return '$cost 💎';
  }

  @override
  String get gemInstantStageName => 'Desbloqueo de fase instantáneo';

  @override
  String gemInstantStageDesc(String stage) {
    return 'Desbloquea $stage ya, sin coste en Monedas';
  }

  @override
  String gemStageUnlockedSnack(String stage) {
    return '¡$stage desbloqueada!';
  }

  @override
  String get gemTimeSkipName => 'Avanzar';

  @override
  String gemTimeSkipDesc(int hours) {
    return 'Recibe ${hours}h de producción al instante';
  }

  @override
  String gemTimeSkipRemaining(int remaining, int max) {
    return 'Quedan $remaining/$max hoy';
  }

  @override
  String get iapSectionTitle => 'Comprar con dinero real';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get close => 'Cerrar';

  @override
  String get iapGemsDesc => 'Recarga Gemas para comprar objetos en la Tienda.';

  @override
  String get iapRemoveAdsTitle => 'Quitar anuncios';

  @override
  String get iapRemoveAdsDesc =>
      'Omite todos los anuncios: sigues recibiendo todas las recompensas, sin verlos.';

  @override
  String get iapStarterTitle => 'Paquete inicial';

  @override
  String get iapStarterDesc =>
      'Una vez: recibe una gran bolsa de Gemas al instante.';

  @override
  String get prestigeTitle => 'Franquicia 🏪';

  @override
  String prestigeIntro(String percent) {
    return 'Cada ⭐ Estrella da +$percent% de ingresos permanentes.';
  }

  @override
  String get prestigeStarsNow => 'Estrellas actuales';

  @override
  String prestigeStarsValue(String stars, String percent) {
    return '$stars ⭐  (+$percent%)';
  }

  @override
  String get prestigeNow => 'Franquiciar ahora';

  @override
  String prestigeGain(String stars) {
    return '+$stars ⭐';
  }

  @override
  String get prestigeTotalBonus => 'Bono total después';

  @override
  String prestigeTotalValue(String percent) {
    return '+$percent%';
  }

  @override
  String get prestigeWarning =>
      '⚠️ Reinicia Monedas, niveles de mejora y fase (las mejoras de Estrellas pueden conservar algo).';

  @override
  String get cancel => 'Cancelar';

  @override
  String prestigeConfirm(String stars) {
    return 'Franquiciar (+$stars ⭐)';
  }

  @override
  String get prestigeNotEnough => 'Insuficiente';

  @override
  String get prestigeAdConfirm => 'Ver anuncio: monedas iniciales extra';

  @override
  String prestigeSuccess(String stars) {
    return '¡Franquicia exitosa! +$stars ⭐';
  }

  @override
  String get offlineTitle => '¡Bienvenido de vuelta! 🧋';

  @override
  String offlineComeback(int gems) {
    return '🎁 Regalo de bienvenida: +$gems 💎';
  }

  @override
  String get recapTitle => 'Resumen de tu semana';

  @override
  String get recapEarned => 'Monedas ganadas';

  @override
  String get recapTaps => 'Toques al vaso';

  @override
  String get recapBuys => 'Mejoras compradas';

  @override
  String get recapItems => 'Accesorios nuevos';

  @override
  String get recapAchievements => 'Logros nuevos';

  @override
  String get recapClose => '¡Genial!';

  @override
  String offlineBody(String amount) {
    return 'La tienda siguió vendiendo mientras no estabas.\nGanaste $amount Monedas.';
  }

  @override
  String get offlineClaim => 'Reclamar';

  @override
  String get offlineDoubleButton => 'Ver anuncio ×2';

  @override
  String offlineDoubleSnack(String amount) {
    return '¡Duplicado! +$amount Monedas';
  }

  @override
  String get howToPlayTitle => 'Cómo jugar';

  @override
  String get htpTap => 'Toca el vaso para preparar té y ganar Monedas.';

  @override
  String get htpBuy =>
      'Compra mejoras para tener ingresos automáticos cada segundo.';

  @override
  String get htpStage =>
      'Junta Monedas para desbloquear nuevas etapas con bebidas mejores.';

  @override
  String get htpCat =>
      'Toca el gato de la suerte para una Lluvia Dorada ×3 breve.';

  @override
  String get htpVip => 'Atiende al cliente VIP para ganar Gemas 💎.';

  @override
  String get htpGems => 'Gasta Gemas en la Tienda en mejoras permanentes.';

  @override
  String get htpPrestige =>
      'Franquicia para reiniciar y ganar Estrellas — un bono de ingresos permanente.';

  @override
  String get htpOffline =>
      'La tienda sigue vendiendo mientras no estás — vuelve por el dinero sin conexión.';

  @override
  String get htpNumberFormat =>
      'Los números grandes usan sufijos: K=mil, M=millón, B=mil millones, T=billón, luego aa, bb, cc... — cada paso es 1.000× el anterior.';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Predeterminado del sistema';

  @override
  String get dailyTitle => 'Registro diario';

  @override
  String get dailyPrompt => '¡Reclama el regalo de hoy!';

  @override
  String get adNotReady =>
      'El anuncio aún no está listo, inténtalo de nuevo en unos segundos.';

  @override
  String get accessoryBat => 'Murciélago nocturno';

  @override
  String get accessoryJackOLantern => 'Calabaza de Halloween';

  @override
  String get accessoryGhost => 'Fantasma amistoso';

  @override
  String get accessoryWitch => 'Brujita';

  @override
  String get accessorySnowman => 'Muñeco de nieve';

  @override
  String get accessoryChristmasTree => 'Árbol de Navidad';

  @override
  String get accessoryReindeer => 'Reno';

  @override
  String get accessorySanta => 'Papá Noel';

  @override
  String get accessoryFirecracker => 'Petardo';

  @override
  String get accessoryRedEnvelope => 'Sobre rojo';

  @override
  String get accessoryApricotBlossom => 'Flor de albaricoque';

  @override
  String get accessoryGoldenGoat => 'Cabra dorada';

  @override
  String get festivalHalloween => 'Halloween';

  @override
  String get festivalChristmas => 'Navidad';

  @override
  String get festivalTet => 'Año Nuevo Lunar';

  @override
  String get festivalSection => 'Accesorios de festividades (exclusivos)';

  @override
  String festivalPackTitle(String name) {
    return 'Paquete de $name';
  }

  @override
  String festivalPackDesc(int gems) {
    return 'Cada paquete da 1 objeto exclusivo que aún no tienes, solo durante el evento. Si ya los tienes todos, recibes $gems 💎. No se puede intercambiar.';
  }

  @override
  String get accessoryChampagne => 'Brindis de champán';

  @override
  String get accessoryPartyPopper => 'Cañón de confeti';

  @override
  String get accessoryFireworks => 'Fuegos artificiales';

  @override
  String get accessoryGoldenSparkler => 'Bengala dorada';

  @override
  String get accessoryLoveLetter => 'Carta de amor';

  @override
  String get accessoryRose => 'Rosa roja';

  @override
  String get accessoryChocolate => 'Chocolate';

  @override
  String get accessoryCupidArrow => 'Flecha de Cupido';

  @override
  String get accessoryTulip => 'Tulipán';

  @override
  String get accessoryBouquet => 'Ramo de flores';

  @override
  String get accessoryLipstick => 'Pintalabios';

  @override
  String get accessoryPrincess => 'Princesa';

  @override
  String get accessoryMooncake => 'Pastel de luna';

  @override
  String get accessoryRabbit => 'Conejo lunar';

  @override
  String get accessoryFullMoon => 'Luna llena';

  @override
  String get accessoryLionDance => 'Danza del león';

  @override
  String get festivalNewYear => 'Año Nuevo';

  @override
  String get festivalValentine => 'San Valentín';

  @override
  String get festivalWomensDay => 'Día de la Mujer';

  @override
  String get festivalMidAutumn => 'Festival de Medio Otoño';

  @override
  String get accessoryWaterGun => 'Pistola de agua';

  @override
  String get accessoryHibiscus => 'Hibisco';

  @override
  String get accessoryTukTuk => 'Tuk-tuk';

  @override
  String get accessoryGreatWave => 'Gran ola';

  @override
  String get accessoryGreenTea => 'Té verde';

  @override
  String get accessoryIcedTea => 'Té helado';

  @override
  String get accessoryFruitPunch => 'Ponche de frutas';

  @override
  String get accessoryGoldenBoba => 'Boba dorado';

  @override
  String get accessoryVolleyball => 'Voleibol';

  @override
  String get accessorySurfer => 'Surfista';

  @override
  String get accessoryDolphin => 'Delfín';

  @override
  String get accessorySummerSun => 'Sol de verano';

  @override
  String get festivalSongkran => 'Festival del agua Songkran';

  @override
  String get festivalTeaDay => 'Día del Bubble Tea';

  @override
  String get festivalSummer => 'Festival de verano';

  @override
  String get todoLbReward => 'Tienes premios del top semanal';

  @override
  String get todoDaily => 'Tienes premios por recoger';

  @override
  String todoPrestige(String percent) {
    return 'Prestigio ahora: +$percent% de ingresos para siempre';
  }

  @override
  String get todoBranch => 'Tus sucursales tienen premios por recoger';

  @override
  String get dailyClaim => 'Reclamar';

  @override
  String get accessoryWheelTitle => 'Ruleta de accesorios';

  @override
  String accessoryWheelAd(int n) {
    return 'Girar: ver anuncio ($n restantes)';
  }

  @override
  String accessoryWheelGems(int gems) {
    return 'Girar $gems 💎';
  }

  @override
  String get accessoryPackButton => 'Paquetes de accesorios';

  @override
  String get accessoryPackTitle => 'Paquetes de accesorios';

  @override
  String get accessoryPackBasic => 'Paquete Básico';

  @override
  String get accessoryPackRare => 'Paquete Raro (Raro o mejor)';

  @override
  String get accessoryPackEpic => 'Paquete Épico (Épico o mejor)';

  @override
  String get accessoryPackSeason =>
      '¡Evento de temporada: 25% de descuento y probabilidad Épico/Legendario ×2!';

  @override
  String get accessoryAdDropButton => 'Ver anuncio: +1 accesorio';

  @override
  String dailyStreakAtRisk(int days) {
    return 'Te saltaste un día: ¡tu racha de $days días está a punto de perderse!';
  }

  @override
  String dailyRestoreGems(int gems) {
    return 'Salvar racha ($gems 💎)';
  }

  @override
  String get dailyRestoreAd => 'Ver un anuncio para salvar la racha';

  @override
  String get dailySkipRestore => 'Omitir y empezar de nuevo';

  @override
  String dailyReward(String gems) {
    return '+$gems 💎';
  }

  @override
  String dailyStreak(int days) {
    return 'Racha de $days días 🔥';
  }

  @override
  String dailyMilestoneBonus(String gems) {
    return 'Bono por hito de racha: +$gems 💎';
  }

  @override
  String dailyVipBonus(int percent) {
    return 'Bono VIP: +$percent% 💎';
  }

  @override
  String get achievementsTitle => 'Logros';

  @override
  String achEarn(String amount) {
    return 'Gana $amount Monedas en total';
  }

  @override
  String achStage(int n) {
    return 'Alcanza la etapa $n';
  }

  @override
  String achLevels(int n) {
    return 'Ten $n niveles de mejora en total';
  }

  @override
  String achPrestige(int n) {
    return 'Franquicia ($n★ o más)';
  }

  @override
  String achUnlocked(String gems) {
    return '🏆 ¡Logro desbloqueado! +$gems 💎';
  }

  @override
  String get prestigeShopTitle => 'Tienda de Estrellas ⭐';

  @override
  String prestigeShopSpendable(String stars) {
    return '$stars ⭐ para gastar';
  }

  @override
  String get prestigeIncomeName => 'Megaingresos';

  @override
  String prestigeIncomeDesc(int percent) {
    return '+$percent% de ingresos permanentes por nivel';
  }

  @override
  String get prestigeTapName => 'Megatoque';

  @override
  String prestigeTapDesc(int percent) {
    return '+$percent% de valor de toque por nivel';
  }

  @override
  String get prestigeOfflineName => 'Súper offline';

  @override
  String prestigeOfflineDesc(int percent) {
    return '+$percent% de ganancias ausente por nivel';
  }

  @override
  String get prestigeStartCashName => 'Capital inicial';

  @override
  String get prestigeStartCashDesc =>
      'Recibe Monedas justo tras Franquiciar (más por nivel)';

  @override
  String get prestigeKeepStageName => 'Conservar fase';

  @override
  String get prestigeKeepStageDesc =>
      'Conserva 1 fase más tras Franquiciar por nivel';

  @override
  String get prestigeDiscountName => 'Compra al por mayor';

  @override
  String prestigeDiscountDesc(int percent) {
    return '-$percent% coste de mejora por nivel';
  }

  @override
  String get prestigeAutoBuyName => 'Compra automática';

  @override
  String get prestigeAutoBuyDesc =>
      'Desbloquea un interruptor que compra la mejor fuente';

  @override
  String get autoBuyLabel => 'Auto';

  @override
  String prestigeStarCost(String cost) {
    return '$cost ⭐';
  }

  @override
  String questTap(int n) {
    return 'Toca para preparar $n veces';
  }

  @override
  String questBuy(int n) {
    return 'Compra $n mejoras';
  }

  @override
  String questRepeatEarn(String amount) {
    return 'Gana $amount Monedas más';
  }

  @override
  String get questClaim => 'Reclamar';

  @override
  String get iapDoubleTitle => 'x2 Ingresos (permanente)';

  @override
  String get iapDoubleDesc =>
      'Duplica todos los ingresos pasivos, para siempre';

  @override
  String get iapDoubleSnack => '¡x2 ingresos permanentes activado!';

  @override
  String get iapColdStorageTitle => 'Cámara fría (permanente)';

  @override
  String iapColdStorageDesc(Object hours) {
    return 'Suma $hours horas al límite de ganancias sin conexión, para siempre';
  }

  @override
  String iapColdStorageSnack(Object hours) {
    return '¡Límite sin conexión aumentado en $hours horas!';
  }

  @override
  String get iapComboTitle => 'Combo: Sin anuncios + x2 ingresos';

  @override
  String get iapComboDesc =>
      'Quita todos los anuncios y duplica los ingresos pasivos para siempre, más barato que por separado';

  @override
  String get iapComboSnack =>
      '¡Anuncios eliminados y x2 ingresos permanente activado!';

  @override
  String get topupTitle => 'Recompensas de recarga y VIP';

  @override
  String get topupOpen => '👑 Recarga y VIP';

  @override
  String topupSummary(Object points) {
    return '$points EXP VIP';
  }

  @override
  String topupBuff(Object now, Object percent) {
    return 'Cada nivel VIP: +$percent% de ingresos (ahora +$now%)';
  }

  @override
  String get topupNote =>
      'Compras en la tienda: ~100 EXP por USD (los paquetes grandes dan más). Comprar EXP con 💎 cuesta mucho más y tiene límite. Cada recompensa se reclama una vez.';

  @override
  String topupTier(Object points) {
    return '$points EXP';
  }

  @override
  String get topupAccessory => '+ accesorio';

  @override
  String vipTierPerks(int buff, String daily, String monthly, String weekly) {
    return 'Diario +$daily 💎 · semanal +$weekly 💎 · mensual +$monthly 💎 (con accesorio) · +$buff% ingresos';
  }

  @override
  String get topupClaim => 'Reclamar';

  @override
  String get topupClaimed => 'Reclamado';

  @override
  String topupClaimSnack(Object gems) {
    return '¡Reclamado +$gems 💎!';
  }

  @override
  String get vipName1 => 'Cliente fiel';

  @override
  String get vipName2 => 'Amante del té';

  @override
  String get vipName3 => 'Sibarita del té';

  @override
  String get vipName4 => 'Invitado de honor';

  @override
  String get vipName5 => 'Dueño de tienda';

  @override
  String get vipName6 => 'Multimillonario del boba';

  @override
  String get vipName7 => 'Magnate';

  @override
  String get vipName8 => 'Realeza';

  @override
  String get vipName9 => 'Leyenda';

  @override
  String get vipName10 => 'Emperador del boba';

  @override
  String vipBuyExp(Object exp, Object gems) {
    return 'Comprar $exp EXP · $gems 💎';
  }

  @override
  String vipBuyExpSnack(Object exp) {
    return '+$exp EXP VIP';
  }

  @override
  String vipBuyExpCapped(Object cap) {
    return 'La EXP comprada con 💎 llegó al límite ($cap). Los niveles altos requieren recargas reales.';
  }

  @override
  String get vipBenefitsTitle => 'Beneficios VIP';

  @override
  String get vipBenefitsLocked =>
      'Alcanza VIP 1 para desbloquear regalos diarios/semanales/mensuales.';

  @override
  String get vipDaily => 'Diario';

  @override
  String get vipWeekly => 'Semanal';

  @override
  String get vipMonthly => 'Mensual';

  @override
  String get vipHowToTitle => 'Guía VIP';

  @override
  String get vipHtp1 =>
      '👑 VIP tiene 10 niveles, cada uno con un título. Tu nivel aparece como etiqueta \"VIP n\" junto a tu nombre en las clasificaciones y en tu Gremio. Desde VIP 5, tu nombre muestra una línea de título en todas las clasificaciones, un punto verde mientras estés en línea y todos ven un banner cuando te conectas.';

  @override
  String vipHtp2(Object cap, Object exp, Object gems) {
    return '⭐ EXP VIP: compras con dinero real en la tienda (~100 EXP por USD, los paquetes grandes de 💎 dan extra) o cómprala con 💎 ($gems 💎 → $exp EXP, hasta $cap EXP; por eso VIP 7–10 requieren recargas reales).';
  }

  @override
  String vipHtp3(Object percent) {
    return '📈 Ventajas: +$percent% de ingresos pasivos por nivel (permanente) y una recompensa única por cada nivel (💎, y un accesorio en algunos).';
  }

  @override
  String get vipHtp4 =>
      '🎁 Regalos diarios / semanales / mensuales: los 💎 crecen con tu nivel; los semanales y mensuales añaden un accesorio. Se reinician a las 00:00 UTC (las semanas empiezan el lunes, los meses según el calendario).';

  @override
  String get vipHtp5 =>
      '♻️ No es el Pase VIP de 30 días: el Pase VIP (sin anuncios, x2 ingresos…) es temporal; este nivel VIP nunca caduca y ambos se acumulan.';

  @override
  String get vipHtp6 => '📍 Ábrelo en la Tienda 💎 → botón 👑.';

  @override
  String get vipLbTitle => 'Clasificación VIP';

  @override
  String get vipLbEmpty => 'Aún no hay nadie en la clasificación VIP.';

  @override
  String get vipLbNoVip =>
      'Alcanza VIP 1 para aparecer en la clasificación VIP.';

  @override
  String vipLbExp(Object exp) {
    return '$exp EXP';
  }

  @override
  String vipOnlineBanner(Object nickname, Object title) {
    return '👑 ¡$title $nickname acaba de conectarse!';
  }

  @override
  String get emailGateTitle => 'Vincula tu correo para recargar';

  @override
  String get emailGateBody =>
      'Las compras se asocian a tu cuenta para poder recuperarlas si cambias de teléfono o algo falla. Vincula primero un correo (gratis, tarda un minuto).';

  @override
  String get emailGateOnlineTitle => 'Vincula tu correo para jugar en línea';

  @override
  String get emailGateOnlineBody =>
      'Los gremios, el Mercado, la Arena y las clasificaciones requieren una cuenta vinculada a un correo, para que tus datos estén a salvo y se puedan recuperar si cambias de móvil o reinstalas. Es gratis y toma un minuto.';

  @override
  String get emailGateLink => 'Vincular correo';

  @override
  String iapGemsFirstSnack(Object amount) {
    return '¡Recibiste +$amount 💎 — bono doble de primera compra!';
  }

  @override
  String get iapFirstBuyNote => '🎉 Primera compra: ¡doble 💎!';

  @override
  String get guildGiftTooltip => 'Regalar 💎';

  @override
  String guildGiftTitle(Object nickname) {
    return 'Regalar 💎 a $nickname';
  }

  @override
  String guildGiftHint(Object cap, Object days) {
    return 'Hasta $cap 💎 al día. El destinatario tiene $days días para reclamarlo.';
  }

  @override
  String guildGiftSent(Object amount, Object nickname) {
    return 'Enviaste $amount 💎 a $nickname';
  }

  @override
  String guildGiftInboxTitle(Object count) {
    return '🎁 Regalos del gremio ($count)';
  }

  @override
  String guildGiftFrom(Object amount, Object nickname) {
    return '$nickname · +$amount 💎';
  }

  @override
  String guildGiftClaimed(Object amount) {
    return 'Reclamaste +$amount 💎';
  }

  @override
  String guildErrGiftLimit(Object receive, Object send) {
    return 'Límite de regalos alcanzado hoy (puedes enviar hasta $send 💎/día; una persona puede recibir hasta $receive 💎/día).';
  }

  @override
  String get vipTitlePick => 'Título bajo tu nombre';

  @override
  String get vipTitleAuto => 'Auto (el más alto)';

  @override
  String get vipTitleHide => 'Ocultar';

  @override
  String get marketFilterWish => 'Deseos';

  @override
  String get guildErrGemsSpend => 'No tienes suficientes 💎.';

  @override
  String guildCreateVipDiscount(Object percent) {
    return 'Ventaja VIP: $percent% de descuento en la creación de gremio';
  }

  @override
  String get guildLbTabVip => 'VIP';

  @override
  String get guildLbVipEmpty =>
      'Aún ningún gremio tiene miembros VIP en la clasificación.';

  @override
  String get guildLbVipNote =>
      'EXP VIP total de los miembros (solo cuentan quienes tienen apodo).';

  @override
  String guildVipExpTotal(Object exp) {
    return '$exp EXP';
  }

  @override
  String guildVipBonusLine(Object members, Object pct) {
    return 'Bono VIP: $members miembros VIP → +$pct% de ingresos para todo el gremio';
  }

  @override
  String guildVipBonusHint(Object cap, Object level, Object per) {
    return 'Cada miembro con VIP $level+ suma +$per% de ingresos a todo el gremio (máx. +$cap%)';
  }

  @override
  String get reminderVipTitle => '👑 Tu regalo VIP te espera';

  @override
  String get reminderVipDailyBody =>
      'Tu regalo VIP diario, la asistencia y las misiones ya están listos, ¡ven a reclamarlos!';

  @override
  String get reminderVipWeeklyBody =>
      '¡Tu regalo VIP semanal (con un accesorio) está listo!';

  @override
  String get reminderVipMonthlyBody =>
      '¡Llegó tu regalo VIP mensual, uno grande te espera!';

  @override
  String get reminderVipUnclaimedBody =>
      'Aún tienes regalos VIP sin reclamar hoy.';

  @override
  String get dealTitle => 'Oferta de hoy';

  @override
  String dealResets(Object time) {
    return 'Cambia a las 00:00 UTC · quedan $time';
  }

  @override
  String get dealClaimed => 'Comprada hoy: vuelve mañana';

  @override
  String dealGotAccessory(Object name) {
    return '¡Obtuviste $name!';
  }

  @override
  String get dealUnavailable => 'Esta oferta no se puede comprar ahora.';

  @override
  String get guildBossTitle => 'Jefe semanal del gremio';

  @override
  String guildBossTier(Object tier) {
    return 'Nivel $tier';
  }

  @override
  String guildBossProgress(Object damage, Object hp) {
    return '$damage / $hp de daño';
  }

  @override
  String guildBossClaim(Object coins, Object gems) {
    return 'Reclamar cofre: +$gems 💎 +$coins Monedas del Gremio';
  }

  @override
  String get guildBossClaimedLabel => 'Cofre reclamado';

  @override
  String guildBossClaimedSnack(Object coins, Object gems) {
    return 'Cofre del jefe: +$gems 💎 +$coins Monedas del Gremio';
  }

  @override
  String get guildBossErrAlive => 'El jefe sigue vivo.';

  @override
  String get guildBossName1 => 'Dragón de Perlas';

  @override
  String get guildBossName2 => 'Titán de Hielo Raspado';

  @override
  String get guildBossName3 => 'Kraken de Té Negro';

  @override
  String get guildBossName4 => 'Oso Pudín';

  @override
  String get guildBossName5 => 'Tigre Matcha';

  @override
  String get guildBossName6 => 'Fénix de Espuma de Queso';

  @override
  String get accessoryVipWatch => 'Reloj de lujo';

  @override
  String get accessoryVipLuggage => 'Equipaje de lujo';

  @override
  String get accessoryVipBriefcase => 'Maletín ejecutivo';

  @override
  String get accessoryVipTophat => 'Sombrero de copa';

  @override
  String get accessoryVipRacecar => 'Superdeportivo';

  @override
  String get accessoryVipHeli => 'Helicóptero';

  @override
  String get accessoryVipYacht => 'Yate';

  @override
  String get accessoryVipJet => 'Jet privado';

  @override
  String get vipShopOpen => '🛍️ Tienda VIP';

  @override
  String get vipShopTitle => 'Tienda VIP';

  @override
  String vipCoinsLabel(Object n) {
    return 'Monedas VIP: $n';
  }

  @override
  String vipShopLocked(Object level) {
    return 'Requiere VIP $level';
  }

  @override
  String get vipShopOwned => 'Obtenido';

  @override
  String get vipShopNeedCoins => 'Monedas VIP insuficientes';

  @override
  String vipShopBoughtSnack(Object name) {
    return '¡Obtuviste $name!';
  }

  @override
  String get vipShopHint =>
      'Gana Monedas VIP reclamando tus regalos VIP diarios, semanales y mensuales.';

  @override
  String vipBenefitSnack(Object coins, Object gems) {
    return 'Reclamaste +$gems 💎 +$coins Monedas VIP';
  }

  @override
  String get vipItemsTitle => 'Exclusivos VIP';

  @override
  String vipShopPrice(Object n) {
    return '$n Monedas VIP';
  }

  @override
  String get vipEntryHint =>
      'Recarga para desbloquear regalos VIP diarios, semanales y mensuales';

  @override
  String get settingsWebsite => 'Sitio web';

  @override
  String get settingsLinks => 'Web y redes';

  @override
  String get settingsWebGuide => 'Guía de juego (web)';

  @override
  String get guideOnWeb => 'Guía completa en la web';

  @override
  String get webOpenFailed =>
      'No se pudo abrir el sitio web. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get webBoardOpenTip => 'Ver esta clasificación en la web';

  @override
  String get webBoardShareTip => 'Compartir enlace de la clasificación';

  @override
  String webBoardShareText(Object url) {
    return 'Mira la clasificación de Boba Empire: $url';
  }

  @override
  String get settingsShareProfile => 'Compartir mi perfil de clasificación';

  @override
  String profileShareText(String name, String url) {
    return 'Mira las posiciones de $name en Boba Empire: $url';
  }

  @override
  String profileTitle(String name) {
    return 'Perfil: $name';
  }

  @override
  String get profileBoardIncome => 'Ingresos';

  @override
  String get profileBoardPearls => 'Perlas';

  @override
  String get profileBoardCollection => 'Colección';

  @override
  String get profileBoardSpeed => 'Speedrun de historia';

  @override
  String get profileBoardVip => 'VIP';

  @override
  String get profileNoRanks => 'Aún no está en ninguna clasificación.';

  @override
  String get myProfileTitle => 'Mi perfil';

  @override
  String get myProfileChangeAvatar => 'Cambiar avatar';

  @override
  String get myProfileRemoveAvatar => 'Quitar foto';

  @override
  String get myProfileAvatarFail =>
      'No se pudo subir la foto. Necesitas conexión y una cuenta vinculada por email.';

  @override
  String get myProfileAvatarTooBig =>
      'La foto es demasiado grande, elige otra.';

  @override
  String get myProfileNoNickname =>
      'Aún sin apodo. Abre un ranking para ponerlo.';

  @override
  String get myProfileStatStage => 'Etapa';

  @override
  String get myProfileStatEarned => 'Total ganado';

  @override
  String get myProfileStatStars => 'Estrellas';

  @override
  String get myProfileStatAscend => 'Ascensiones';

  @override
  String get myProfileStatVip => 'VIP';

  @override
  String get myProfileStatCollection => 'Colección';

  @override
  String get myProfileStatAchievements => 'Logros';

  @override
  String get trophyRoomTitle => 'Salón de la fama';

  @override
  String get trophyFirstBranch => 'Primera sucursal';

  @override
  String get trophyAllBranches => 'Todas las ciudades';

  @override
  String get trophyMaxBranch => 'Sucursal al nivel máximo';

  @override
  String get trophyMoon => 'Leyenda lunar';

  @override
  String get trophyAscend => 'Primera Era';

  @override
  String get trophyAscend4 => 'Cuatro Eras superadas';

  @override
  String get trophyCollector => 'Coleccionista';

  @override
  String get trophyFullCollection => 'Colección completa';

  @override
  String get trophyAchievements => 'Todos los logros';

  @override
  String get trophyStory => 'Historia completada';

  @override
  String get trophyVip => 'VIP supremo';

  @override
  String get trophyEarned => 'Conseguido';

  @override
  String get myProfileRanks => 'Ver mis rangos';

  @override
  String get myProfileShare => 'Compartir perfil';

  @override
  String get avatarReport => 'Denunciar foto';

  @override
  String get avatarReportConfirm => '¿Denunciar este avatar como inapropiado?';

  @override
  String get avatarReportSent => 'Denuncia enviada. ¡Gracias!';

  @override
  String get avatarReportFail =>
      'No se pudo enviar la denuncia. Necesitas conexión y una cuenta vinculada por email.';

  @override
  String get titlePickerTitle => 'Título';

  @override
  String get profileGender => 'Género';

  @override
  String get profileGenderMale => 'Hombre';

  @override
  String get profileGenderFemale => 'Mujer';

  @override
  String get profileGenderOther => 'Otro';

  @override
  String get profileGenderHint =>
      'Opcional, visible en tu perfil público. Toca de nuevo para ocultarlo.';

  @override
  String get titlePickerNone => 'Sin título';

  @override
  String get titlePickerHint =>
      'Se desbloquean con el progreso. El título elegido aparece en tu perfil público (requiere cuenta vinculada por email).';

  @override
  String get playerTitleTycoon => 'Magnate de la Cadena';

  @override
  String get playerTitleTycoonHint => 'Llega a la etapa 5';

  @override
  String get playerTitleMogul => 'Magnate';

  @override
  String get playerTitleMogulHint => 'Llega a la etapa 10';

  @override
  String get playerTitleLegend => 'Leyenda';

  @override
  String get playerTitleLegendHint => 'Llega a la etapa 18';

  @override
  String get playerTitleTimewalker => 'Viajero del Tiempo';

  @override
  String get playerTitleTimewalkerHint => 'Asciende al menos una vez';

  @override
  String get playerTitleStargazer => 'Cazaestrellas';

  @override
  String get playerTitleStargazerHint => 'Reúne 50 estrellas';

  @override
  String get playerTitleCollector => 'Coleccionista';

  @override
  String get playerTitleCollectorHint => 'Posee 100 accesorios';

  @override
  String get playerTitleVip => 'Noble VIP';

  @override
  String get playerTitleVipHint => 'Llega a VIP 5';

  @override
  String get profileViewButton => 'Perfil';

  @override
  String get profileOpenWeb => 'Ver en la web';

  @override
  String get refEntry => '👥 Invitar amigos';

  @override
  String refEntryNote(Object gems) {
    return 'Gana $gems 💎 por cada amigo que se una';
  }

  @override
  String get refTitle => 'Invitar amigos';

  @override
  String get refYourCode => 'Tu código de invitación';

  @override
  String get refCopy => 'Copiar código';

  @override
  String get refCopied => 'Código copiado';

  @override
  String get refShare => 'Compartir';

  @override
  String refShareText(Object code) {
    return '¡Juega Boba Empire conmigo! Usa mi código $code para ganar 💎 extra: https://bobaempiregame.com';
  }

  @override
  String refStats(Object invited, Object max, Object reached) {
    return 'Invitados: $invited/$max · llegaron a la meta: $reached';
  }

  @override
  String refRule(Object gems, Object stage) {
    return 'Ganas $gems 💎 por cada amigo que llegue a la etapa $stage. Tu amigo también recibe 💎 al ingresar tu código.';
  }

  @override
  String refClaim(Object gems) {
    return 'Reclamar +$gems 💎';
  }

  @override
  String refClaimedSnack(Object gems) {
    return 'Reclamaste +$gems 💎';
  }

  @override
  String get refEnterTitle => '¿Tienes el código de un amigo?';

  @override
  String get refEnterHint => 'Código de invitación';

  @override
  String get refRedeem => 'Canjear';

  @override
  String refRedeemedSnack(Object gems) {
    return 'Código aceptado: +$gems 💎';
  }

  @override
  String get refErrEmail => 'Vincula primero tu correo.';

  @override
  String get refErrNotFound => 'Código no encontrado.';

  @override
  String get refErrInvalid => 'No puedes usar este código.';

  @override
  String get refErrAlready => 'Ya usaste un código de invitación.';

  @override
  String get refErrFull => 'Este código alcanzó su límite de invitaciones.';

  @override
  String get refErrNothing => 'Aún no hay nada que reclamar.';

  @override
  String get refErrNetwork => 'Problema de red, inténtalo de nuevo.';

  @override
  String get vipLbOpen => 'Clasificación VIP';

  @override
  String get rewardsTitle => 'Gana más 🎁';

  @override
  String get dailyHubTitle => 'Misiones y Premios';

  @override
  String get dailyChip => 'Misiones';

  @override
  String get dailyHubTabDaily => 'Diarias';

  @override
  String get dailyHubTabWeekly => 'Semanales';

  @override
  String get dailyHubTabRewards => 'Premios 🎁';

  @override
  String get rewardsChip => 'Gana más';

  @override
  String rewardAutoTapName(int m) {
    return 'Toque automático $m min';
  }

  @override
  String rewardAutoTapActive(String t) {
    return 'Activo · quedan $t';
  }

  @override
  String rewardAutoTapVip(int n) {
    return 'VIP $n+ tiene toque automático permanente';
  }

  @override
  String rewardAutoTapHint(int n) {
    return 'Mira un anuncio para tocar el vaso solo (VIP $n+ lo desbloquea para siempre)';
  }

  @override
  String get rewardAutoTapSnack =>
      '¡Toque automático activado! Solo da monedas, sin puntos de Gremio ni misiones.';

  @override
  String get rewardX2Name => 'x2 ingresos por 24h';

  @override
  String rewardX2Active(int hours) {
    return 'Activo · quedan ${hours}h';
  }

  @override
  String get rewardX2Snack => '¡x2 ingresos por 24h activado!';

  @override
  String rewardGemsName(int gems) {
    return 'Consigue $gems 💎';
  }

  @override
  String rewardTimeSkip(int hours) {
    return 'Avanzar ${hours}h';
  }

  @override
  String get watchAd => 'Ver anuncio';

  @override
  String get piggyName => 'Alcancía';

  @override
  String get piggyBreak => 'Romper';

  @override
  String piggySnack(String gems) {
    return 'Alcancía: +$gems 💎';
  }

  @override
  String get iapVipTitle => 'Pase VIP (30 días) 👑';

  @override
  String get iapVipDesc =>
      'Sin anuncios + x2 ingresos + 50💎/día + límite offline+';

  @override
  String get iapVipSnack => '¡VIP activado por 30 días! 👑';

  @override
  String get genDuongDen => 'Leche con Azúcar Moreno';

  @override
  String get genBrulee => 'Té con Leche Brûlée';

  @override
  String get genCheeseFoam => 'Espuma de Queso';

  @override
  String get genTraTraiCay => 'Té de Frutas';

  @override
  String get genBobaVang => 'Boba Dorada';

  @override
  String get genGalaxy => 'Té con Leche Galaxia';

  @override
  String get genQuantumTea => 'Té con Leche Cuántico';

  @override
  String get genAiTea => 'Té con Leche IA';

  @override
  String get genParallelTea => 'Té con Leche Universo Paralelo';

  @override
  String get genNftTea => 'Té con Leche NFT';

  @override
  String get genTimeTea => 'Té con Leche Viaje en el Tiempo';

  @override
  String get genMultidimTea => 'Té con Leche Multidimensional';

  @override
  String get genBlackholeTea => 'Té con Leche Agujero Negro';

  @override
  String get genLightTea => 'Té con Leche Velocidad de la Luz';

  @override
  String get genRobotTea => 'Té con Leche Robot';

  @override
  String get genHologramTea => 'Té con Leche Holograma';

  @override
  String get genLegendTea => 'Té con Leche Legendario';

  @override
  String get genEternalTea => 'Té con Leche Eterno';

  @override
  String get stage4 => 'Taller Brûlée';

  @override
  String get stage5 => 'Fábrica de Espuma de Queso';

  @override
  String get stage6 => 'Imperio Global';

  @override
  String get stage7 => 'Salida a Bolsa';

  @override
  String get stage8 => 'Conglomerado';

  @override
  String get stage9 => 'Fondo de Inversión Global';

  @override
  String get stage10 => 'Cadena de Suministro Agrícola';

  @override
  String get stage11 => 'Imperio Tecnológico IA';

  @override
  String get stage12 => 'Leyenda del Té con Leche';

  @override
  String get stage13 => 'Academia del Té con Leche';

  @override
  String get stage14 => 'Ciudad del Té con Leche';

  @override
  String get stage15 => 'Nación del Té con Leche';

  @override
  String get stage16 => 'Alianza Mundial';

  @override
  String get stage17 => 'Planeta del Té con Leche';

  @override
  String get stage18 => 'La Verdad del Té con Leche';

  @override
  String get genAcademyTea => 'Té con Leche Académico';

  @override
  String get genScholarTea => 'Té con Leche del Erudito';

  @override
  String get genCityTea => 'Té con Leche Urbano';

  @override
  String get genMetroTea => 'Té con Leche Metrópolis';

  @override
  String get genNationTea => 'Té con Leche Nacional';

  @override
  String get genTreatyTea => 'Té con Leche del Tratado';

  @override
  String get genUnionTea => 'Té con Leche de la Alianza';

  @override
  String get genWorldTea => 'Té con Leche Paz Mundial';

  @override
  String get genPlanetTea => 'Té con Leche Planetario';

  @override
  String get genTerraformTea => 'Té con Leche Terraformado';

  @override
  String get genTruthTea => 'Té con Leche de la Verdad';

  @override
  String get genUltimateTea => 'Té con Leche Supremo';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSound => 'Sonido';

  @override
  String recipeGroupLocked(String name, int need, int learned) {
    return '🔒 $name — se desbloquea al aprender $need recetas del grupo anterior ($learned/$need)';
  }

  @override
  String recipeGroupLockedFar(String name) {
    return '🔒 $name';
  }

  @override
  String recipeGroupOpened(String name) {
    return '🔓 ¡Nuevo grupo desbloqueado: $name!';
  }

  @override
  String recipeStreak(int n) {
    return '🔥 Racha de repaso: $n días';
  }

  @override
  String get recipeStreakToday => 'Repasado hoy ✓';

  @override
  String get recipeStreakPending =>
      'Hoy no has repasado: haz una sesión para mantener la racha';

  @override
  String recipeRescueTitle(int n) {
    return 'Perdiste un día: ¡tu racha de $n días está a punto de perderse!';
  }

  @override
  String recipeRescueGems(int n) {
    return 'Salvar por $n 💎';
  }

  @override
  String get recipeRescueAd => 'Ver anuncio para salvar';

  @override
  String get recipeRescued => '¡Racha salvada!';

  @override
  String get recipeRescueNoGems =>
      'No tienes 💎 suficientes para salvar la racha.';

  @override
  String recipeStreakGems(int n, int gems) {
    return '🔥 ¡Racha de $n días! +$gems 💎';
  }

  @override
  String recipeStreakFeedback(int n) {
    return '🔥 Racha de repaso: $n días';
  }

  @override
  String get recipeNotifyTitle => 'Recetas de bebidas';

  @override
  String recipeNotifyStreak(int n) {
    return '¡Tu racha de repaso de $n días está por terminar! Haz una sesión para mantenerla';
  }

  @override
  String recipeNotifyDue(int n) {
    return '$n recetas toca repasar hoy';
  }

  @override
  String get rlbTitle => 'Maestros de recetas';

  @override
  String get lbrBoardRecipes => 'Maestros de recetas';

  @override
  String get rlbEmpty =>
      'Aún no hay nadie en la clasificación. ¡Sé el primero en dominar una receta!';

  @override
  String get rlbNoMastered =>
      'Aún no dominas ninguna receta, así que no estás en la clasificación.';

  @override
  String rlbMastered(int n) {
    return '$n dominadas';
  }

  @override
  String get rlbError =>
      'No se pudo cargar la clasificación, inténtalo más tarde.';

  @override
  String recipeMilestone(int n) {
    return '¡$n recetas dominadas: ganaste un accesorio!';
  }

  @override
  String get dqRecipe => 'Completa 1 sesión de práctica de recetas';

  @override
  String wqRecipeSessions(int n) {
    return 'Completa $n sesiones de práctica de recetas';
  }

  @override
  String wqRecipeLevels(int n) {
    return 'Sube de nivel $n recetas';
  }

  @override
  String get recipeHint => 'Pista (ver anuncio)';

  @override
  String get recipeHintNoCount =>
      'Usaste una pista: esta pregunta no cuenta para los niveles.';

  @override
  String get recipeDouble => 'Ver anuncio para duplicar las monedas';

  @override
  String get recipeDoubled => '¡Monedas de recompensa duplicadas!';

  @override
  String get recipeTitle => 'Recetas de bebidas';

  @override
  String get recipeEntryNote => 'Memoriza recetas y gana recompensas';

  @override
  String get recipeEntryButton => 'Jugar';

  @override
  String recipeMastered(int n, int total) {
    return 'Dominadas $n/$total';
  }

  @override
  String recipeDueToday(int n) {
    return '$n recetas por repasar hoy';
  }

  @override
  String get recipeAllDone =>
      '¡Todo repasado por hoy! Aún puedes practicar (no cuenta para los niveles).';

  @override
  String get recipePractice => 'Practicar';

  @override
  String get recipeBox0 => 'Nueva';

  @override
  String get recipeBox1 => 'Conocida';

  @override
  String get recipeBox2 => 'Aprendida';

  @override
  String get recipeBox3 => 'Dominada';

  @override
  String get recipeReviewToday => 'Repaso: hoy';

  @override
  String recipeReviewIn(int n) {
    return 'Repaso en $n días';
  }

  @override
  String recipeQMissing(String name) {
    return '¿Qué ingrediente falta en $name?';
  }

  @override
  String recipeQQuantity(String drink, String ingredient) {
    return '$drink: ¿cuánto $ingredient?';
  }

  @override
  String recipeQFull(String name) {
    return '¿Cuál es la receta correcta de $name?';
  }

  @override
  String get recipeCorrect => '¡Correcto!';

  @override
  String get recipeWrongShort =>
      'No exacto: la respuesta correcta está resaltada.';

  @override
  String recipeLevelUp(String box, String name) {
    return '¡$name alcanzó el nivel $box!';
  }

  @override
  String get recipePracticeOnly =>
      'Aún no toca repasarla: solo práctica, sin cambio de nivel.';

  @override
  String get recipeNext => 'Siguiente';

  @override
  String get recipeSeeResult => 'Ver resultados';

  @override
  String get recipeResultTitle => 'Resultados';

  @override
  String recipeScore(int correct, int total) {
    return '$correct/$total correctas';
  }

  @override
  String recipeLevelUps(int n) {
    return '$n recetas subieron de nivel';
  }

  @override
  String recipeRewardCash(String cash) {
    return 'Recompensa: +$cash monedas';
  }

  @override
  String recipeRewardBoth(String cash, int gems) {
    return 'Recompensa: +$cash monedas, +$gems 💎';
  }

  @override
  String get recipeAgain => 'Practicar de nuevo';

  @override
  String get recipeDone => 'Hecho';

  @override
  String get recipeDisclaimer =>
      'Las recetas son solo una referencia para el juego, no la receta oficial de ninguna marca.';

  @override
  String get recipeIngredients => 'Ingredientes';

  @override
  String walkerTipSnack(String amount) {
    return 'Un cliente dejó +$amount monedas de propina 🧋';
  }

  @override
  String get settingsEffects => 'Efectos visuales';

  @override
  String get settingsEffectsAuto => 'Automático (según el dispositivo)';

  @override
  String get settingsEffectsHigh => 'Alto';

  @override
  String get settingsEffectsMedium => 'Medio';

  @override
  String get settingsEffectsLow => 'Bajo (ahorra batería)';

  @override
  String get settingsEffectsOff => 'Desactivado';

  @override
  String get settingsReset => 'Reiniciar juego';

  @override
  String get settingsResetConfirm =>
      '¿Borrar todo el progreso y empezar de nuevo?';

  @override
  String get navHome => 'Inicio';

  @override
  String get navShop => 'Tienda';

  @override
  String get navPrestige => 'Prestigio';

  @override
  String get navAchievements => 'Logros';

  @override
  String get wheelName => 'Ruleta de la suerte 🎡';

  @override
  String get spinFree => 'Giro gratis';

  @override
  String get spinAd => 'Ver anuncio para girar';

  @override
  String storyChapterLabel(int n) {
    return 'Capítulo $n';
  }

  @override
  String get storyContinue => 'Continuar';

  @override
  String get storyChoosePrompt => 'Elige tu camino — no se puede deshacer:';

  @override
  String get storyLogTitle => 'Historia';

  @override
  String get storyLogLocked => 'Aún no desbloqueado';

  @override
  String storyUnlockWhen(String cond) {
    return 'Se desbloquea al: $cond';
  }

  @override
  String storyUnlockAfter(String chapter) {
    return 'Se desbloquea tras $chapter';
  }

  @override
  String storyCondFirst(String name) {
    return 'Primer $name';
  }

  @override
  String get storyCondRival => 'Derrota al rival';

  @override
  String storyCondAscension(int n, String name) {
    return '$name n.º $n';
  }

  @override
  String storyCondM3(int n, String game) {
    return 'Supera el nivel $n de $game';
  }

  @override
  String get rivalEventTitle => '¡El rival ataca!';

  @override
  String get rivalEventIgnore => 'Ignorar';

  @override
  String get rivalMeterAhead => 'Por delante';

  @override
  String get rivalMeterEven => 'Cara a cara';

  @override
  String get rivalMeterBehind => 'Perdiendo terreno';

  @override
  String get rivalResolvedSnack => 'Resuelto. El rival retrocede.';

  @override
  String get rivalIgnoredSnack => 'Lo dejas pasar — el rival gana terreno.';

  @override
  String get navArena => 'Arena';

  @override
  String get navCompete => 'Competir';

  @override
  String get arenaTitle => 'Arena';

  @override
  String get arenaIntro =>
      'Duelo 1v1 de 60 segundos — ¡gana quien consiga más Monedas!';

  @override
  String get arenaStartButton => 'Buscar rival';

  @override
  String get arenaModeTap => 'Carrera de toques';

  @override
  String get arenaModeMatch3 => 'Perlas que caen';

  @override
  String get arenaMatch3Intro =>
      'Combina 3 iguales durante 60 segundos: ¡gana quien puntúe más que su rival!';

  @override
  String get arenaMatch3Stuck => '¡No quedan movimientos!';

  @override
  String get arenaQueueWaiting => 'Buscando rival…';

  @override
  String get arenaCancelButton => 'Cancelar';

  @override
  String get arenaTapButton => 'Toca el vaso';

  @override
  String get arenaResolving => 'Cerrando la partida…';

  @override
  String arenaTierButton(String cost) {
    return 'Mejorar ×2 ($cost Monedas)';
  }

  @override
  String get arenaModeRecipe => 'Duelo de recetas';

  @override
  String get arenaRecipeIntro =>
      'Preparad los mismos 5 pedidos: gana quien sume más puntos. ¡Si ambos terminan antes, el duelo acaba al instante!';

  @override
  String get arenaRecipeStart => 'Empezar a preparar';

  @override
  String arenaRecipeProgress(int done, int theirs) {
    return 'Tú: $done/5 pedidos · Rival: $theirs/5';
  }

  @override
  String get arenaRecipeWaiting => '¡Listo! Esperando al rival…';

  @override
  String arenaTimeLeft(int seconds) {
    return 'Quedan ${seconds}s';
  }

  @override
  String arenaOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadores en línea',
      one: '1 jugador en línea',
    );
    return '$_temp0';
  }

  @override
  String get arenaYourScore => 'Tu puntuación';

  @override
  String get arenaOpponentScore => 'Rival';

  @override
  String get arenaGhostBadge =>
      '👻 Partida fantasma: compites contra la grabación de otro jugador. Menos recompensa y no cuenta para el ranking.';

  @override
  String get arenaResultWin => '¡Ganaste! 🎉';

  @override
  String get arenaResultLose => 'Perdiste';

  @override
  String get arenaResultDraw => 'Empate';

  @override
  String arenaResultReward(int gems) {
    return '+$gems 💎';
  }

  @override
  String get arenaCloseButton => 'Cerrar';

  @override
  String get redeemTitle => 'Canjear código de regalo';

  @override
  String get redeemHint => 'Ingresa el código';

  @override
  String get redeemButton => 'Canjear';

  @override
  String redeemSuccess(int gems) {
    return '¡Canjeado +$gems 💎!';
  }

  @override
  String get redeemAlreadyClaimed => 'Ya canjeaste este código';

  @override
  String get redeemInvalid => 'Código no válido';

  @override
  String get cloudSaveMenuTitle => 'Copia de seguridad';

  @override
  String cloudSaveMenuLinked(String email) {
    return 'Vinculado: $email';
  }

  @override
  String get cloudSaveMenuUnlinked =>
      'Sin vincular — podrías perder tu progreso si desinstalas';

  @override
  String get cloudSaveTitle => 'Copia de seguridad';

  @override
  String get cloudSaveIntro =>
      'Vincula un email para recuperar tu progreso si desinstalas o cambias de dispositivo.';

  @override
  String get cloudSaveEmailHint => 'Tu email';

  @override
  String get cloudSaveSendCode => 'Enviar código';

  @override
  String cloudSaveCodeSentTo(String email) {
    return 'Código de confirmación enviado a $email';
  }

  @override
  String get cloudSaveCheckSpam =>
      '¿No ves el correo? Revisa también la carpeta de Spam / Correo no deseado.';

  @override
  String get cloudSaveCodeHint => 'Código de confirmación';

  @override
  String get cloudSaveVerify => 'Verificar';

  @override
  String get cloudSaveChangeEmail => 'Usar otro email';

  @override
  String get cloudSaveResend => 'Reenviar código';

  @override
  String cloudSaveResendIn(int seconds) {
    return 'Reenviar código (${seconds}s)';
  }

  @override
  String get cloudSaveConflictTitle => 'Se encontró otro guardado en la nube';

  @override
  String cloudSaveConflictLocal(String amount) {
    return 'Este dispositivo: $amount Monedas de por vida';
  }

  @override
  String cloudSaveConflictCloud(String amount) {
    return 'En la nube: $amount Monedas de por vida';
  }

  @override
  String get cloudSaveRestoreButton => 'Restaurar desde la nube';

  @override
  String get cloudSaveKeepLocalButton => 'Conservar este dispositivo';

  @override
  String cloudSaveLinkedStatus(String email) {
    return 'Vinculado: $email';
  }

  @override
  String get cloudSaveDisconnect => 'Desvincular';

  @override
  String get cloudSaveRetry => 'Reintentar';

  @override
  String get leaderboardMenuTitle => 'Clasificación';

  @override
  String get leaderboardTitle => 'Clasificación';

  @override
  String get leaderboardNicknameIntro =>
      'Elige un nombre para la clasificación (puedes cambiarlo después):';

  @override
  String get leaderboardNicknameHint => 'Tu nombre';

  @override
  String get leaderboardSubmit => 'Confirmar';

  @override
  String leaderboardYourRank(int rank) {
    return 'Tu puesto: #$rank';
  }

  @override
  String leaderboardStars(String stars) {
    return '$stars ⭐';
  }

  @override
  String get leaderboardEmpty =>
      'Aún no hay nadie en la clasificación — ¡eres tú!';

  @override
  String leaderboardRewardSnack(int gems) {
    return '🎉 ¡Estás en un puesto alto! +$gems 💎';
  }

  @override
  String leaderboardRewardInfo(int top1, int top23, int top410) {
    return 'Top 1: $top1💎 · Top 2-3: $top23💎 · Top 4-10: $top410💎 — cada 24h mientras estés en el ranking';
  }

  @override
  String get leaderboardChangeName => 'Cambiar nombre';

  @override
  String get leaderboardRetry => 'Reintentar';

  @override
  String get storySpeedrunMenuTitle => 'Speedrun';

  @override
  String get storySpeedrunTitle => 'Clasificación de Speedrun';

  @override
  String get storySpeedrunNotCompletedYet =>
      'Aún no has terminado la historia — completa el Capítulo 18 para entrar en la clasificación.';

  @override
  String get storySpeedrunTabMain => 'Acto 1';

  @override
  String get storySpeedrunTabExt => 'Acto 2';

  @override
  String get storySpeedrunExtNotCompletedYet =>
      'Aún no has completado el Acto 2: termina el Capítulo 28 para entrar en la clasificación.';

  @override
  String get storySpeedrunTabExt2 => 'Acto 3';

  @override
  String get storySpeedrunExt2NotCompletedYet =>
      'Aún no has completado el Acto 3: termina el Capítulo 36 para entrar en la clasificación.';

  @override
  String get accessoryMenuTitle => 'Colección';

  @override
  String get collectionChip => 'Colección';

  @override
  String get accessoryInventoryTitle => 'Colección de accesorios';

  @override
  String accessoryInventoryOwned(int owned, int total) {
    return '$owned/$total conseguidos';
  }

  @override
  String get accessoryRarityCommon => 'Común';

  @override
  String get accessoryRarityRare => 'Raro';

  @override
  String get accessoryRarityEpic => 'Épico';

  @override
  String get accessoryRarityLegendary => 'Legendario';

  @override
  String get accessoryLbTitle => 'Clasificación de colección';

  @override
  String accessoryLbCount(int n) {
    return '$n accesorios';
  }

  @override
  String get accessoryLbTopTitle => 'Coleccionista';

  @override
  String get accessoryLbTitleKing => 'Rey de los Accesorios';

  @override
  String get accessoryLbTitleMaster => 'Maestro Coleccionista';

  @override
  String get accessoryLbEmpty =>
      'Nadie en la tabla todavía. ¡Consigue un accesorio y el primer puesto es tuyo!';

  @override
  String get accessoryLbNoOwned =>
      'Aún no tienes ningún accesorio — completa las 3 misiones diarias para tener una oportunidad.';

  @override
  String get accessoryLbError =>
      'No se pudo cargar la clasificación. Inténtalo más tarde.';

  @override
  String get accessoryMintLeaf => 'Hoja de menta';

  @override
  String get accessoryCupcake => 'Cupcake';

  @override
  String get accessoryCookie => 'Galleta';

  @override
  String get accessoryPottedPlant => 'Planta en maceta';

  @override
  String get accessoryCandle => 'Vela aromática';

  @override
  String get accessoryScarf => 'Bufanda';

  @override
  String get accessoryKite => 'Cometa de papel';

  @override
  String get accessoryCap => 'Gorra';

  @override
  String get accessorySeashell => 'Concha marina';

  @override
  String get accessoryMask => 'Máscara';

  @override
  String get accessoryDrum => 'Tamborcito';

  @override
  String get accessoryPalette => 'Paleta de colores';

  @override
  String get accessoryCrystalBall => 'Bola de cristal';

  @override
  String get accessoryLantern => 'Farol antiguo';

  @override
  String get accessoryUnicorn => 'Unicornio pequeño';

  @override
  String get accessoryDragon => 'Dragón pequeño';

  @override
  String get accessoryBalloon => 'Globo';

  @override
  String get accessoryBowtie => 'Lazo';

  @override
  String get accessorySunglasses => 'Gafas de sol';

  @override
  String get accessoryUmbrella => 'Paraguas pequeño';

  @override
  String get accessoryTeapot => 'Tetera pequeña';

  @override
  String get accessoryBell => 'Campanita';

  @override
  String get accessoryRibbon => 'Cinta';

  @override
  String get accessoryBookmark => 'Marcapáginas';

  @override
  String get accessoryWindChime => 'Campanilla de viento';

  @override
  String get accessoryClover => 'Trébol de cuatro hojas';

  @override
  String get accessoryBubble => 'Burbuja de jabón';

  @override
  String get accessorySticker => 'Pegatina';

  @override
  String get accessoryYarn => 'Ovillo de lana';

  @override
  String get accessoryFan => 'Abanico de papel';

  @override
  String get accessoryBasket => 'Cesta de mimbre';

  @override
  String get accessoryBead => 'Pulsera de cuentas';

  @override
  String get accessoryLadybug => 'Mariquita pequeña';

  @override
  String get accessoryKey => 'Llave antigua';

  @override
  String get accessoryDiamondStone => 'Piedra de diamante';

  @override
  String get accessoryMusicNote => 'Nota musical';

  @override
  String get accessoryTelescope => 'Telescopio';

  @override
  String get accessoryAnchor => 'Ancla';

  @override
  String get accessoryFeather => 'Pluma';

  @override
  String get accessoryHourglass => 'Reloj de arena';

  @override
  String get accessoryMap => 'Mapa antiguo';

  @override
  String get accessoryRing => 'Anillo pequeño';

  @override
  String get accessoryMagicWand => 'Varita mágica';

  @override
  String get accessoryTrident => 'Tridente';

  @override
  String get accessoryPeacock => 'Pavo real pequeño';

  @override
  String get accessoryComet => 'Cometa';

  @override
  String get accessoryButterfly => 'Mariposa de cristal';

  @override
  String get accessoryAngelWing => 'Ala de ángel';

  @override
  String get accessoryPhoenix => 'Fénix';

  @override
  String get accessoryGalaxy => 'Galaxia';

  @override
  String get accessoryDonut => 'Dona';

  @override
  String get accessoryLollipop => 'Piruleta';

  @override
  String get accessoryPretzel => 'Pretzel';

  @override
  String get accessoryIceCream => 'Cono de helado';

  @override
  String get accessoryStrawberry => 'Fresa';

  @override
  String get accessoryCherry => 'Cerezas';

  @override
  String get accessoryLemon => 'Limón';

  @override
  String get accessoryPeach => 'Durazno';

  @override
  String get accessoryPopcorn => 'Palomitas';

  @override
  String get accessoryHoneyPot => 'Tarro de miel';

  @override
  String get accessoryMilkGlass => 'Vaso de leche';

  @override
  String get accessoryTangerine => 'Mandarina';

  @override
  String get accessoryChestnut => 'Castaña';

  @override
  String get accessoryMapleLeaf => 'Hoja de arce';

  @override
  String get accessoryCompass => 'Brújula';

  @override
  String get accessoryRocket => 'Cohete';

  @override
  String get accessoryViolin => 'Violín';

  @override
  String get accessoryScroll => 'Pergamino';

  @override
  String get accessoryMicrophone => 'Micrófono';

  @override
  String get accessoryLotus => 'Loto';

  @override
  String get accessoryJellyfish => 'Medusa';

  @override
  String get accessoryCamera => 'Cámara';

  @override
  String get accessoryShield => 'Escudo';

  @override
  String get accessoryAmphora => 'Jarrón antiguo';

  @override
  String get accessoryRainbow => 'Arcoíris';

  @override
  String get accessoryFairy => 'Hada';

  @override
  String get accessoryDiscoBall => 'Bola disco';

  @override
  String get accessoryShiningStar => 'Estrella brillante';

  @override
  String get accessoryKraken => 'Kraken';

  @override
  String get accessoryThunderbolt => 'Rayo divino';

  @override
  String get accessoryIceCube => 'Cubito de hielo';

  @override
  String get accessoryCroissant => 'Cruasán';

  @override
  String get accessoryPancakes => 'Panqueques';

  @override
  String get accessoryWaffle => 'Gofre';

  @override
  String get accessoryBagel => 'Bagel';

  @override
  String get accessoryCakeSlice => 'Trozo de tarta';

  @override
  String get accessoryPie => 'Pastel';

  @override
  String get accessoryCandy => 'Caramelo';

  @override
  String get accessoryGrapes => 'Uvas';

  @override
  String get accessoryWatermelon => 'Sandía';

  @override
  String get accessoryPineapple => 'Piña';

  @override
  String get accessoryMango => 'Mango';

  @override
  String get accessoryKiwi => 'Kiwi';

  @override
  String get accessoryBanana => 'Plátano';

  @override
  String get accessoryApple => 'Manzana';

  @override
  String get accessoryTeddy => 'Osito de peluche';

  @override
  String get accessoryCrayon => 'Crayón';

  @override
  String get accessoryBucket => 'Cubo';

  @override
  String get accessoryGuitar => 'Guitarra';

  @override
  String get accessoryTrumpet => 'Trompeta';

  @override
  String get accessoryPiano => 'Piano';

  @override
  String get accessorySaxophone => 'Saxofón';

  @override
  String get accessoryBanjo => 'Banjo';

  @override
  String get accessoryMicroscope => 'Microscopio';

  @override
  String get accessoryRingedPlanet => 'Planeta con anillos';

  @override
  String get accessoryCrescentMoon => 'Luna creciente';

  @override
  String get accessoryBowArrow => 'Arco y flecha';

  @override
  String get accessoryMirror => 'Espejo';

  @override
  String get accessoryFerrisWheel => 'Noria';

  @override
  String get accessoryCarousel => 'Tiovivo';

  @override
  String get accessorySwan => 'Cisne';

  @override
  String get accessoryFlamingo => 'Flamenco';

  @override
  String get accessoryOwl => 'Búho';

  @override
  String get accessoryWhale => 'Ballena';

  @override
  String get accessoryCrown => 'Corona';

  @override
  String get accessoryCircusTent => 'Carpa de circo';

  @override
  String get accessoryPinata => 'Piñata';

  @override
  String get accessoryCastle => 'Castillo';

  @override
  String get accessoryGenie => 'Genio';

  @override
  String get accessoryVolcano => 'Volcán';

  @override
  String get accessoryCarrot => 'Zanahoria';

  @override
  String get accessoryCorn => 'Maíz';

  @override
  String get accessoryTomato => 'Tomate';

  @override
  String get accessoryAvocado => 'Aguacate';

  @override
  String get accessoryCoconut => 'Coco';

  @override
  String get accessoryBlueberries => 'Arándanos';

  @override
  String get accessoryPear => 'Pera';

  @override
  String get accessoryRiceBall => 'Onigiri';

  @override
  String get accessoryDumpling => 'Empanadilla';

  @override
  String get accessorySushi => 'Sushi';

  @override
  String get accessoryRamen => 'Ramen';

  @override
  String get accessoryTaco => 'Taco';

  @override
  String get accessoryPizza => 'Pizza';

  @override
  String get accessoryHotDog => 'Perrito caliente';

  @override
  String get accessoryFries => 'Patatas fritas';

  @override
  String get accessoryEgg => 'Huevo';

  @override
  String get accessoryBread => 'Pan';

  @override
  String get accessoryButter => 'Mantequilla';

  @override
  String get accessoryPuzzle => 'Pieza de puzle';

  @override
  String get accessoryDice => 'Dado';

  @override
  String get accessoryChessPawn => 'Peón de ajedrez';

  @override
  String get accessoryDart => 'Diana';

  @override
  String get accessoryBowling => 'Bolos';

  @override
  String get accessoryYoYo => 'Yoyó';

  @override
  String get accessoryRollerSkate => 'Patín';

  @override
  String get accessorySkateboard => 'Monopatín';

  @override
  String get accessorySatellite => 'Satélite';

  @override
  String get accessoryAlembic => 'Alambique';

  @override
  String get accessoryDna => 'ADN';

  @override
  String get accessoryTrophy => 'Trofeo';

  @override
  String get accessoryLeopard => 'Leopardo';

  @override
  String get accessoryElephant => 'Elefante';

  @override
  String get accessoryPanda => 'Panda';

  @override
  String get accessoryGiraffe => 'Jirafa';

  @override
  String get accessoryTurtle => 'Tortuga';

  @override
  String get accessoryKoala => 'Koala';

  @override
  String get accessoryPenguin => 'Pingüino';

  @override
  String get accessorySauropod => 'Saurópodo';

  @override
  String get accessoryMermaid => 'Sirena';

  @override
  String get accessoryEagle => 'Águila';

  @override
  String get marketTitle => 'Mercado de accesorios';

  @override
  String get marketTabBrowse => 'Mercado';

  @override
  String get marketTabMine => 'Mío';

  @override
  String get marketRecentSalesHeader => 'Vendido recientemente';

  @override
  String get marketMerchantTitle => 'Comerciante semanal';

  @override
  String get marketFilterAll => 'Todos';

  @override
  String get marketFilterMissing => 'Faltan';

  @override
  String get marketSortPriceAsc => 'Menor precio';

  @override
  String get marketBadgeNew => 'NUEVO';

  @override
  String marketNeedMore(int n) {
    return 'Faltan $n Monedas de Mercado';
  }

  @override
  String get marketNoFilterResults => 'Ningún artículo coincide con el filtro.';

  @override
  String accessoryRevealNew(String name) {
    return '¡Nuevo accesorio: $name!';
  }

  @override
  String accessoryRevealDuplicate(String name, int gems) {
    return '$name repetido: +$gems 💎 y una copia extra para vender en el Mercado';
  }

  @override
  String accessoryEquipHint(int n, int max) {
    return 'Exhibidos $n/$max: toca un objeto que tengas para mostrarlo junto a la taza';
  }

  @override
  String accessoryEquipFull(int max) {
    return 'Exhibición llena ($max): quita uno primero';
  }

  @override
  String get accessoryFlairHint =>
      'Mantén pulsado un objeto para usarlo como insignia del ranking';

  @override
  String accessoryFlairSet(String name) {
    return '$name es ahora tu insignia del ranking';
  }

  @override
  String get accessoryFlairCleared => 'Insignia del ranking quitada';

  @override
  String get accessoryFlairFailed =>
      'No se pudo poner la insignia: objeto sin sincronizar o sin conexión';

  @override
  String get marketStarterTitle => 'Pack inicial del Mercado';

  @override
  String get marketStarterBody =>
      'Recibe 1 accesorio Común + 1 repetido para vender + 10 Monedas de Mercado. Solo una vez.';

  @override
  String get marketStarterClaim => 'Reclamar';

  @override
  String get marketStarterDone => '¡Pack inicial reclamado! Mira tu Colección.';

  @override
  String get marketStarterErrCap =>
      'Hoy se agotaron los regalos en todo el servidor — vuelve mañana.';

  @override
  String get marketStarterErrNet =>
      'No se pudo reclamar: revisa tu conexión e inténtalo de nuevo.';

  @override
  String get marketIntroTitle => '¡Bienvenido al Mercado!';

  @override
  String get marketIntroStep1 =>
      '1. Convierte 💎 o monedas en Monedas de Mercado (botón Convertir): solo sirven en el Mercado y no se pueden convertir de vuelta.';

  @override
  String get marketIntroStep2 =>
      '2. Compra accesorios que otros jugadores pongan a la venta para completar tu colección.';

  @override
  String get marketIntroStep3 =>
      '3. Vende repetidos en la pestaña Mis objetos. La comisión es solo del 1%.';

  @override
  String get marketIntroOk => 'Entendido';

  @override
  String get collectionTitle10 => 'Coleccionista';

  @override
  String get collectionTitle25 => 'Aficionado';

  @override
  String get collectionTitle40 => 'Coleccionista experto';

  @override
  String get collectionTitle50 => 'Leyenda del coleccionismo';

  @override
  String get collectionTitle80 => 'Maestro coleccionista';

  @override
  String get collectionTitle100 => 'Gran coleccionista';

  @override
  String get collectionTitle120 => 'Rey de la colección';

  @override
  String get collectionTitle140 => 'Sabio coleccionista';

  @override
  String get collectionTitle160 => 'Deidad de la colección';

  @override
  String collectionTitleLabel(String title) {
    return 'Título: $title';
  }

  @override
  String collectionMilestoneClaim(int coins) {
    return 'Reclamar +$coins';
  }

  @override
  String collectionMilestoneLocked(int count, int coins) {
    return '$count objetos · $coins Monedas de Mercado';
  }

  @override
  String collectionMilestoneDone(int coins) {
    return '¡Recibiste $coins Monedas de Mercado y un nuevo título!';
  }

  @override
  String get collectionMilestoneErrNet =>
      'No se pudo reclamar: revisa tu conexión e inténtalo de nuevo.';

  @override
  String get collectionSetsTitle => 'Colecciones';

  @override
  String get seasonTitle => 'Pase de Temporada';

  @override
  String seasonEntrySub(int days, int tier) {
    return 'Quedan $days días · nivel $tier/30';
  }

  @override
  String seasonTierLine(int max, int tier) {
    return 'Nivel $tier/$max';
  }

  @override
  String seasonDaysLeft(int days) {
    return 'Quedan $days días';
  }

  @override
  String seasonHint(int cap) {
    return 'Gana XP con misiones, minijuegos, la Mazmorra del Gremio y la Arena (hasta $cap XP/día). El progreso se reinicia cada temporada: ¡reclama tus premios!';
  }

  @override
  String get seasonFreeTrack => 'Gratis';

  @override
  String get seasonPremiumTrack => 'Premium';

  @override
  String seasonBuyPremium(int gems) {
    return 'Desbloquear Premium · $gems 💎';
  }

  @override
  String get seasonPremiumOwned => '✓ Premium desbloqueado';

  @override
  String get seasonPremiumBought => '¡Premium desbloqueado!';

  @override
  String get seasonNotEnoughGems => 'No tienes suficientes 💎';

  @override
  String get seasonLbTitle => 'Ranking del Pase';

  @override
  String get friendsTitle => 'Amigos';

  @override
  String get friendsTabList => 'Amigos';

  @override
  String get friendsTabRequests => 'Solicitudes';

  @override
  String get friendsTabAdd => 'Añadir';

  @override
  String get friendsTabRank => 'Ranking';

  @override
  String get friendsEmpty =>
      'Aún no tienes amigos. Usa la pestaña Añadir para buscar por apodo.';

  @override
  String get friendsGiftSend => '🎁 Enviar regalo';

  @override
  String get friendsGiftSentToday => 'Enviado hoy';

  @override
  String friendsGiftSentSnack(String xu) {
    return '¡Regalo enviado! Recibes +$xu monedas';
  }

  @override
  String friendsGiftWaiting(int n) {
    return '$n regalos de amigos te esperan';
  }

  @override
  String get friendsGiftClaim => 'Recibir';

  @override
  String friendsGiftClaimedSnack(int n, String xu) {
    return 'Recibidos $n regalos: +$xu monedas';
  }

  @override
  String get friendsRemove => 'Eliminar amigo';

  @override
  String friendsRemoveConfirm(String name) {
    return '¿Eliminar a $name de tus amigos?';
  }

  @override
  String get friendsRequestsEmpty => 'No hay solicitudes.';

  @override
  String get friendsAccept => 'Aceptar';

  @override
  String get friendsDecline => 'Rechazar';

  @override
  String friendsAccepted(String name) {
    return 'Ahora eres amigo de $name';
  }

  @override
  String get friendsSearchHint => 'Escribe el apodo exacto';

  @override
  String get friendsSearchButton => 'Buscar';

  @override
  String get friendsSearchEmpty =>
      'No se encontró a nadie. El apodo debe coincidir exactamente (sin distinguir mayúsculas) y el jugador debe haber vinculado un correo.';

  @override
  String get friendsAddButton => 'Añadir amigo';

  @override
  String get friendsRequestSent => 'Solicitud enviada';

  @override
  String get friendsAlready => 'Ya sois amigos';

  @override
  String friendsStage(int n) {
    return 'Etapa $n';
  }

  @override
  String get friendsErrLimit =>
      'Tu lista de amigos o solicitudes está llena (máx. 50 amigos, 30 solicitudes pendientes).';

  @override
  String get friendsErrNotFound => 'Jugador no encontrado.';

  @override
  String get friendsErrAlreadySent => 'Hoy ya enviaste un regalo a este amigo.';

  @override
  String get friendsErrNetwork => 'No se pudo conectar, inténtalo más tarde.';

  @override
  String get friendsRetry => 'Reintentar';

  @override
  String get friendsRankIncome => 'Ingresos';

  @override
  String get friendsRankSeason => 'Pase de Temporada';

  @override
  String get friendsRankOrders => 'Preparar por pedido';

  @override
  String get friendsRankMe => '(tú)';

  @override
  String get friendsRankEmpty => 'Añade amigos para competir con ellos.';

  @override
  String friendShopTitle(String name) {
    return 'La tienda de $name';
  }

  @override
  String get friendShopDisplay => 'En exposición';

  @override
  String get friendShopDisplayEmpty => 'Aún no exhibe nada.';

  @override
  String get friendShopDecor => 'Decoración';

  @override
  String get friendShopCollection => 'Colección';

  @override
  String get friendShopProfile => 'Perfil';

  @override
  String get worldBossTitle => 'Jefe Mundial';

  @override
  String get worldBossHow =>
      'El jefe semanal solo aparece el DOMINGO (UTC), pero paga muy bien. Ese día, cada toque, segundo sin conexión y punto de Receta se convierte en daño. Cada 20% de vida roto desbloquea premios para todos (💎 + monedas). ¡Derrótalo y gana un cofre de accesorios!';

  @override
  String worldBossHp(String cur, String max) {
    return '$cur / $max de vida';
  }

  @override
  String worldBossMine(String dmg) {
    return 'Tu daño: $dmg';
  }

  @override
  String worldBossRank(int rank) {
    return 'Puesto #$rank';
  }

  @override
  String worldBossPlayers(int n) {
    return '$n luchadores';
  }

  @override
  String worldBossEndsIn(String time) {
    return 'El jefe se va en $time';
  }

  @override
  String worldBossOpensIn(String time) {
    return 'El jefe aparece en $time (domingo)';
  }

  @override
  String get worldBossGuideTitle => 'Guía';

  @override
  String get worldBossGuideClose => 'Cerrar';

  @override
  String get worldBossTabRewards => 'Premios';

  @override
  String worldBossGuideSources(
    int tap,
    int off,
    int rec,
    int ad,
    int adMax,
    int auto,
  ) {
    return 'Fuentes de daño:\n👆 Tocar al jefe o la taza: $tap por toque\n💤 Tiempo sin conexión: 1 de daño cada $off segundos\n📖 Puntos de Receta: $rec cada uno\n📺 Ver un anuncio: +$ad (máx. $adMax/día)\n⚡ Ataque automático: +$auto por hora';
  }

  @override
  String worldBossGuideRules(int n) {
    return 'Necesitas al menos $n de daño para reclamar premios. Cada golpe cuenta para el jefe diario y el semanal; el semanal solo abre el domingo (UTC) y el diario se reinicia a las 0:00 UTC.';
  }

  @override
  String worldBossPhase(int pct) {
    return 'Hito del $pct% de vida';
  }

  @override
  String get worldBossClaim => 'Reclamar';

  @override
  String get worldBossClaimed => 'Reclamado';

  @override
  String get worldBossLocked => 'Aún no';

  @override
  String worldBossNeedDamage(int dmg) {
    return 'Haz al menos $dmg de daño para reclamar';
  }

  @override
  String get worldBossBoard => 'Mayor daño';

  @override
  String get worldBossBoardEmpty => 'Nadie ha atacado aún. ¡Sé el primero!';

  @override
  String worldBossClaimedSnack(int gems) {
    return '¡$gems 💎 del Jefe Mundial!';
  }

  @override
  String get worldBossHit => '¡Atacar!';

  @override
  String get worldBossDefeated => '¡El jefe cayó! 🎉';

  @override
  String get worldBossAutoTitle => '🤖 Ataque automático';

  @override
  String worldBossAutoDesc(int n) {
    return 'Ataca solo cada hora (+$n de daño/hora) hasta que termine la semana, incluso con la app cerrada.';
  }

  @override
  String worldBossAutoBuy(int gems) {
    return 'Activar esta semana · 💎 $gems';
  }

  @override
  String get worldBossAutoOn => 'Activo hasta que termine la semana ✓';

  @override
  String get worldBossAutoSnack => '¡Ataque automático activado esta semana!';

  @override
  String get worldBossNotEnoughGems => 'No tienes suficientes 💎.';

  @override
  String worldBossAdButton(int dmg, int left, int max) {
    return '📺 Ver un anuncio +$dmg de daño ($left/$max)';
  }

  @override
  String worldBossAdSnack(int dmg) {
    return '¡+$dmg de daño al jefe! 💥';
  }

  @override
  String get worldBossAdNone => 'Hoy ya no quedan anuncios.';

  @override
  String get worldBossDailyName => '🧟 El Monstruo de Frankenstein';

  @override
  String get worldBossTabDay => 'Jefe diario';

  @override
  String get worldBossTabWeek => 'Jefe semanal';

  @override
  String worldBossDayXu(int min) {
    return '$min min de ingresos';
  }

  @override
  String get worldBossDayHow =>
      'El jefe diario es más pequeño y cambia cada día (0:00 UTC). Todo el daño cuenta para el jefe diario Y el semanal. Rompe hitos para ganar ingresos; derrótalo para 💎.';

  @override
  String worldBossDayClaimedSnack(String xu) {
    return '¡$xu monedas del jefe diario!';
  }

  @override
  String get worldBossName0 => '🐺 Lobo de Perlas';

  @override
  String get worldBossName1 => '🐺 Lobo de Azúcar Moreno';

  @override
  String get worldBossName2 => '🐺 Lobo de Matcha';

  @override
  String get worldBossName3 => '🐺 Lobo del Té Amargo';

  @override
  String get worldBossName4 => '🐺 Lobo Lechero';

  @override
  String get worldBossName5 => '🐺 Lobo de Gelatina de Coco';

  @override
  String get worldBossName6 => '🐺 Lobo de Fuego y Chile';

  @override
  String get worldBossName7 => '🐺 Lobo Rey del Boba';

  @override
  String get branchTitle => 'Sucursales';

  @override
  String get branchIntro =>
      'Abre sucursales en ciudades del mundo: cada una genera ingresos sola (hasta 8 horas, incluso sin conexión) como parte de los ingresos de tu tienda. Toca Cobrar: ¡a veces hay hora punta ×3!';

  @override
  String get branchCollectAll => 'Cobrar';

  @override
  String branchPendingTotal(String xu) {
    return 'En espera: $xu monedas';
  }

  @override
  String branchCollected(String xu) {
    return '¡Cobraste $xu monedas de tus sucursales!';
  }

  @override
  String branchRush(int n) {
    return '¡Hora punta ×3 en $n sucursal(es)! 🔥';
  }

  @override
  String get branchSetsTitle => 'Colecciones de sucursales';

  @override
  String get branchSetsHint =>
      'Abre todas las sucursales de un continente y luego súbelas al máximo (doble premio). Cada nivel se reclama una vez.';

  @override
  String get branchSetAll => 'Mundial';

  @override
  String get branchSetTier1 => 'Todas abiertas';

  @override
  String get branchSetTier2 => 'Nivel máx.';

  @override
  String branchSetReward(int gems, String hours) {
    return '$gems 💎 + ${hours}h de ingresos';
  }

  @override
  String get branchSetClaim => 'Reclamar';

  @override
  String branchSetClaimed(int gems) {
    return '¡Reclamaste $gems 💎!';
  }

  @override
  String get branchManagerTitle => 'Gerente de sucursales';

  @override
  String branchManagerDesc(int mins, int hours) {
    return 'Recoge automáticamente todas las sucursales cada $mins min mientras juegas y guarda hasta $hours h cuando no estás.';
  }

  @override
  String branchManagerActive(int days) {
    return 'Quedan unos $days día(s) de contrato.';
  }

  @override
  String get branchManagerNone => 'Sin gerente contratado.';

  @override
  String branchManagerHire(int days, int gems) {
    return 'Contratar $days días · $gems 💎';
  }

  @override
  String get branchManagerFail =>
      'No hay 💎 suficientes o el contrato ya está en el máximo de 30 días.';

  @override
  String get branchEvent0 => 'Festival';

  @override
  String get branchEvent1 => 'Grupo de turistas';

  @override
  String get branchEvent2 => 'Visita de una estrella';

  @override
  String branchEventBody(String type, String hours) {
    return '¡$type! Llévate $hours h de ingresos (termina en unas horas).';
  }

  @override
  String get branchEventClaim => 'Reclamar';

  @override
  String branchEventClaimed(String xu) {
    return '¡$xu monedas del evento!';
  }

  @override
  String get branchSpecTitle => 'Especialidad (nivel máx.)';

  @override
  String get branchSpecExport => '🚢 Exportación: +25% al recoger';

  @override
  String get branchSpecTourism => '🧳 Turismo: +20% de hora punta';

  @override
  String branchSpecRespec(int gems) {
    return 'La primera elección es gratis; cambiar cuesta $gems 💎.';
  }

  @override
  String get branchSpecFail => 'No hay 💎 suficientes para cambiar.';

  @override
  String get branchSkinTitle => 'Tema del mapa';

  @override
  String get branchSkin0 => 'Clásico';

  @override
  String get branchSkin1 => 'Invierno';

  @override
  String get branchSkin2 => 'Año Nuevo Lunar';

  @override
  String get branchSkin3 => 'Cerezo en flor';

  @override
  String get branchQuestTitle => 'Misiones de sucursales';

  @override
  String get branchQuestHint =>
      'Se reinicia a diario (0:00 UTC). La recogida automática del gerente no cuenta.';

  @override
  String branchQuest0(int n) {
    return 'Recoge ingresos $n veces';
  }

  @override
  String branchQuest1(int n) {
    return 'Consigue hora punta $n veces';
  }

  @override
  String branchQuest2(int n) {
    return 'Mejora sucursales $n veces';
  }

  @override
  String branchQuest3(int n) {
    return 'Reclama $n evento de sucursal';
  }

  @override
  String get branchQuestAll => 'Completa las 4 misiones';

  @override
  String branchEmpireBonus(int lvl, String pct) {
    return 'Niveles de sucursales $lvl → +$pct% de ingresos de la tienda principal (se conservan al franquiciar)';
  }

  @override
  String prestigeBranchKept(int lvl, String pct) {
    return '✅ Las sucursales se CONSERVAN (niveles $lvl → +$pct% de ingresos).';
  }

  @override
  String branchStallsTitle(int pct) {
    return 'Puestos (+$pct% de ingresos por nivel)';
  }

  @override
  String get branchStall0 => 'Puesto de té';

  @override
  String get branchStall1 => 'Puesto de toppings';

  @override
  String get branchStall2 => 'Reparto';

  @override
  String branchStallLocked(int lvl) {
    return 'requiere sucursal nivel $lvl';
  }

  @override
  String get branchLbTitle => 'Ranking de sucursales';

  @override
  String get branchLbEmpty =>
      'Nadie en el ranking de sucursales aún. Abre tu primera sucursal y vuelve a abrir el ranking (requiere cuenta con email vinculado).';

  @override
  String branchLbRow(int lvl, int open, int total) {
    return '$lvl niv. · $open/$total ciudades';
  }

  @override
  String branchRouteBtn(int n) {
    return 'Rutas ($n)';
  }

  @override
  String get branchRouteTitle => 'Rutas comerciales';

  @override
  String branchRouteDesc(int same, int cross, int max) {
    return 'Une 2 sucursales abiertas: ambas recaudan +$same% por nivel (+$cross% entre continentes, precio doble). Cada sucursal tiene máx. $max rutas.';
  }

  @override
  String get branchRouteNone => 'Aún no hay rutas.';

  @override
  String branchRouteLevel(int level, int max, int pct) {
    return 'Nivel $level/$max · +$pct% de ingresos en ambas';
  }

  @override
  String get branchRouteNewTitle => 'Abrir una ruta nueva';

  @override
  String get branchRoutePickA => 'Desde';

  @override
  String get branchRoutePickB => 'Hasta';

  @override
  String branchRouteOpen(String cost) {
    return 'Abrir ruta · $cost monedas';
  }

  @override
  String branchRouteUpgrade(String cost) {
    return 'Mejorar · $cost monedas';
  }

  @override
  String get branchRouteMax => 'Máx.';

  @override
  String get branchRouteFail => 'Faltan monedas o no se puede unir.';

  @override
  String get branchNothing => 'Aún no hay nada que cobrar.';

  @override
  String branchLevel(int lvl, int max) {
    return 'Nivel $lvl/$max';
  }

  @override
  String branchRate(String pct) {
    return '+$pct% de ingresos/s';
  }

  @override
  String branchPending(String xu) {
    return 'Pendiente: $xu monedas';
  }

  @override
  String get branchFull => '¡Lleno! Cobra antes de perderlo.';

  @override
  String branchOpen(String cost) {
    return 'Abrir · $cost';
  }

  @override
  String branchUpgrade(String cost) {
    return 'Mejorar · $cost';
  }

  @override
  String branchPayback(String time) {
    return 'Retorno ~$time';
  }

  @override
  String get branchMaxed => 'Máximo';

  @override
  String branchNeedStage(int stage) {
    return 'Llega a la etapa $stage para abrir';
  }

  @override
  String branchGala(String xu) {
    return '¡Gran inauguración! $xu monedas 🎉';
  }

  @override
  String get branchNotEnough => 'No tienes monedas suficientes.';

  @override
  String get branchCitySaigon => 'Saigón';

  @override
  String get branchCityHanoi => 'Hanói';

  @override
  String get branchCityTokyo => 'Tokio';

  @override
  String get branchCitySeoul => 'Seúl';

  @override
  String get branchCityBangkok => 'Bangkok';

  @override
  String get branchCityParis => 'París';

  @override
  String get branchCityNewyork => 'Nueva York';

  @override
  String get branchCityDubai => 'Dubái';

  @override
  String get branchCityDanang => 'Da Nang';

  @override
  String get branchCitySingapore => 'Singapur';

  @override
  String get branchCityHongkong => 'Hong Kong';

  @override
  String get branchCitySydney => 'Sídney';

  @override
  String get branchCityIstanbul => 'Estambul';

  @override
  String get branchCityLondon => 'Londres';

  @override
  String get branchCityRio => 'Río de Janeiro';

  @override
  String get branchCityCairo => 'El Cairo';

  @override
  String get branchCityMoon => 'La Luna';

  @override
  String branchCount(int n, int total) {
    return '$n/$total sucursales abiertas';
  }

  @override
  String branchPerkCap(String v) {
    return 'Almacén +$v h';
  }

  @override
  String branchPerkRush(String v) {
    return 'Prob. de hora punta +$v%';
  }

  @override
  String branchPerkCollect(String v) {
    return 'Cobro +$v% monedas';
  }

  @override
  String branchPerkDiscount(String v) {
    return 'Precios de sucursal −$v%';
  }

  @override
  String branchPerkRate(String v) {
    return 'Ingresos de todas las sucursales +$v%';
  }

  @override
  String get branchPerkMax => 'al nivel máximo';

  @override
  String get branchPerkHint =>
      'Cada sucursal tiene un efecto distintivo que crece con su nivel (completo en el 10) y se acumula entre ciudades.';

  @override
  String get branchViewMap => 'Mapa';

  @override
  String get branchViewList => 'Lista';

  @override
  String get branchContAsia => 'Asia';

  @override
  String get branchContEurope => 'Europa';

  @override
  String get branchContAfrica => 'África';

  @override
  String get branchContNorthAmerica => 'Norteamérica';

  @override
  String get branchContSouthAmerica => 'Sudamérica';

  @override
  String get branchContOceania => 'Oceanía';

  @override
  String get raidTab => 'Asaltos';

  @override
  String raidIntro(int n) {
    return '¡Envía un asalto a la tienda de un amigo! El resultado depende del poder de la tienda (objetos expuestos + etapa) y la suerte. Nadie pierde monedas: si ganas, premio grande; si te bloquean, el defensor gana. $n asaltos al día, uno por amigo.';
  }

  @override
  String raidLeft(int n) {
    return 'Quedan $n asaltos hoy';
  }

  @override
  String get raidButton => 'Asaltar';

  @override
  String raidPower(int n) {
    return 'Poder de la tienda: $n';
  }

  @override
  String raidChance(int pct) {
    return 'Probabilidad de ganar ~$pct%';
  }

  @override
  String raidWin(String xu) {
    return '¡Asalto exitoso! 🎉 +$xu monedas';
  }

  @override
  String raidBlocked(String xu) {
    return '¡Bloqueado! 🛡️ Consuelo +$xu monedas';
  }

  @override
  String raidLogWin(String name) {
    return '$name asaltó tu tienda con éxito';
  }

  @override
  String raidLogBlocked(String name) {
    return '¡Bloqueaste a $name! 🛡️';
  }

  @override
  String get raidLogEmpty => 'Nadie ha asaltado tu tienda aún.';

  @override
  String raidClaimDefense(int n) {
    return 'Reclamar premios de defensa ($n)';
  }

  @override
  String raidDefenseSnack(String xu) {
    return '¡$xu monedas por defender!';
  }

  @override
  String get friendsErrRaidLimit => 'No quedan asaltos hoy.';

  @override
  String get friendsErrRaidAlready => 'Ya asaltaste esta tienda hoy.';

  @override
  String get seasonLbEmpty =>
      'Nadie en el ranking de esta temporada. Gana XP del Pase y vuelve a abrir para aparecer (requiere cuenta vinculada por email).';

  @override
  String get playerTitleChampion => 'Campeón de Temporada';

  @override
  String get playerTitleChampionHint => 'Reclama un premio top 3 del Pase';

  @override
  String get seasonRewardTitle => 'Premio de la temporada pasada';

  @override
  String seasonRewardLine(int rank) {
    return '¡Terminaste #$rank en el ranking del Pase de la temporada pasada!';
  }

  @override
  String seasonRewardClaim(int gems) {
    return 'Reclamar $gems 💎';
  }

  @override
  String seasonRewardGot(int gems) {
    return '¡Recibiste $gems 💎 de premio de temporada!';
  }

  @override
  String get seasonRewardFail =>
      'No se pudo reclamar el premio. Inténtalo luego.';

  @override
  String get seasonItemsTitle =>
      'Exclusivos del Pase (nivel 20 gratis · nivel 30 Premium)';

  @override
  String get accessorySeasonSakura => 'Sakura de Temporada';

  @override
  String get accessorySeasonPaperLantern => 'Farol de Papel de Temporada';

  @override
  String get accessorySeasonSunflower => 'Girasol de Temporada';

  @override
  String get accessorySeasonIsland => 'Isla Tropical de Temporada';

  @override
  String get accessorySeasonAutumnLeaf => 'Hoja de Otoño de Temporada';

  @override
  String get accessorySeasonMoonView => 'Contemplación de la Luna de Temporada';

  @override
  String get accessorySeasonSnowflake => 'Copo de Nieve de Temporada';

  @override
  String get accessorySeasonMountain => 'Cima de Temporada';

  @override
  String seasonGot(String text) {
    return 'Recibiste $text';
  }

  @override
  String get dailyItemTitle => 'Objeto del día';

  @override
  String get dailyItemNew => 'Nuevo para tu colección';

  @override
  String get dailyItemOwned => 'Ya lo tienes — recibirás un repuesto';

  @override
  String collectionSetDone(int coins) {
    return '¡Recibiste $coins monedas del Mercado por la colección!';
  }

  @override
  String marketPriceLast(int n) {
    return 'Última venta: $n';
  }

  @override
  String marketPriceLowest(int n) {
    return 'Más barato ahora: $n';
  }

  @override
  String marketPriceAvg(int n) {
    return 'Prom. 7 días: $n';
  }

  @override
  String get marketWishAdd => 'Añadir a la lista de deseos';

  @override
  String get marketWishRemove => 'Quitar de la lista de deseos';

  @override
  String marketWishFull(int max) {
    return 'Lista de deseos llena ($max objetos)';
  }

  @override
  String marketFeeFreeNote(int proceeds) {
    return 'Gratis en fin de semana: recibes las $proceeds Monedas de Mercado completas';
  }

  @override
  String get marketWeekendBanner =>
      '🎉 Fin de semana: ¡comisión 0% y más probabilidad de accesorios raros!';

  @override
  String collectionPeekTitle(String name) {
    return 'Colección de $name';
  }

  @override
  String get collectionPeekError =>
      'No se pudo cargar la colección — inténtalo más tarde.';

  @override
  String get collectionShareTooltip => 'Presumir colección';

  @override
  String collectionShareText(int owned, int total, String items) {
    return '¡He coleccionado $owned/$total accesorios en Boba Empire! $items';
  }

  @override
  String get collectionShareCopied =>
      'Copiado — ¡pégalo en un chat para presumir!';

  @override
  String get collectionCardTitle => 'Tarjeta de colección';

  @override
  String get collectionShareImage => 'Compartir imagen';

  @override
  String get collectionShareCopy => 'Copiar texto';

  @override
  String get collectionShareFailed =>
      'No se pudo compartir: prueba a copiar el texto.';

  @override
  String whatsNewTitle(String version) {
    return 'Novedades de $version';
  }

  @override
  String get whatsNewTodo =>
      '👉 La pantalla principal sugiere lo mejor que puedes hacer, a un toque';

  @override
  String get whatsNewStage4 =>
      '⭐ La etapa 4 cuesta 5 veces menos, con aviso cuando conviene el Prestigio';

  @override
  String get whatsNewFestivals =>
      '🎉 Llegan 3 festivales nuevos con 12 accesorios exclusivos: Songkran, Día del Bubble Tea y Festival de verano';

  @override
  String get whatsNewLater => 'Después';

  @override
  String get whatsNewOpen => 'Probar';

  @override
  String marketWallet(int n) {
    return '$n Monedas de Mercado';
  }

  @override
  String get marketError =>
      'No se pudo cargar el mercado. Inténtalo más tarde.';

  @override
  String get marketEmptyBrowse => 'Todavía nadie ha puesto nada a la venta.';

  @override
  String get marketBuyButton => 'Comprar';

  @override
  String get marketBoughtToast => '¡Comprado!';

  @override
  String marketConfirmBuy(int price) {
    return '¿Comprar por $price Monedas de Mercado?';
  }

  @override
  String marketPriceTag(int price) {
    return '$price Monedas de Mercado';
  }

  @override
  String get marketMyListingsHeader => 'Tus publicaciones';

  @override
  String get marketEmptyMine => 'Aún no has puesto nada a la venta.';

  @override
  String marketExpiresIn(String t) {
    return 'Caduca en $t';
  }

  @override
  String marketListExpiryNote(int days) {
    return 'Los anuncios duran como máximo $days días; al caducar, el objeto vuelve a tu inventario.';
  }

  @override
  String marketExpiredToast(int n) {
    return '$n anuncio(s) caducado(s) devuelto(s) a tu inventario.';
  }

  @override
  String get swapTab => 'Trueques';

  @override
  String get swapCreate => 'Crear oferta';

  @override
  String get swapCreateOk => 'Publicar oferta';

  @override
  String swapIntro(int days) {
    return 'Cambia un objeto por otro con otros jugadores, sin Monedas del Mercado. Tu objeto se guarda hasta que alguien acepte (hasta $days días; si caduca vuelve a tu inventario).';
  }

  @override
  String get swapEmpty => 'Aún no hay ofertas de trueque. ¡Crea la primera!';

  @override
  String get swapMine => 'Mis ofertas de trueque';

  @override
  String get swapMineEmpty => 'No has publicado ofertas.';

  @override
  String get swapGive => 'Das';

  @override
  String get swapWant => 'Quieres';

  @override
  String get swapAccept => 'Cambiar';

  @override
  String get swapNeedItem => 'Falta el objeto';

  @override
  String get swapCancel => 'Cancelar';

  @override
  String get swapPickGive => 'Elige el objeto que das';

  @override
  String get swapPickWant => 'Elige el objeto que quieres';

  @override
  String get swapPickSearch => 'Buscar por nombre';

  @override
  String get swapPickNone => 'No hay objetos.';

  @override
  String swapMaxNote(int n) {
    return 'Hasta $n ofertas a la vez.';
  }

  @override
  String get swapConfirmTitle => 'Confirmar trueque';

  @override
  String swapConfirmBody(String give, String want) {
    return '¿Recibes $give y das $want?';
  }

  @override
  String get swapCreatedToast => '¡Oferta de trueque publicada!';

  @override
  String swapDoneToast(String name) {
    return '¡Trueque hecho! Recibiste $name.';
  }

  @override
  String get swapCancelledToast =>
      'Oferta cancelada, el objeto volvió a tu inventario.';

  @override
  String swapCollectedToast(int n) {
    return '$n objeto(s) de trueques volvieron a tu inventario.';
  }

  @override
  String get swapErrNotOwned =>
      'No tienes este objeto (reabre el Mercado para sincronizar).';

  @override
  String get swapErrNotOwnedWant => 'No tienes el objeto que piden.';

  @override
  String swapErrTooMany(int n) {
    return 'Tienes demasiadas ofertas abiertas (máx. $n).';
  }

  @override
  String get swapErrNotOpen =>
      'Esta oferta acaba de aceptarse o cancelarse; la lista se actualizó.';

  @override
  String get swapErrOwn => 'No puedes aceptar tu propia oferta.';

  @override
  String get swapErrInvalid => 'Oferta no válida.';

  @override
  String get swapErrNetwork => 'No se pudo conectar, inténtalo más tarde.';

  @override
  String get marketCancelButton => 'Cancelar publicación';

  @override
  String get marketCancelledToast => 'Publicación cancelada.';

  @override
  String marketExtendButton(int days) {
    return 'Ampliar $days días más (ver anuncio)';
  }

  @override
  String get marketExtendedToast => 'Publicación ampliada.';

  @override
  String essenceEarned(int n) {
    return '+$n 🧪 Esencia';
  }

  @override
  String get masteryTitle => 'Maestría';

  @override
  String masteryEssence(int n) {
    return '🧪 $n Esencia';
  }

  @override
  String get masteryHint =>
      'Gana Esencia en los minijuegos y mejora la Maestría para aumentar los ingresos de cada etapa. Se conserva al franquiciar.';

  @override
  String masteryBonus(String pct) {
    return '+$pct% ingresos';
  }

  @override
  String masteryBuy(int cost) {
    return 'Mejorar · $cost 🧪';
  }

  @override
  String get masteryMaxed => 'Máx.';

  @override
  String get guildDungeonTitle => 'Mazmorra del gremio';

  @override
  String guildDungeonCardSub(int cleared) {
    return '$cleared/3 niveles superados';
  }

  @override
  String guildDungeonStage(int n) {
    return 'Nivel $n/3';
  }

  @override
  String get guildDungeonBarTap => 'Toques';

  @override
  String get guildDungeonBarOff => 'Guardia nocturna';

  @override
  String get guildDungeonBarRec => 'Recetas';

  @override
  String get guildDungeonRoleTap => 'Tocador';

  @override
  String get guildDungeonRoleOff => 'Vigía nocturno';

  @override
  String get guildDungeonRoleRec => 'Chef';

  @override
  String get guildDungeonRoleHeader => 'Tu rol esta semana';

  @override
  String get guildDungeonRoleHint =>
      'Las aportaciones en tu propio rol cuentan ×1,5. Puedes cambiar de rol una vez por semana.';

  @override
  String get guildDungeonRoleLockedNote =>
      'Ya usaste tu cambio de rol esta semana.';

  @override
  String get guildDungeonNoRole => 'Aún sin rol: elige uno para ×1,5.';

  @override
  String get guildDungeonHint =>
      'Las tres barras deben llenarse para superar un nivel; el excedente de una no cubre a otra.';

  @override
  String guildDungeonHours(String n) {
    return '$n h';
  }

  @override
  String get guildDungeonCleared => 'Superado';

  @override
  String guildDungeonClaim(int coins) {
    return 'Reclamar · $coins monedas del gremio';
  }

  @override
  String guildDungeonClaimFinal(int coins, int gems) {
    return 'Reclamar · $coins monedas del gremio + $gems 💎 + cofre';
  }

  @override
  String get guildDungeonClaimed => 'Reclamado';

  @override
  String get guildDungeonNeedMin =>
      'Aporta un poco (toques, tiempo sin conexión o recetas) para reclamar la recompensa.';

  @override
  String guildDungeonClaimedSnack(int coins, int gems) {
    return 'Recompensa del nivel: +$coins monedas del gremio, +$gems 💎';
  }

  @override
  String guildDungeonClaimedSnackChest(int coins, int gems, String item) {
    return 'Recompensa del nivel: +$coins monedas del gremio, +$gems 💎, $item';
  }

  @override
  String get guildDungeonBoard => 'Aportes de los miembros';

  @override
  String get guildDungeonErrLocked =>
      'Tu gremio aún no ha superado este nivel.';

  @override
  String get guildDungeonErrRoleLocked =>
      'Ya cambiaste de rol una vez esta semana.';

  @override
  String get guildDungeonNudgeTooltip => 'Avisar en el chat';

  @override
  String guildDungeonNudge(String bar) {
    return 'la barra de $bar va corta, ¿nos echas una mano?';
  }

  @override
  String get refineTooltip => 'Refinar';

  @override
  String get refineButton => 'Refinar';

  @override
  String refineLevelLabel(int level, int max) {
    return 'Nivel $level/$max';
  }

  @override
  String refinePoints(String from, String to) {
    return 'Puntos del equipo: $from → $to';
  }

  @override
  String refineCostSpares(int have, int need) {
    return 'Copias extra de este objeto: $have/$need';
  }

  @override
  String refineCostEssence(int have, int need) {
    return '🧪 Esencia: $have/$need';
  }

  @override
  String get refineMaxed => 'Nivel máximo alcanzado';

  @override
  String refineDone(int level) {
    return 'Refinado al nivel $level';
  }

  @override
  String get refineNote =>
      'Cada nivel suma un 25% a los puntos del objeto en el equipo; no sube el tope de la familia. El nivel no se transfiere al vender o intercambiar.';

  @override
  String get refineErrSpares =>
      'No tienes suficientes copias extra de este objeto.';

  @override
  String get refineErrEssence => 'Esencia insuficiente.';

  @override
  String get loadoutTitle => 'Equipo';

  @override
  String get loadoutHint =>
      'Cada familia da un bonus: 🔥 toque · ✨ ingresos · 🌿 sin conexión · 💎 coste de mejora. Lleva varias de una familia para un combo.';

  @override
  String get loadoutEmpty =>
      'Aún sin bonus. Toca un objeto de tu colección para equiparlo.';

  @override
  String loadoutBuffTap(String pct) {
    return '🔥 Toque +$pct%';
  }

  @override
  String loadoutBuffIncome(String pct) {
    return '✨ Ingresos +$pct%';
  }

  @override
  String loadoutBuffOffline(String pct) {
    return '🌿 Sin conexión +$pct%';
  }

  @override
  String loadoutBuffDiscount(String pct) {
    return '💎 Coste de mejora −$pct%';
  }

  @override
  String loadoutComboSuffix(String mult) {
    return ' · combo ×$mult';
  }

  @override
  String loadoutLockNote(int minutes) {
    return '🔒 Cambio bloqueado: $minutes min';
  }

  @override
  String get loadoutLockedTitle => 'Equipo bloqueado';

  @override
  String loadoutLockedBody(int minutes) {
    return 'Acabas de cambiar tu equipo. Faltan $minutes min para quitar o cambiar de nuevo (llenar un hueco vacío siempre se puede). ¿Desbloquear ahora?';
  }

  @override
  String get loadoutUnlockAd => 'Ver anuncio para desbloquear';

  @override
  String get loadoutUnlockFree => 'Desbloquear';

  @override
  String get loadoutUnlockedToast => '¡Desbloqueado! Cambia lo que quieras.';

  @override
  String loadoutRemoveTitle(String name) {
    return '¿Quitar $name?';
  }

  @override
  String loadoutRemoveBody(int minutes) {
    return 'Tras quitarlo, no podrás quitar ni cambiar otro objeto durante $minutes min (llenar un hueco vacío sí se puede).';
  }

  @override
  String get loadoutRemoveConfirm => 'Quitar';

  @override
  String get loadoutFamilyTap => 'Fervor · aumenta el valor del toque';

  @override
  String get loadoutFamilyIncome =>
      'Destello · aumenta los ingresos automáticos';

  @override
  String get loadoutFamilyOffline =>
      'Serenidad · aumenta los ingresos sin conexión';

  @override
  String get loadoutFamilyDiscount => 'Finura · mejoras más baratas';

  @override
  String get marketSellableHeader => 'Accesorios que puedes vender';

  @override
  String get marketEmptySellable => 'Todavía no tienes accesorios para vender.';

  @override
  String get marketListedToast => '¡Publicado!';

  @override
  String get marketListButton => 'Poner a la venta';

  @override
  String get marketPriceLabel => 'Precio (Monedas de Mercado)';

  @override
  String marketListFeeNote(int proceeds, int fee) {
    return 'Recibirás $proceeds Monedas de Mercado tras la comisión del 1% (−$fee)';
  }

  @override
  String get marketConvertButton => 'Cambiar';

  @override
  String get marketConvertTitle => 'Cambiar por Monedas de Mercado';

  @override
  String get marketConvertAmountLabel => 'Monedas de Mercado deseadas';

  @override
  String marketConvertCostGems(String cost) {
    return 'Costo: $cost 💎';
  }

  @override
  String marketConvertCostMoney(String cost) {
    return 'Costo: $cost 💰';
  }

  @override
  String get marketConvertSuccessToast => '¡Cambiado!';

  @override
  String get marketConvertFailToast =>
      'Cambio fallido, saldo insuficiente o error de red.';

  @override
  String get storySpeedrunEmpty =>
      'Nadie ha terminado la historia todavía — ¡sé el primero!';

  @override
  String get arenaLeaderboardMenuTitle => 'Clasificación PK';

  @override
  String get arenaLeaderboardTitle => 'Clasificación PK';

  @override
  String get arenaLeaderboardNotPlayedYet =>
      'Aún no has jugado ninguna partida de la Arena — gana una para aparecer aquí.';

  @override
  String arenaLeaderboardRecord(int wins, int losses) {
    return '${wins}V - ${losses}D';
  }

  @override
  String get ascensionTitle => 'Ascensión';

  @override
  String get ascensionOpen => 'Ascensión ⏳';

  @override
  String get ascensionIntro =>
      'Cambia todas tus Estrellas y mejoras de la Tienda de Estrellas por ⏳ Puntos de Ascensión: mejoras permanentes más fuertes. Empiezas de nuevo.';

  @override
  String ascensionProgress(int percent) {
    return 'Progreso para desbloquear: $percent%';
  }

  @override
  String get ascensionPointsNow => 'Puntos actuales';

  @override
  String get ascensionPointsGain => 'Ganas si asciendes';

  @override
  String ascensionPointsValue(int points) {
    return '$points ⏳';
  }

  @override
  String get ascensionWarning =>
      '⚠️ Reinicia Estrellas, todas las mejoras de la Tienda de Estrellas, Monedas, niveles y etapa. Conserva 💎, logros e historia. Tus Estrellas del ranking bajan a 0 (el puesto por ganancias totales no cambia).';

  @override
  String ascensionConfirm(int points) {
    return 'Ascender (+$points ⏳)';
  }

  @override
  String get ascensionNotEnough => 'Aún no disponible';

  @override
  String ascensionSuccess(int points) {
    return '¡Comienza una nueva era! +$points ⏳';
  }

  @override
  String get ascensionShopTitle => 'Mejoras de Ascensión ⏳';

  @override
  String ascensionShopSpendable(int points) {
    return '$points ⏳ para gastar';
  }

  @override
  String ascensionCost(int cost) {
    return '$cost ⏳';
  }

  @override
  String get ascensionMaxed => 'Máx.';

  @override
  String get ascensionIncomeName => 'Fuente de energía';

  @override
  String ascensionIncomeDesc(int percent) {
    return '+$percent% de ingresos por nivel';
  }

  @override
  String get ascensionStarBonusName => 'Estrellas radiantes';

  @override
  String ascensionStarBonusDesc(int percent) {
    return '+$percent% de poder por Estrella, por nivel';
  }

  @override
  String get ascensionStarGainName => 'Estrellas abundantes';

  @override
  String ascensionStarGainDesc(int percent) {
    return '+$percent% de ritmo de Estrellas, por nivel';
  }

  @override
  String get achAscend => 'Asciende por primera vez';

  @override
  String get dailyQuestsTitle => 'Misiones diarias';

  @override
  String get dailyQuestsChip => 'Misiones';

  @override
  String get chHeader => '🔥 Desafíos (difíciles — gran recompensa)';

  @override
  String chCat(int n) {
    return 'Atrapa $n gatos de Lluvia Dorada';
  }

  @override
  String chVip(int n) {
    return 'Atiende a $n clientes VIP';
  }

  @override
  String get chBonusLabel => 'Completa ambos desafíos';

  @override
  String get lbrTitle => 'Recompensas top semanales';

  @override
  String lbrIntro(int first, int second, int third) {
    return 'Cada semana el top 3 de cada clasificación acumulada (Ingresos, Perla Caída, Colección, VIP, Maestros de recetas, Preparar pedidos) recibe $first / $second / $third 💎. Se cierran al inicio de la semana (lunes, UTC); puedes reclamar una semana más.';
  }

  @override
  String get lbrEmpty =>
      'Aún no hay recompensas: ¡sube al top 3 de las clasificaciones!';

  @override
  String lbrRow(String board, String week) {
    return '$board · semana $week';
  }

  @override
  String lbrClaim(int n) {
    return 'Reclamar $n 💎';
  }

  @override
  String lbrGot(int n) {
    return '¡Reclamaste $n 💎 de la recompensa top semanal!';
  }

  @override
  String get lbrErrGone => 'Esta recompensa expiró o ya no está disponible.';

  @override
  String get lbrBoardIncome => 'Ingresos';

  @override
  String get lbrBoardPearls => 'Perla Caída';

  @override
  String get lbrBoardCollection => 'Colección';

  @override
  String get lbrBoardVip => 'VIP';

  @override
  String get dailyQuestsBonusLabel => 'Completa las 3 misiones';

  @override
  String dailyQuestsResetsIn(Object time) {
    return 'Nuevas misiones en $time';
  }

  @override
  String get dailyQuestClaimed => 'Reclamado';

  @override
  String dqTap(int n) {
    return 'Toca la taza $n veces';
  }

  @override
  String dqBuy(int n) {
    return 'Compra $n mejoras';
  }

  @override
  String dqEarn(Object amount) {
    return 'Gana $amount Monedas';
  }

  @override
  String get dqCat => 'Atrapa al Gato Dorado';

  @override
  String get dqVip => 'Atiende a un cliente VIP';

  @override
  String get dqSpin => 'Gira la Rueda de la Suerte';

  @override
  String get weeklyQuestsTitle => 'Misiones semanales';

  @override
  String get weeklyQuestsOpen => 'Misiones semanales 🗓️';

  @override
  String wqPrestige(int n) {
    return 'Prestigia $n veces';
  }

  @override
  String wqM3Win(int n) {
    return 'Gana $n niveles de Perlas Cayendo';
  }

  @override
  String wqTrade(int n) {
    return 'Haz $n operaciones en el Mercado (vender o comprar)';
  }

  @override
  String wqDailyDone(int n) {
    return 'Reclama $n recompensas de misiones diarias';
  }

  @override
  String wqSpin(int n) {
    return 'Gira la rueda $n veces';
  }

  @override
  String wqBuy(int n) {
    return 'Compra $n mejoras';
  }

  @override
  String get weeklyChestLabel =>
      'Cofre semanal: completa las 3 → +1 accesorio Raro o mejor';

  @override
  String get monthlyTitle => 'Desafío mensual';

  @override
  String mcTap(int target) {
    return 'Toca el vaso $target veces';
  }

  @override
  String mcBuy(int target) {
    return 'Compra $target mejoras';
  }

  @override
  String mcCollect(int target) {
    return 'Consigue $target accesorios más';
  }

  @override
  String get monthlyChestLabel =>
      'Cofre mensual: completa los 3 → +1 accesorio Épico o superior';

  @override
  String weeklyResetsIn(String time) {
    return 'Se reinicia en $time';
  }

  @override
  String get notifyOfflineFullTitle => '¡Tu caja está llena! 🧋';

  @override
  String get notifyOfflineFullBody =>
      'La tienda dejó de acumular monedas: pasa a recogerlas y abre otro turno.';

  @override
  String get notifyDailyTitle => 'Nuevo día, nuevas misiones 📋';

  @override
  String get notifyDailyBody =>
      'Te esperan la recompensa diaria, un giro gratis y 3 misiones.';

  @override
  String get notifyD3Title => 'Tu tienda te extraña 🧋';

  @override
  String get notifyD3Body =>
      'Han pasado 3 días — la caja se llenó hace tiempo, ven a recogerla.';

  @override
  String notifyD3GiftBody(int gems) {
    return 'Te espera un regalo de bienvenida de +$gems 💎: ven a recogerlo junto a tus monedas.';
  }

  @override
  String notifyD7GiftBody(int gems) {
    return 'Te esperan un regalo de +$gems 💎, Ascensión y muchas novedades.';
  }

  @override
  String get notifyD7Title => '¡Ya pasó una semana! 🧋';

  @override
  String get notifyD7Body =>
      'El Ascenso, Perlas que caen y muchas cosas nuevas te esperan.';

  @override
  String eventBannerLabel(String mult, String timeLeft) {
    return '🎉 ¡Evento: ×$mult de ingresos! Quedan $timeLeft';
  }

  @override
  String get navMatch3 => 'Juegos';

  @override
  String get m3Title => 'Perlas que caen';

  @override
  String m3Level(int n) {
    return 'Nivel $n';
  }

  @override
  String get m3Locked => 'Bloqueado';

  @override
  String m3MovesLeft(int n) {
    return '$n movimientos';
  }

  @override
  String get m3Score => 'Puntos';

  @override
  String get m3Win => '¡Nivel superado!';

  @override
  String get m3Lose => 'Meta no alcanzada';

  @override
  String get m3Retry => 'Reintentar';

  @override
  String get m3Next => 'Siguiente nivel';

  @override
  String get m3Back => 'Lista de niveles';

  @override
  String get m3Reward => 'Recompensa';

  @override
  String get m3NoReward => 'Ya reclamaste la recompensa de este nivel';

  @override
  String get m3LeaveTitle => '¿Salir de esta partida?';

  @override
  String get m3LeaveBody => 'Tu partida se conserva hasta que cierres la app.';

  @override
  String get m3LeaveStay => 'Seguir jugando';

  @override
  String get m3LeaveConfirm => 'Salir';

  @override
  String get accessoryHowToTitle => 'Guía de colección';

  @override
  String get accessoryHowToButton => 'Guía';

  @override
  String get accessoryHtp1 =>
      '🎯 Objetivo: reunir todos los objetos. Los que llevas junto al vaso dan pequeños bonus según su familia (🔥 toque · ✨ ingresos · 🌿 sin conexión · 💎 coste de mejora); lleva varios de una familia para un combo. Quitar o cambiar tiene tiempo de espera: mira un anuncio para desbloquearlo al instante. Lúcelos y sube en el ranking de Colección.';

  @override
  String get accessoryHtp2 =>
      '🎁 Cómo conseguirlos: completar las 3 misiones diarias · superar los niveles hito de Perlas que Caen (10/30/60) · la casilla de cofre de la ruleta principal · cada Ascensión · comprar Paquetes de accesorios con 💎.';

  @override
  String get accessoryHtp3 =>
      '🎰 Ruleta de accesorios: cada giro cuesta ver un anuncio o 💎. Los giros con anuncio tienen límite diario.';

  @override
  String get accessoryHtp4 =>
      '✨ Rareza: Común → Raro → Épico → Legendario. Los fines de semana y festivos suben la probabilidad de Épico/Legendario; los Paquetes Raro/Épico garantizan una rareza mínima; en festivos hay un Paquete Festivo con objetos exclusivos.';

  @override
  String accessoryHtp5(int gems) {
    return '♻️ Si te toca uno repetido: recibes $gems 💎 y 1 copia extra para vender en el Mercado.';
  }

  @override
  String get accessoryHtp6 =>
      '🏬 Mercado: vende copias extra por Monedas de Mercado y compra lo que te falta a otros jugadores (comisión 1%). Las Monedas de Mercado se compran con Monedas o 💎 y no se pueden convertir de vuelta.';

  @override
  String get accessoryHtp7 =>
      '🏅 Los hitos de colección (10/25/40/50/80/100/120/140/160 objetos) dan Monedas de Mercado. Añade objetos a tu lista de deseos; el ranking cuenta objetos distintos.';

  @override
  String get accessoryHtp8 =>
      '👆 Toca un objeto que tengas para mostrarlo junto a tu vaso en la pantalla principal.';

  @override
  String m3AdMoves(int n) {
    return 'Ver anuncio: +$n movimientos';
  }

  @override
  String get m3KeepPlaying => 'Seguir jugando';

  @override
  String get m3Pause => 'Descansar';

  @override
  String get m3GoalReached => '¡Meta alcanzada!';

  @override
  String m3NeedScore(String n, int star) {
    return 'Faltan $n puntos para $star★';
  }

  @override
  String m3NeedCollect(int n, String icon, int star) {
    return 'Faltan $n $icon para $star★';
  }

  @override
  String get m3HowToTitle => 'Cómo jugar a Perlas que caen';

  @override
  String get m3HtpSwap =>
      '🔄 Intercambia dos fichas CONTIGUAS (toca una y luego la otra, o desliza) para alinear 3 o más iguales. Si no se forma línea, el movimiento no cuenta.';

  @override
  String get m3HtpGoal =>
      '🎯 Cada nivel tiene una meta: alcanzar puntos o recoger suficientes fichas de un tipo. La meta aparece en la barra superior.';

  @override
  String get m3HtpMoves =>
      '👣 Los movimientos son limitados. Cuando se acaban, el nivel termina: prioriza los que eliminen más fichas.';

  @override
  String get m3HtpChain =>
      '⛓️ Las fichas eliminadas hacen caer las de arriba; si forman otra línea se encadena y los pasos siguientes puntúan mucho más.';

  @override
  String get m3HtpSpecial =>
      '💥 Alinea 4 para crear una BOMBA EN CRUZ (limpia su fila y su columna). Con 5 o más sale una BOMBA DE COLOR 🌈 (limpia todas las fichas de ese tipo). Combínalas como fichas normales para activarlas.';

  @override
  String get m3HtpStars =>
      '⭐ Las tres estrellas de la barra son tres niveles. Al llegar a la primera superas el nivel; pulsa \"Seguir jugando\" para gastar los movimientos restantes y ganar más estrellas.';

  @override
  String get m3HtpReward =>
      '🎁 La recompensa se paga solo la PRIMERA vez que alcanzas cada estrella. Repetir un nivel no da nada extra.';

  @override
  String get m3LbTitle => 'Ranking Perlas que caen';

  @override
  String m3LbStars(int n) {
    return '$n ⭐';
  }

  @override
  String get m3LbEmpty =>
      'Aún no hay nadie. ¡Supera unos niveles y serás el primero!';

  @override
  String get m3LbNoStars =>
      'Aún no tienes estrellas: supera un nivel para entrar en el ranking.';

  @override
  String m3LbLevels(int n) {
    return '$n niveles';
  }

  @override
  String get m3LbError => 'No se pudo cargar el ranking. Inténtalo más tarde.';

  @override
  String eventBanner(String name) {
    return '🎉 Evento de $name';
  }

  @override
  String eventTitle(String name) {
    return 'Evento de $name';
  }

  @override
  String eventEndsIn(String time) {
    return 'Termina en $time';
  }

  @override
  String eventPoints(int n) {
    return 'Puntos de evento: $n';
  }

  @override
  String get eventRedeemHint =>
      'Completa misiones para ganar puntos y canjear objetos exclusivos gratis. No alcanzan para todo el set: ¡elige tus favoritos!';

  @override
  String eventRedeemCost(int cost) {
    return '$cost pts';
  }

  @override
  String get eventLbTitle => 'Clasificación del evento';

  @override
  String get eventLbEmpty =>
      'Nadie en la tabla todavía. ¡Unos toques y serás el primero!';

  @override
  String get eventLbNoScore =>
      'Aún no tienes puntos: toca la taza, atrapa gatos y atiende VIP para entrar.';

  @override
  String eventLbMyScore(int n) {
    return 'Tu puntuación: $n';
  }

  @override
  String eventLbScore(int n) {
    return '$n pts';
  }

  @override
  String eventBuff(String mult) {
    return 'Ingresos ×$mult durante el evento';
  }

  @override
  String get guildTitle => 'Gremio';

  @override
  String get communityTitle => 'Comunidad';

  @override
  String get decorTitle => 'Decoración';

  @override
  String get decorHint =>
      'Toca un hueco para colocar o comprar. Cada objeto +0,5% de ingresos; 3 del mismo tema +2%, los 5 +6%.';

  @override
  String get decorBonus => 'de ingresos por decoración';

  @override
  String get decorTheme0 => 'Retro';

  @override
  String get decorTheme1 => 'Zen';

  @override
  String get decorTheme2 => 'Tropical';

  @override
  String get decorTheme3 => 'Neón';

  @override
  String get decorSlotSign => 'Letrero';

  @override
  String get decorSlotWall => 'Cuadro';

  @override
  String get decorSlotCounter => 'Mostrador';

  @override
  String get decorSlotFloor => 'Suelo';

  @override
  String get decorPlace => 'Colocar';

  @override
  String get decorRemove => 'Quitar';

  @override
  String get vipPerksTitle => 'Ventajas VIP';

  @override
  String get vipPerksOpen => 'Ver las ventajas de cada nivel VIP';

  @override
  String vipPerksNext(String exp, String name) {
    return 'Faltan $exp EXP para $name';
  }

  @override
  String get vipPerksMax => 'Has alcanzado el nivel VIP máximo 👑';

  @override
  String get vipPerksUnlocks => 'Desbloquea';

  @override
  String get vipPerksTitleTag => 'Título en el ranking';

  @override
  String get statsTitle => 'Mis estadísticas';

  @override
  String get statsOpen => 'Estadísticas e imagen';

  @override
  String get statsDays => 'Días jugados';

  @override
  String get statsLifetime => 'Monedas totales ganadas';

  @override
  String get statsTaps => 'Toques';

  @override
  String get statsBuys => 'Mejoras compradas';

  @override
  String get statsAscensions => 'Ascensiones';

  @override
  String get statsChapter => 'Capítulo de la historia';

  @override
  String get statsItems => 'Accesorios coleccionados';

  @override
  String get statsVip => 'Nivel VIP';

  @override
  String get statsBestStreak => 'Racha de recetas más larga';

  @override
  String statsShareText(int days, String lifetime) {
    return '¡He jugado Boba Empire $days días y ganado $lifetime monedas en total! 🧋';
  }

  @override
  String get legacyTitle => 'Legado';

  @override
  String get legacyLocked => 'Se desbloquea tras tu 4.ª Ascensión';

  @override
  String get legacyIncomeName => 'Legado de ingresos';

  @override
  String legacyIncomeDesc(int pct) {
    return '+$pct% de ingresos por nivel, prácticamente ilimitado';
  }

  @override
  String get legacyTapName => 'Legado de toques';

  @override
  String legacyTapDesc(int pct) {
    return '+$pct% de monedas por toque por nivel';
  }

  @override
  String get deliveryTitle => 'Clima y entregas';

  @override
  String get weatherName0 => 'Calor';

  @override
  String get weatherName1 => 'Lluvia';

  @override
  String get weatherName2 => 'Frío';

  @override
  String get weatherName3 => 'Templado';

  @override
  String get weatherMenu0 => 'Té helado';

  @override
  String get weatherMenu1 => 'Té caliente';

  @override
  String get weatherMenu2 => 'Leche caliente';

  @override
  String get weatherMenu3 => 'Té de frutas';

  @override
  String get weatherHint =>
      'Elige el menú que encaje con el clima para ganar más (una elección por franja de 3 horas).';

  @override
  String weatherChanges(String time) {
    return 'Cambia en $time';
  }

  @override
  String get weatherPicked => 'Ya elegiste en esta franja';

  @override
  String weatherRight(String xu) {
    return '¡Combinación perfecta! +$xu 🪙';
  }

  @override
  String weatherWrong(String xu) {
    return 'Se vendió igual, +$xu 🪙';
  }

  @override
  String get deliveryHint =>
      'Acepta un pedido: apuesta monedas, termina en unas horas. Si sale bien ganas más; si falla pierdes la apuesta.';

  @override
  String deliveryTierHours(int hours) {
    return '$hours h';
  }

  @override
  String deliveryStart(String stake) {
    return 'Aceptar · apuesta $stake 🪙';
  }

  @override
  String deliveryRunning(String time) {
    return 'Entregando… faltan $time';
  }

  @override
  String get deliveryReady => '¡Entregado! Toca para ver el resultado';

  @override
  String deliveryWin(String xu) {
    return '¡Entrega exitosa! +$xu 🪙';
  }

  @override
  String get deliveryLose => 'Entrega fallida, apuesta perdida';

  @override
  String get regularsTitle => 'Clientes habituales';

  @override
  String get regularsIntro =>
      'Los habituales pasan cada día. Sírveles su bebida favorita para acercaros: cada nivel sube los ingresos y da 💎.';

  @override
  String get regularsVisiting => 'Hoy de visita';

  @override
  String get regularsServed => 'Atendido';

  @override
  String regularsWants(String drink) {
    return 'Le gusta: $drink';
  }

  @override
  String get regularsUnknown => 'Favorita aún desconocida';

  @override
  String regularsGain(int points) {
    return '+$points afinidad';
  }

  @override
  String get regularsFav => '¡Su favorita! ✨';

  @override
  String regularsLevelUp(int level) {
    return '¡Nivel $level! 🎉';
  }

  @override
  String regularsPick(String cost, String name) {
    return 'Elige una bebida para $name · $cost 🪙';
  }

  @override
  String get regularsNoMoney => 'Monedas insuficientes';

  @override
  String get myShopTitle => 'Mi tienda';

  @override
  String get weeklyEventsTitle => 'Eventos semanales';

  @override
  String get auctionTitle => 'Subasta de fin de semana';

  @override
  String get auctionIntro =>
      'Un objeto exclusivo cada semana. Puja con 💎 de viernes a domingo; gana la puja más alta al terminar. Si te superan, recuperas tus 💎.';

  @override
  String get auctionClosed => 'Aún cerrada: vuelve el viernes';

  @override
  String auctionTop(int bid) {
    return 'Puja más alta: $bid 💎';
  }

  @override
  String get auctionNoBids => 'Aún sin pujas';

  @override
  String get auctionLeadYou => 'Vas ganando';

  @override
  String auctionLead(String nick) {
    return 'Gana: $nick';
  }

  @override
  String auctionBid(int gems) {
    return 'Pujar · $gems 💎';
  }

  @override
  String auctionEnds(String time) {
    return 'Termina en $time';
  }

  @override
  String get auctionLow => 'La puja debe superar el precio actual';

  @override
  String get auctionNeedGems => 'No tienes suficientes 💎';

  @override
  String get auctionError => 'No se pudo pujar, inténtalo luego';

  @override
  String get petTitle => 'Mascota';

  @override
  String get petIntro =>
      'Adopta una mascota que reúne monedas por ti. Vuelve a recogerlas (hasta 2 horas).';

  @override
  String petAdopt(int gems) {
    return 'Adoptar · $gems 💎';
  }

  @override
  String petCollect(String xu) {
    return 'Recoger $xu 🪙';
  }

  @override
  String get staffTitle => 'Personal';

  @override
  String get staffRole0 => 'Barista (Et. 1-3)';

  @override
  String get staffRole1 => 'Mezclador (Et. 4-6)';

  @override
  String get staffRole2 => 'Cajero (Et. 7-9)';

  @override
  String get staffRole3 => 'Jefe de turno (Et. 10-12)';

  @override
  String get staffRole4 => 'Supervisor (Et. 13-15)';

  @override
  String get staffRole5 => 'Chef (Et. 16-18)';

  @override
  String staffDesc(int pct) {
    return '+$pct% de ingresos de sus fuentes';
  }

  @override
  String staffHire(int gems) {
    return 'Contratar · $gems 💎';
  }

  @override
  String get guildIntro =>
      'Crea o únete a un gremio para cumplir metas semanales juntos y ganar recompensas.';

  @override
  String get guildCreate => 'Crear gremio';

  @override
  String get guildJoin => 'Unirse';

  @override
  String guildMembersCount(int n, int max) {
    return '$n/$max miembros';
  }

  @override
  String guildWeekTotal(int n) {
    return 'Esta semana: $n pts';
  }

  @override
  String get guildNameLabel => 'Nombre del gremio (3-20 caracteres)';

  @override
  String get guildTagLabel => 'Etiqueta (2-4 letras/dígitos)';

  @override
  String get guildLeave => 'Salir del gremio';

  @override
  String get guildLeaveConfirm =>
      '¿Salir de este gremio? Tus puntos semanales dejarán de contar.';

  @override
  String get guildKick => 'Expulsar';

  @override
  String guildKickConfirm(String name) {
    return '¿Expulsar a $name del gremio?';
  }

  @override
  String get guildReport => 'Denunciar gremio';

  @override
  String get guildReportSent => 'Denuncia enviada, gracias.';

  @override
  String get guildGoalTitle => 'Meta semanal';

  @override
  String get guildClaim => 'Reclamar';

  @override
  String get guildHowToTitle => 'Cómo ganar puntos de Gremio';

  @override
  String guildHowTo(int n) {
    return '⭐ Los puntos de Gremio salen de TU actividad esta semana: tocar un vaso +1, atrapar un gato +50, atender a un cliente VIP +50.\n🎯 Los puntos de todos suman para desbloquear recompensas de hito; la semana se reinicia el lunes 00:00 UTC.\n🎁 Debes aportar ≥$n puntos personales para reclamar una recompensa de hito.';
  }

  @override
  String guildNeedPoints(int n) {
    return 'Aporta ≥$n pts para reclamar';
  }

  @override
  String guildYourPoints(int n) {
    return 'Tu aporte: $n pts';
  }

  @override
  String get guildOwner => 'Líder';

  @override
  String get guildEmpty => 'Aún no hay gremios públicos. ¡Crea el primero!';

  @override
  String get guildErrNameTaken => 'Ese nombre de gremio ya existe.';

  @override
  String get guildErrFull => 'Este gremio está lleno.';

  @override
  String guildExpandButton(int cost, int max) {
    return 'Ampliar a $max plazas · $cost 💎';
  }

  @override
  String guildExpandConfirm(int cost, int max) {
    return '¿Ampliar el gremio a $max miembros por $cost 💎?';
  }

  @override
  String get guildExpandAction => 'Ampliar';

  @override
  String guildExpandDone(int max) {
    return '¡El gremio ahora admite hasta $max miembros!';
  }

  @override
  String get guildExpandMaxed => 'El gremio ya está en su capacidad máxima.';

  @override
  String get guildErrAlready => 'Ya estás en un gremio.';

  @override
  String get guildErrInvalid => 'Nombre o etiqueta no válidos.';

  @override
  String get guildErrNotFound =>
      'Gremio no encontrado (puede que haya cerrado).';

  @override
  String get guildErrContribution =>
      'Necesitas aportar más puntos esta semana.';

  @override
  String get guildErrNetwork => 'No se pudo conectar, inténtalo de nuevo.';

  @override
  String get guildLbTitle => 'Ranking de gremios';

  @override
  String get guildLbEmpty => 'Ningún gremio tiene puntos esta semana.';

  @override
  String guildRewardGot(int gems) {
    return 'Recibiste +$gems 💎';
  }

  @override
  String guildRewardGotAccessory(int gems, String name) {
    return 'Recibiste +$gems 💎 y $name';
  }

  @override
  String guildPoints(int n) {
    return '$n pts';
  }

  @override
  String guildCreateCost(int n) {
    return 'Costo de crear gremio: $n 💎';
  }

  @override
  String guildErrGems(int n) {
    return 'Necesitas $n 💎 para crear un gremio.';
  }

  @override
  String get guildApprovalSwitch => 'El líder debe aprobar las solicitudes';

  @override
  String get guildRequestJoin => 'Solicitar';

  @override
  String get guildRequestSent =>
      'Solicitud enviada, esperando la aprobación del líder.';

  @override
  String get guildRequestPending => 'Pendiente';

  @override
  String guildRequestsTitle(int n) {
    return 'Solicitudes ($n)';
  }

  @override
  String get guildAccept => 'Aprobar';

  @override
  String get guildReject => 'Rechazar';

  @override
  String get guildErrApproval =>
      'Este gremio requiere aprobación del líder: pulsa \"Solicitar\".';

  @override
  String get guildErrNicknameTaken =>
      'Alguien en este gremio ya usa ese nombre; elige otro.';

  @override
  String get guildErrRequestsFull =>
      'Este gremio tiene demasiadas solicitudes pendientes.';

  @override
  String cloudSaveConflictGems(String local, String cloud) {
    return '💎 Este dispositivo: $local · En la nube: $cloud';
  }

  @override
  String get cloudRemindTitle => 'Protege tu progreso';

  @override
  String get cloudRemindBody =>
      'No has vinculado un correo. Si cambias de teléfono o reinstalas, tu progreso (monedas, 💎, accesorios, monedas del mercado) se PERDERÁ. Vincularlo lleva un minuto y es gratis.';

  @override
  String get cloudRemindLink => 'Vincular ahora';

  @override
  String get cloudRemindLater => 'Más tarde';

  @override
  String get ftueTap => '¡Toca la taza para preparar té y ganar monedas!';

  @override
  String get ftueBuy =>
      '¡Ya tienes monedas! Compra tu primera mejora para ganar monedas cada segundo.';

  @override
  String ftueExplain(String cost, String stage) {
    return '¡Genial! Tus Monedas ahora crecen cada segundo, incluso con la app cerrada. Sigue mejorando para ganar más rápido y reúne $cost Monedas para abrir $stage.';
  }

  @override
  String get ftueOk => 'Entendido';

  @override
  String get ftueSkip => 'Omitir';

  @override
  String get accessoryGuildFlag => 'Bandera del gremio';

  @override
  String get accessoryGuildCastle => 'Castillo del gremio';

  @override
  String get accessoryGuildWolf => 'Lobo del gremio';

  @override
  String get accessoryGuildDragon => 'Dragón del gremio';

  @override
  String get accessoryGuildFox => 'Zorro del gremio';

  @override
  String get accessoryGuildTiger => 'Tigre del gremio';

  @override
  String get accessoryGuildShark => 'Tiburón del gremio';

  @override
  String get accessoryGuildTrex => 'T-Rex del gremio';

  @override
  String get accessoryGuildBoar => 'Jabalí del gremio';

  @override
  String get accessoryGuildBear => 'Oso del gremio';

  @override
  String get accessoryGuildScorpion => 'Escorpión del gremio';

  @override
  String get accessoryGuildMoai => 'Moai del gremio';

  @override
  String get guildChatTitle => 'Chat del gremio';

  @override
  String get guildChatEmpty => 'Aún no hay mensajes. ¡Sé el primero en hablar!';

  @override
  String get guildChatHint => 'Escribe a tu gremio…';

  @override
  String get guildChatAttach => 'Enviar foto';

  @override
  String get guildChatImageTooBig =>
      'Foto demasiado grande (máx. 350KB tras comprimir). Elige otra.';

  @override
  String get guildChatSend => 'Enviar';

  @override
  String get guildChatPinned => 'Aviso';

  @override
  String get guildChatPin => 'Fijar';

  @override
  String get guildChatUnpin => 'Quitar fijado';

  @override
  String get guildChatDelete => 'Borrar mensaje';

  @override
  String get guildChatReport => 'Denunciar mensaje';

  @override
  String get guildChatReported => 'Mensaje denunciado. Ya no lo verás.';

  @override
  String get guildMembersHeader => 'Miembros';

  @override
  String get guildMemberSearchHint => 'Buscar miembros';

  @override
  String get guildMemberNoMatch => 'Ningún miembro coincide.';

  @override
  String get guildRoleOwner => 'Líder';

  @override
  String get guildRoleOfficer => 'Oficial';

  @override
  String get guildRoleMember => 'Miembro';

  @override
  String get guildMemberMention => 'Mencionar en el chat';

  @override
  String get guildMemberProfile => 'Ver perfil';

  @override
  String get guildQuestsSection => 'Misiones del Gremio';

  @override
  String get guildQuestsSectionHint =>
      'Se reinician cada lunes 00:00 UTC · dan Monedas del Gremio';

  @override
  String get guildManage => 'Gestionar';

  @override
  String get guildPromote => 'Nombrar oficial';

  @override
  String get guildDemote => 'Quitar oficial';

  @override
  String get guildTransfer => 'Ceder el liderazgo';

  @override
  String get guildTeamTitle => 'Misión de equipo de la semana';

  @override
  String guildTeamProgress(int active, int need) {
    return '$active / $need miembros listos';
  }

  @override
  String guildTeamHint(int n) {
    return 'Si la mitad del gremio (mínimo 2) llega a $n puntos semanales, todos los que lo lograron reciben la recompensa. ¡Jueguen juntos!';
  }

  @override
  String guildTeamClaim(int n) {
    return 'Reclamar $n Monedas del Gremio';
  }

  @override
  String guildTeamGot(int n) {
    return '¡Obtuviste $n Monedas del Gremio de la misión de equipo!';
  }

  @override
  String get guildErrTeamNotReached =>
      'Aún no hay suficientes miembros con esos puntos.';

  @override
  String guildErrTeamLow(int n) {
    return 'Necesitas al menos $n puntos semanales para reclamar.';
  }

  @override
  String get guildFundTitle => 'Fondo del gremio de esta semana';

  @override
  String guildFundMine(int n) {
    return 'Has aportado $n 💎';
  }

  @override
  String guildFundClaim(int n) {
    return 'Reclamar $n Monedas del Gremio';
  }

  @override
  String guildFundHint(int min) {
    return 'Todos donan 💎 juntos para alcanzar la meta (crece con el número de miembros). Cada miembro debe aportar al menos $min 💎 para reclamar la recompensa.';
  }

  @override
  String guildFundGot(int n) {
    return '¡Has reclamado $n Monedas del Gremio del fondo!';
  }

  @override
  String get guildErrFundNotReached =>
      'El fondo del gremio aún no alcanza la meta.';

  @override
  String guildErrFundLow(int n) {
    return 'Debes aportar al menos $n 💎 al fondo para reclamar la recompensa.';
  }

  @override
  String guildFundProgress(int progress, int target) {
    return '$progress / $target 💎';
  }

  @override
  String guildTransferConfirm(String name) {
    return '¿Ceder el liderazgo a $name? Pasarás a ser miembro normal.';
  }

  @override
  String get guildErrNotAllowed => 'No tienes permiso sobre este miembro.';

  @override
  String guildErrOfficersFull(int n) {
    return 'El gremio ya tiene $n oficiales.';
  }

  @override
  String get guildActivityTitle => 'Registro del gremio';

  @override
  String get guildActivityEmpty => 'Aún no hay actividad.';

  @override
  String guildEvJoined(String name) {
    return '$name se unió al gremio';
  }

  @override
  String guildEvLeft(String name) {
    return '$name salió del gremio';
  }

  @override
  String guildEvKicked(String actor, String target) {
    return '$actor expulsó a $target del gremio';
  }

  @override
  String guildEvPromoted(String actor, String target) {
    return '$actor nombró oficial a $target';
  }

  @override
  String guildEvDemoted(String actor, String target) {
    return '$actor quitó el cargo de oficial a $target';
  }

  @override
  String guildEvTransferred(String actor, String target) {
    return '$actor cedió el liderazgo a $target';
  }

  @override
  String get guildErrChatRate =>
      'Envías demasiado rápido, espera unos segundos.';

  @override
  String get guildErrTextBlocked =>
      'Tu mensaje contiene una palabra bloqueada.';

  @override
  String guildErrDailyLimit(int n) {
    return 'Hoy ya donaste el máximo de $n 💎.';
  }

  @override
  String get guildErrCoins => 'Monedas de gremio insuficientes.';

  @override
  String get guildErrOwned => 'Ya tienes este objeto.';

  @override
  String get guildErrBuffMaxed =>
      'El beneficio del gremio está al máximo, espera un poco.';

  @override
  String get guildErrClaimed => 'Ya reclamaste esta recompensa.';

  @override
  String get guildErrInvalidInput => 'Acción no válida.';

  @override
  String get guildShopButton => 'Tienda del gremio';

  @override
  String get guildShopTitle => 'Tienda del gremio';

  @override
  String guildCoinsLabel(int n) {
    return 'Monedas de gremio: $n';
  }

  @override
  String get guildDonateTitle => 'Dona 💎 por monedas de gremio';

  @override
  String guildDonateHint(int used, int cap) {
    return 'Hoy: $used/$cap 💎 · 1 💎 = 1 moneda de gremio';
  }

  @override
  String guildDonateGems(int n) {
    return '$n 💎';
  }

  @override
  String guildDonated(int n) {
    return 'Donado, recibes +$n monedas de gremio';
  }

  @override
  String get guildQuestsTitle => 'Misiones semanales del gremio';

  @override
  String guildQuestProgress(int have, int need) {
    return 'Aporta $need puntos esta semana ($have/$need)';
  }

  @override
  String guildQuestReward(int n) {
    return '+$n monedas de gremio';
  }

  @override
  String guildQuestGot(int n) {
    return 'Recibiste +$n monedas de gremio';
  }

  @override
  String get guildItemsTitle => 'Accesorios exclusivos del gremio';

  @override
  String guildItemPrice(int n) {
    return '$n monedas';
  }

  @override
  String get guildItemOwned => 'Tienes';

  @override
  String get guildItemBought => '¡Canjeado! El accesorio está en tu colección.';

  @override
  String get guildBuffTitle => 'Beneficio de ingresos del gremio';

  @override
  String guildBuffDesc(int pct, int hours) {
    return '+$pct% de monedas durante $hours horas para todos (no aplica sin conexión)';
  }

  @override
  String guildBuffLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get guildBuffBought => '¡Beneficio del gremio activado!';

  @override
  String guildStreakLine(int n) {
    return '🔥 $n semanas seguidas con los 3 hitos';
  }

  @override
  String guildBuffLine(int pct, String time) {
    return '⚡ Beneficio del gremio +$pct% · quedan $time';
  }

  @override
  String get guildLbTabTotal => 'Total';

  @override
  String get guildLbTabAvg => 'Promedio';

  @override
  String get guildLbTabStreak => 'Racha';

  @override
  String guildLbAvgNote(int n) {
    return 'Solo se clasifican gremios con $n+ miembros';
  }

  @override
  String guildAvgPerMember(int n) {
    return '$n/miembro';
  }

  @override
  String guildStreakWeeks(int n) {
    return '$n semanas';
  }

  @override
  String get guildLbStreakNote =>
      'Semanas seguidas en que el gremio logró los 3 hitos';

  @override
  String get guildLbStreakEmpty => 'Ningún gremio tiene racha aún.';

  @override
  String get guildLbAvgEmpty =>
      'Ningún gremio cumple aún para el ranking de promedio.';

  @override
  String get recipeOrderOrders => 'Preparar pedidos';

  @override
  String recipeOrderAsk(String drink) {
    return 'El cliente pide: $drink';
  }

  @override
  String get recipeOrderGuideFull => 'Receta de muestra';

  @override
  String get recipeOrderGuideNames =>
      'Ingredientes a usar (recuerda las cantidades)';

  @override
  String recipeOrderGuideCount(int n) {
    return 'Esta bebida lleva $n ingredientes. ¡Recuérdalos!';
  }

  @override
  String get recipeOrderGuideNone => 'Sin pistas: ¡prepárala de memoria!';

  @override
  String get recipeOrderTray =>
      'Bandeja de ingredientes: arrastra al vaso o toca para elegir';

  @override
  String get recipeOrderCupEmpty => 'El vaso está vacío';

  @override
  String recipeOrderSetAmount(String name) {
    return 'Cantidad de $name';
  }

  @override
  String get recipeOrderPour => 'Añadir al vaso';

  @override
  String get recipeOrderRemove => 'Quitar';

  @override
  String get recipeOrderPreparing => 'Preparando…';

  @override
  String get recipeOrderSending => 'Enviando…';

  @override
  String get recipeOrderConfirmed => 'Confirmado';

  @override
  String get recipeOrderUnconfirmed => 'Sin confirmar';

  @override
  String get recipeOrderServe => 'Servir';

  @override
  String get recipeOrderPerfect =>
      '¡Perfecto! Todas las cantidades son correctas';

  @override
  String get recipeOrderGood => 'Aprobado: cantidades algo desviadas';

  @override
  String get recipeOrderFail => 'No es la bebida correcta';

  @override
  String recipeOrderMissing(String amount, String name) {
    return 'Falta $name ($amount)';
  }

  @override
  String recipeOrderExtra(String name) {
    return 'Sobra $name: no está en la receta';
  }

  @override
  String recipeOrderOff(String mine, String name, String right) {
    return '$name: pusiste $mine, lo correcto es $right';
  }

  @override
  String get recipeOrderHint =>
      'Consejo: toca un ingrediente añadido para cambiar su cantidad';

  @override
  String get rlbTabQuiz => 'Cuestionario';

  @override
  String get rlbOrderEmpty =>
      'Aún no hay nadie en la tabla. ¡Sé el primero en preparar una bebida perfecta sin la receta de muestra!';

  @override
  String get rlbNoPerfect =>
      'Aún no has preparado ninguna bebida perfecta (sin la receta de muestra), así que no estás en la tabla.';

  @override
  String rlbPerfect(int n) {
    return '$n bebidas perfectas';
  }

  @override
  String get recipeOrderHold => 'Mantén para verter';

  @override
  String get recipeOrderPourAgain => 'Reiniciar';

  @override
  String recipeOrderCombo(int n) {
    return '🔥 Combo ×$n';
  }

  @override
  String recipeOrderComboTip(String cash, int combo) {
    return 'Combo ×$combo: ¡propina +$cash monedas!';
  }

  @override
  String get rlbTabDaily => 'Hoy';

  @override
  String get rlbDailyEmpty =>
      'Nadie ha subido puntos hoy. ¡Haz el reto para ser el primero!';

  @override
  String get rlbNoDaily => 'Haz el reto de hoy para aparecer en la tabla.';

  @override
  String rlbDailyScore(Object n) {
    return '$n pts';
  }

  @override
  String get recipeDailyTitle => 'Reto de hoy';

  @override
  String get recipeDailyOpen =>
      '3 pedidos difíciles, sin pistas: una vez al día';

  @override
  String recipeDailyDone(Object score) {
    return 'Hoy hiciste $score/300';
  }

  @override
  String recipeDailyOrderScore(Object n) {
    return 'Este pedido: $n/100';
  }

  @override
  String recipeDailyTotal(Object n) {
    return '$n/300 pts';
  }

  @override
  String get recipeDailyAlready =>
      'Ya hiciste el reto de hoy. ¡Vuelve mañana, hay pedidos nuevos cada día!';

  @override
  String get recipeDailyBoard => 'Ver la tabla de hoy';

  @override
  String get recipeDailyIntro =>
      'Los mismos pedidos para todos, sin pistas y con cantidades exactas. Un intento al día.';

  @override
  String get recipeOrderRush => 'Hora punta';

  @override
  String get recipeOrderRushSub =>
      'Los clientes no esperan mucho: sirve una bebida perfecta a tiempo y ganarás propina extra. Si se acaba el tiempo, se evalúa el vaso tal cual.';

  @override
  String get recipeOrderTimeUp =>
      '⏰ ¡Se acabó el tiempo! El cliente se fue y se evalúa tu vaso tal cual.';

  @override
  String recipeOrderRushTip(String cash) {
    return '⏱ ¡A tiempo! Propina +$cash monedas.';
  }

  @override
  String recipeOrderFestival(String name) {
    return 'Pedido de fiesta: $name';
  }

  @override
  String recipeOrderFestivalTip(String cash) {
    return '🎁 ¡Pedido de fiesta perfecto! Propina +$cash monedas.';
  }

  @override
  String get recipeOrderShare => 'Presumir este vaso';

  @override
  String get cupShareTitle => 'Vaso perfecto';

  @override
  String get cupSharePerfect => '¡Preparación perfecta!';

  @override
  String cupShareText(String name) {
    return '¡Acabo de preparar un $name perfecto en Boba Empire! 🧋';
  }

  @override
  String recipeCounterNext(int count) {
    return 'Domina $count recetas para desbloquear 1 espacio más';
  }

  @override
  String get lbrBoardOrders => 'Preparar pedidos';

  @override
  String get storySpeedrunTabExt3 => 'Acto 4';

  @override
  String get storySpeedrunExt3NotCompletedYet =>
      'Aún no has completado el Acto 4: termina el Capítulo 46 para entrar en la clasificación.';

  @override
  String storyCondRecipes(int n, String game) {
    return 'Domina $n recetas en $game';
  }

  @override
  String storyCondOrders(int n, String game) {
    return 'Prepara $n bebidas perfectas en $game';
  }

  @override
  String storyCondDaily(int n, String game) {
    return 'Completa $game durante $n días';
  }

  @override
  String get lbrBoardDaily => 'Reto diario';

  @override
  String get lbrBoardArena => 'Torneo de Arena';

  @override
  String lbrDailyNote(int rest) {
    return 'Reto diario: el top 10 por puntuación TOTAL de la semana pasada también gana: puestos 1-3 como arriba, puestos 4-10 reciben $rest 💎.';
  }

  @override
  String get rlbDailyWeeklyHint =>
      'Cada semana el top 10 por puntuación total del Reto diario de toda la semana recibe 💎 (se cierra al inicio de la siguiente, UTC).';

  @override
  String get howToTooltip => 'Cómo jugar';

  @override
  String get howToRecipesTitle => 'Cómo jugar: Recetas';

  @override
  String get howToRecipes1 =>
      'Aprende recetas con REPASO ESPACIADO: cada día el juego elige las bebidas que toca repasar y respondes unas preguntas.';

  @override
  String howToRecipes2(int a, int b, int c) {
    return 'Cada bebida tiene 4 niveles: Nueva → Conocida → Aprendida → Dominada. Si aciertas sube de nivel y se repasa en $a / $b / $c días; si fallas baja un nivel y vuelve enseguida.';
  }

  @override
  String get howToRecipes3 =>
      'Las preguntas se vuelven más difíciles con el nivel: Nueva completa el ingrediente que falta, Conocida adivina la cantidad, Aprendida/Dominada elige la receta completa correcta.';

  @override
  String get howToRecipes4 =>
      'Repasar una bebida que aún no toca es solo práctica: no cambia de nivel ni da recompensa. Puedes ver un anuncio para una pista (esa pregunta no cuenta).';

  @override
  String get howToRecipes5 =>
      'Alcanzar cada nivel por primera vez da monedas; la primera vez en Dominada da además 💎. Los hitos de bebidas dominadas (5, 10, 20…) dan cofres de accesorios.';

  @override
  String howToRecipes6(int n) {
    return 'Repasa cada día para mantener tu racha 🔥 y ganar 💎 a los 3 / 7 / 14 / 30 días; una racha rota se puede rescatar con 💎. Aprende $n bebidas de un grupo para desbloquear el siguiente.';
  }

  @override
  String get howToOrdersTitle => 'Cómo jugar: Preparar pedidos';

  @override
  String get howToOrders1 =>
      'Un cliente pide una bebida: arrastra (o toca) ingredientes de la bandeja al vaso y elige la cantidad.';

  @override
  String get howToOrders2 =>
      'En la hoja de cantidad, toca la regla o MANTÉN el botón de verter para subir la cantidad; los niveles bajos muestran marcas guía.';

  @override
  String get howToOrders3 =>
      'Pulsa Servir: el vaso se sella y se agita, y se evalúa cada ingrediente: exacto, a un paso, cantidad errónea, faltante o sobrante.';

  @override
  String get howToOrders4 =>
      'Cuanto mejor conoces una bebida, menos pistas: Nueva muestra la receta de muestra y una marca verde, Conocida solo los nombres, Aprendida solo cuántos, Dominada nada. Nueva/Conocida permiten un paso de error; Aprendida/Dominada deben ser exactas.';

  @override
  String get howToOrders5 =>
      'El resultado cuenta para el nivel de la bebida como una respuesta de test. Mira un anuncio para ver la receta de muestra (ese pedido no cuenta).';

  @override
  String get howToOrders6 =>
      'Prepara varios pedidos perfectos seguidos sin pistas para un combo 🔥 y propinas de monedas (solo bebidas que toca repasar).';

  @override
  String get howToOrders7 =>
      'Activa ⏱ Hora punta en el primer pedido: los clientes no esperan mucho. Sirve una bebida perfecta a tiempo para propina extra; si se acaba el tiempo, se evalúa el vaso tal cual.';

  @override
  String get howToOrders8 =>
      'Durante una fiesta aparece al final un pedido de fiesta extra (propina mayor). Tras una bebida perfecta, toca «Presumir este vaso» para compartir su imagen. Las bebidas perfectas sin receta de muestra cuentan para la clasificación.';

  @override
  String get howToDailyTitle => 'Cómo jugar: Reto diario';

  @override
  String get howToDaily1 =>
      'Cada día hay 3 pedidos difíciles, IGUALES para todos los jugadores del mundo.';

  @override
  String get howToDaily2 =>
      'Sin pistas, con muchos ingredientes de distracción y cada cantidad debe ser exacta. No cambia el nivel de ninguna bebida.';

  @override
  String howToDaily3(int max) {
    return 'Cada pedido vale hasta 100 puntos (exacto 1, a un paso la mitad, faltante 0, sobrante resta). Total máximo: $max puntos.';
  }

  @override
  String howToDaily4(int gems) {
    return 'Solo UN intento al día: al terminar ganas $gems 💎 y monedas según tu puntuación; la puntuación enviada no se puede cambiar.';
  }

  @override
  String get howToDaily5 =>
      'La pestaña «Hoy» de la clasificación ordena las puntuaciones de hoy. Cada semana el top 10 por puntuación TOTAL de la semana recibe 💎 (requiere enlazar el correo).';

  @override
  String get notifyAskTitle => '¿Te avisamos cuando la caja esté llena?';

  @override
  String get notifyAskBody =>
      'Tu tienda sigue vendiendo cuando no estás, pero solo guarda cierta cantidad de Monedas. Activa las notificaciones para recogerlas a tiempo. Solo unos pocos avisos al día.';

  @override
  String get notifyAskYes => 'Avísame';

  @override
  String coachPick(String name) {
    return 'Toca $name en la bandeja para añadirlo al vaso';
  }

  @override
  String coachFix(String name, String amount) {
    return 'La cantidad de $name no es correcta. Tócalo y cámbiala a $amount';
  }

  @override
  String coachRemove(String name) {
    return 'Esta bebida no lleva $name. Tócalo y pulsa «Quitar»';
  }

  @override
  String get coachServe => '¡Listo! Pulsa «Servir» para entregar el vaso';

  @override
  String coachPour(String amount) {
    return 'Mantén pulsado «Mantén para verter» hasta llegar a $amount';
  }

  @override
  String coachPourOk(String amount) {
    return '¡Ya son $amount! Pulsa «Añadir al vaso»';
  }

  @override
  String coachPourOver(String amount) {
    return 'Te has pasado un poco. Desliza la barra hasta $amount';
  }

  @override
  String unlockNeed(String cost, String stage) {
    return 'Faltan $cost Monedas para abrir $stage';
  }
}
