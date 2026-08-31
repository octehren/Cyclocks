// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Cyclocks';

  @override
  String get settings => 'Beállítások';

  @override
  String get general => 'Általános';

  @override
  String get permissions => 'Engedélyek';

  @override
  String get notifications => 'Értesítések';

  @override
  String get instructions => 'Útmutató';

  @override
  String get createNewCyclock => 'Új Cyclock létrehozása';

  @override
  String get appSettings => 'Alkalmazásbeállítások';

  @override
  String get darkMode => 'Sötét mód';

  @override
  String get language => 'Nyelv';

  @override
  String get dataManagement => 'Adatkezelés';

  @override
  String get backupDisclaimer =>
      'A Cyclockok azonosítása a nevük alapján történik, és egyezés esetén az idő dönti el, melyik marad meg. Ha tehát az 1. eszközön és a 2. eszközön is található egy C0 nevű cyclock, akkor a C0 legutóbb szerkesztett változata felülírja a másikat.';

  @override
  String get exportCyclockData => 'Cyclock-adatok exportálása';

  @override
  String get exportCyclockDataDescription =>
      'Az összes Cyclock mentése időbélyeggel ellátott .cyclocks biztonsági fájlba.';

  @override
  String get importCyclockData => 'Cyclock-adatok importálása';

  @override
  String get importCyclockDataDescription =>
      'Egy .cyclocks biztonsági mentés egyesítése az eszköz adataival.';

  @override
  String get showCyclocksQrCode => 'Cyclocks QR-kód megjelenítése';

  @override
  String get showCyclocksQrCodeDescription =>
      'Ezeknek a Cyclock-adatoknak a beolvasása Android- vagy iOS-eszközzel.';

  @override
  String get scanCyclocksQrCode => 'Cyclocks QR-kód beolvasása';

  @override
  String get scanCyclocksQrCodeDescription =>
      'Asztali vagy webes eszközön megjelenített Cyclock-adatok egyesítése.';

  @override
  String exportedCyclocks(int count, String filename) {
    return '$count Cyclock exportálva ide: $filename.';
  }

  @override
  String couldNotExportCyclockData(Object error) {
    return 'Nem sikerült exportálni a Cyclock-adatokat: $error';
  }

  @override
  String couldNotImportCyclockData(Object error) {
    return 'Nem sikerült importálni a Cyclock-adatokat: $error';
  }

  @override
  String couldNotCreateQrData(Object error) {
    return 'Nem sikerült létrehozni a Cyclocks QR-adatokat: $error';
  }

  @override
  String importComplete(int added, int replaced, int kept) {
    return 'Az importálás kész: $added hozzáadva, $replaced lecserélve, $kept megtartva.';
  }

  @override
  String get selectLanguage => 'Nyelv kiválasztása';

  @override
  String get languageEnglish => 'Angol';

  @override
  String get languageSpanish => 'Spanyol';

  @override
  String get languagePortuguese => 'Portugál';

  @override
  String get languageFrench => 'Francia';

  @override
  String get languageGerman => 'Német';

  @override
  String get languageHungarian => 'Magyar';

  @override
  String get languageChinese => 'Mandarin kínai';

  @override
  String get refreshPermissions => 'Engedélyek frissítése';

  @override
  String get androidPermissionsDescription =>
      'A Cyclocks induláskor és e lap minden megnyitásakor ellenőrzi ezeket az Android-engedélyeket. Az értesítési és más alkalmazások feletti hozzáférés az Engedély kezelése hivatkozásokkal adható meg vagy vonható vissza.';

  @override
  String get notificationPermissionDescription =>
      'Az aktív Cyclock állapotsávikonjának, visszaszámlálásának, szakaszriasztásainak és Szünet/Folytatás vezérlőinek megjelenítéséhez szükséges, amikor az alkalmazás nincs előtérben.';

  @override
  String get displayOverOtherApps => 'Megjelenítés más alkalmazások felett';

  @override
  String get overlayPermissionDescription =>
      'Csak a más alkalmazások felett megjelenő, választható lebegő Cyclock-vezérlőhöz szükséges. Az értesítési vezérlők nélküle is elérhetők.';

  @override
  String get alarmsAndReminders => 'Ébresztések és emlékeztetők';

  @override
  String get alwaysAllowed => 'Mindig engedélyezett';

  @override
  String get exactAlarmPermissionDescription =>
      'Androidon mindig engedélyezett, mert a pontos szakaszidőzítés a Cyclocks alapvető része. Ez a hozzáférés nem vonható vissza.';

  @override
  String couldNotRefreshAndroidPermissions(Object error) {
    return 'Nem sikerült frissíteni az Android-engedélyeket. Próbáld újra.\n$error';
  }

  @override
  String couldNotOpenAndroidSettings(Object error) {
    return 'Nem sikerült megnyitni az Android beállításait: $error';
  }

  @override
  String get desktop => 'Asztali rendszer';

  @override
  String desktopPermissionsDescription(String platform) {
    return 'A Cyclocks induláskor és e lap minden megnyitásakor ellenőrzi a(z) $platform vizuális értesítéseinek elérhetőségét.';
  }

  @override
  String get visualNotifications => 'Vizuális értesítések';

  @override
  String get available => 'Elérhető';

  @override
  String get unavailable => 'Nem érhető el';

  @override
  String visualNotificationsDescription(String platformDetails) {
    return 'Minden szakasz kezdetekor megjeleníti a Cyclock nevét, az aktuális szakaszt és annak helyét (például 1 / 6). $platformDetails';
  }

  @override
  String get requestPermission => 'Engedély kérése';

  @override
  String couldNotRefreshDesktopPermissions(String platform, Object error) {
    return 'Nem sikerült frissíteni a(z) $platform értesítési hozzáférését. Próbáld újra.\n$error';
  }

  @override
  String get macosNotificationExplanation =>
      'A macOS értesítési engedélyt kér; a Cyclocks csak akkor küld értesítést, ha ez engedélyezett.';

  @override
  String get linuxNotificationExplanation =>
      'A Linux nem kér alkalmazásszintű értesítési engedélyt, ezért az elérhetőség az asztali értesítési kiszolgálótól és annak szövegtámogatásától függ.';

  @override
  String get windowsNotificationExplanation =>
      'A Windows nem kér alkalmazásszintű engedélyt; a rendszer értesítési és Fókusz beállításai döntik el, megjelennek-e az értesítések.';

  @override
  String get desktopNotificationExplanation =>
      'Az asztali környezet dönti el, hogy megjelennek-e az értesítések.';

  @override
  String get desktopNotificationSettingsDescription =>
      'Válaszd ki, milyen asztali vizuális értesítéseket küldjön a Cyclocks. A kézbesítés az Engedélyek lapon látható hozzáféréstől és a rendszerbeállításoktól is függ.';

  @override
  String get stepChanges => 'Szakaszváltások';

  @override
  String get stepChangesDescription =>
      'Új szakasz kezdetekor mutassa a Cyclock nevét, az aktuális szakaszt és annak helyét.';

  @override
  String couldNotSaveNotificationPreferences(Object error) {
    return 'Nem sikerült menteni az asztali értesítési beállításokat. Próbáld újra.\n$error';
  }

  @override
  String get managePermission => 'Engedély kezelése';

  @override
  String get granted => 'Engedélyezve';

  @override
  String get notGranted => 'Nincs engedélyezve';

  @override
  String get checking => 'Ellenőrzés…';

  @override
  String get deleteCyclockQuestion => 'Törlöd a Cyclockot?';

  @override
  String deleteCyclockConfirmation(String name) {
    return 'Biztosan törlöd ezt: „$name”?';
  }

  @override
  String get cancel => 'Mégse';

  @override
  String get delete => 'Törlés';

  @override
  String cyclockDeleted(String name) {
    return '$name törölve';
  }

  @override
  String cyclockIconSemantics(String name) {
    return '$name ikonja';
  }

  @override
  String get options => 'Beállítások';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get addCyclock => 'Cyclock hozzáadása';

  @override
  String get createCyclock => 'Cyclock létrehozása';

  @override
  String get editCyclock => 'Cyclock szerkesztése';

  @override
  String get save => 'Mentés';

  @override
  String get cyclockProperties => 'Cyclock tulajdonságai';

  @override
  String get cyclesAndTimers => 'Ciklusok és időzítők';

  @override
  String get addCycle => 'Ciklus hozzáadása';

  @override
  String get addTimer => 'Időzítő hozzáadása';

  @override
  String get cyclockName => 'Cyclock neve';

  @override
  String get cyclockIcon => 'Cyclock ikonja';

  @override
  String get completionCue => 'Befejező hang *';

  @override
  String get completionCueHelp =>
      'Kötelező; hozzáadja a záró Vége szakaszt, és annak kezdetekor egyszer szólal meg.';

  @override
  String get previewCompletionCue => 'Befejező hang meghallgatása';

  @override
  String get startWithFuse => 'Induljon felkészülési idővel?';

  @override
  String secondsShort(int seconds) {
    return '$seconds mp';
  }

  @override
  String get off => 'Kikapcsolva';

  @override
  String get fuseDuration => 'Felkészülési idő';

  @override
  String secondsUnit(int seconds) {
    return '$seconds mp';
  }

  @override
  String get cycleName => 'Ciklus neve';

  @override
  String get loops => 'Ismétlések';

  @override
  String get cycleColor => 'Ciklus színe: ';

  @override
  String get interCycleFuse => 'Ciklusok közti felkészülés';

  @override
  String get interCycleFuseHelp =>
      'Alapértelmezés szerint minden ismétlés után szól, az utolsó kivételével.';

  @override
  String get previewInterCycleFuse => 'Ciklusok közti hang meghallgatása';

  @override
  String get playFuseAfterFinalLoop => 'Az utolsó ismétlés után is szóljon';

  @override
  String get playFuseAfterFinalLoopHelp =>
      'Az utolsó ciklusban a Vége szakasz követi ezt a felkészülést.';

  @override
  String get task => 'Feladat';

  @override
  String get minutesShort => 'Perc';

  @override
  String get secondsFieldShort => 'Mp';

  @override
  String get timerColor => 'Időzítő színe: ';

  @override
  String get previewSound => 'Hang meghallgatása';

  @override
  String get timerCue => 'Időzítő hangja';

  @override
  String defaultCycleName(int number) {
    return '$number. ciklus';
  }

  @override
  String get defaultWorkName => 'Munka';

  @override
  String get defaultTimerName => 'Időzítő';

  @override
  String get enterName => 'Adj meg egy nevet';

  @override
  String get addAtLeastOneCycle => 'Adj hozzá legalább egy ciklust.';

  @override
  String get selectCompletionCue => 'Válassz befejező hangot.';

  @override
  String get allCyclesNeedTimers => 'Minden ciklushoz kell időzítő';

  @override
  String timerCannotBeZero(String name, int cycle) {
    return 'A(z) „$name” időzítő a(z) $cycle. ciklusban nem lehet 0:00.';
  }

  @override
  String timerTooLong(String name, int cycle) {
    return 'A(z) „$name” időzítő a(z) $cycle. ciklusban túl hosszú (legfeljebb 90:59).';
  }

  @override
  String get workoutComplete => 'Edzés kész!';

  @override
  String get enableFloatingControl => 'Engedélyezed a lebegő Cyclock-vezérlőt?';

  @override
  String get floatingControlExplanation =>
      'Az Androidnak „Megjelenítés más alkalmazások felett” hozzáférés kell a lebegő vezérlő háttérben való megjelenítéséhez. Enélkül is folytathatod, és használhatod az értesítési vezérlőket.';

  @override
  String get notNow => 'Most nem';

  @override
  String get openSettings => 'Beállítások megnyitása';

  @override
  String couldNotSavePermissionChoice(Object error) {
    return 'Nem sikerült menteni az engedélyválasztást: $error';
  }

  @override
  String get jumpToStepQuestion => 'Ugrás erre a szakaszra?';

  @override
  String jumpToStepConfirmation(String name) {
    return 'Átugrasz erre: „$name”?';
  }

  @override
  String get jump => 'Ugrás';

  @override
  String stepOf(int current, int total) {
    return '$current. / $total szakasz';
  }

  @override
  String get stop => 'Leállítás';

  @override
  String get pause => 'Szünet';

  @override
  String get resume => 'Folytatás';

  @override
  String get starting => 'Indítás…';

  @override
  String get start => 'Indítás';

  @override
  String get previousCyclockStep => 'Előző Cyclock-szakasz';

  @override
  String get pauseCyclock => 'Cyclock szüneteltetése';

  @override
  String get resumeCyclock => 'Cyclock folytatása';

  @override
  String get nextCyclockStep => 'Következő Cyclock-szakasz';

  @override
  String get qrSyncTitle => 'Cyclocks QR-szinkronizálás';

  @override
  String get scanQrTitle => 'Cyclocks QR beolvasása';

  @override
  String get scanFromMobile =>
      'Olvasd be az Androidon vagy iOS-en futó Cyclocksból';

  @override
  String get singleQrHelp =>
      'Tartsd láthatóan a QR-kódot, amíg a telefon meg nem erősíti az importálást.';

  @override
  String get multipleQrHelp =>
      'Tartsd a telefont a képernyő felé, amíg a QR-képkockák automatikusan váltakoznak.';

  @override
  String qrFrameSemantics(int current, int total) {
    return '$current. / $total Cyclocks QR-képkocka';
  }

  @override
  String cyclocksInOneQr(int count) {
    return '$count Cyclock egy QR-kódban';
  }

  @override
  String frameOf(int current, int total) {
    return '$current. / $total képkocka';
  }

  @override
  String get previousFrame => 'Előző képkocka';

  @override
  String get play => 'Lejátszás';

  @override
  String get nextFrame => 'Következő képkocka';

  @override
  String get toggleFlashlight => 'Zseblámpa kapcsolása';

  @override
  String get switchCamera => 'Kamera váltása';

  @override
  String cameraError(Object errorCode) {
    return 'A Cyclocks nem tudta megnyitni a kamerát. Engedélyezd a kamerát a rendszerbeállításokban, majd próbáld újra.\n\n$errorCode';
  }

  @override
  String get importingCyclocks => 'Cyclockok importálása…';

  @override
  String get pointCameraAtQr => 'Irányítsd a kamerát egy Cyclocks QR-kódra.';

  @override
  String scannedQrFrames(int received, int total) {
    return '$received / $total QR-képkocka beolvasva. Tartsd a kamerát a képernyő felé.';
  }

  @override
  String get howToUseCyclock => 'A Cyclock használata';

  @override
  String get whatAreCyclocks => 'Mik azok a Cyclockok?';

  @override
  String get whatAreCyclocksDescription =>
      'A cyclock ciklusokból, a ciklus pedig időzítőkből áll. A Pomodoro-technika például ismétlődő munka- és pihenőidőzítő ciklusokkal ábrázolható.';

  @override
  String get browseCyclocks => 'Cyclockok böngészése';

  @override
  String get browseCyclocksDescription =>
      'A főképernyőn láthatod az összes elérhető cyclockot. Koppints bármelyikre az indításhoz.';

  @override
  String get createCustomCyclocks => 'Egyéni Cyclockok létrehozása';

  @override
  String get createCustomCyclocksDescription =>
      'Koppints a + gombra saját ciklusokból és időzítőkből álló cyclock létrehozásához.';

  @override
  String get cyclockStructure => 'A Cyclock felépítése';

  @override
  String get cyclockStructureDescription =>
      'Minden cyclockhoz tartozik egy kötelező záró Vége szakasz, egy választható kezdő felkészülés és egy vagy több időzítőket tartalmazó ciklus. Minden időzítő saját kezdőhangot használhat.';

  @override
  String get fuseTimer => 'Felkészülési időzítő';

  @override
  String get fuseTimerDescription =>
      'A kezdő felkészülés ismétlődő hanggal kísért visszaszámlálás. A legalább két ismétléses ciklusok az ismétlések között is használhatják. Az utolsónál alapból kimarad, de ciklusonként bekapcsolható.';

  @override
  String get timerStages => 'Időzítőszakaszok';

  @override
  String get timerStagesDescription =>
      'Minden időzítőszakasznak saját időtartama, színe és indítóhangja lehet.';

  @override
  String get cycles => 'Ciklusok';

  @override
  String get cyclesDescription =>
      'Minden időzítősorozat egy-tíz alkalommal ismételhető. A kötelező Vége szakasz az utolsó ciklust követi, és egyszer szólaltatja meg a hangját.';

  @override
  String get runningCyclocks => 'Futó Cyclockok';

  @override
  String get runningCyclocksDescription =>
      'Futás közben minden időzítő hátralévő idejét vizuálisan követheted. Minden cyclockhoz egyedi tulajdonságokat is megadhatsz.';

  @override
  String get settingsDescription =>
      'A beállításokban válthatsz sötét módot és nyelvet, adatokat exportálhatsz vagy importálhatsz, valamint elolvashatod az útmutatót.';

  @override
  String get defaultCyclocks => 'Alapértelmezett Cyclockok:';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get pomodoroDescription =>
      '60 mp felkészülés, 3 ciklus 25 perc munka + 5 perc szünet, végül 25 perc munka + 30 perc szünet';

  @override
  String get squats => 'Guggolás';

  @override
  String get squatsDescription =>
      '10 mp felkészülés, 2 ciklus 2 perc gyakorlat + 30 mp pihenés, végül 2 perc gyakorlat';

  @override
  String get stretching => 'Nyújtás';

  @override
  String get stretchingDescription =>
      '10 mp felkészülés, 5 ciklus 45 mp nyújtás + 15 mp szünet, végül 45 mp nyújtás';

  @override
  String get defaultCoreIntervals => 'Fő intervallumok';

  @override
  String get defaultShortBreak => 'Rövid szünet';

  @override
  String get defaultFinalSet => 'Utolsó sorozat';

  @override
  String get defaultLongBreak => 'Hosszú szünet';

  @override
  String get defaultSets => 'Sorozatok';

  @override
  String get defaultExercise => 'Gyakorlat';

  @override
  String get defaultRest => 'Pihenés';

  @override
  String get defaultFinalBurn => 'Utolsó hajrá';

  @override
  String get fuse => 'Felkészülés';

  @override
  String get interCycleFuseStage => 'Ciklusok közti felkészülés';

  @override
  String get end => 'Vége';

  @override
  String get nextStageStarting => 'A következő szakasz indul';

  @override
  String upNext(String name) {
    return 'Következik: $name';
  }

  @override
  String get cyclockComplete => 'A Cyclock kész!';

  @override
  String outOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get activeCyclock => 'Aktív Cyclock';

  @override
  String get activeCyclockChannelDescription => 'Az aktív Cyclock vezérlői';

  @override
  String get paused => 'Szünetel';

  @override
  String get running => 'Fut';

  @override
  String timeRemaining(String time) {
    return '$time van hátra';
  }

  @override
  String get openNotification => 'Értesítés megnyitása';

  @override
  String get timerFinished => 'Az időzítő lejárt';

  @override
  String get timerAlerts => 'Időzítőriasztások';

  @override
  String get timerAlertsDescription => 'Riasztás az időzítő lejártakor';

  @override
  String get iconTimer => 'Időzítő';

  @override
  String get iconTomato => 'Paradicsom';

  @override
  String get iconClock => 'Óra';

  @override
  String get iconHourglass => 'Homokóra';

  @override
  String get iconStretching => 'Nyújtás';

  @override
  String get iconCardio => 'Kardió';

  @override
  String get iconStrength => 'Erő';

  @override
  String get iconFocus => 'Összpontosítás';

  @override
  String get iconStudy => 'Tanulás';

  @override
  String get iconMeditation => 'Meditáció';

  @override
  String get iconBreak => 'Szünet';

  @override
  String get iconMusic => 'Zene';

  @override
  String get iconChores => 'Házimunka';

  @override
  String get soundAlert => 'Riasztás';

  @override
  String get soundFuseBurn => 'Égő kanóc';

  @override
  String get soundStaticTv => 'Tévészűrés';

  @override
  String get soundTarzan => 'Tarzan';

  @override
  String get soundCashRegister => 'Pénztárgép';

  @override
  String get soundDing => 'Csengetés';

  @override
  String get soundDoubleDing => 'Dupla csengetés';

  @override
  String get soundXylophone => 'Xilofon';

  @override
  String get soundPowerup => 'Erősítés';

  @override
  String get soundRooster => 'Kakas';

  @override
  String get soundScroll => 'Tekercs';

  @override
  String get soundUnfolding => 'Kibontás';

  @override
  String get soundBeepThree => '3 sípolás';

  @override
  String get soundGameOn => 'Játékra fel!';

  @override
  String get soundHitCrowdCheers => 'Ütés és ujjongás';

  @override
  String get soundLongBell => 'Hosszú harang';

  @override
  String get soundVictoryFanfare => 'Győzelmi fanfár';
}
