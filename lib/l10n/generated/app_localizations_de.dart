// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Cyclocks';

  @override
  String get settings => 'Einstellungen';

  @override
  String get general => 'Allgemein';

  @override
  String get permissions => 'Berechtigungen';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get instructions => 'Anleitung';

  @override
  String get createNewCyclock => 'Neuen Cyclock erstellen';

  @override
  String get appSettings => 'App-Einstellungen';

  @override
  String get darkMode => 'Dunkelmodus';

  @override
  String get language => 'Sprache';

  @override
  String get dataManagement => 'Datenverwaltung';

  @override
  String get backupDisclaimer =>
      'Cyclock-Namen werden zur Identifizierung jedes Cyclocks verwendet, und die Zeit dient als Entscheidungskriterium dafür, welcher behalten wird. Wenn also Gerät 1 einen Cyclock namens C0 und Gerät 2 ebenfalls einen Cyclock namens C0 besitzt, überschreibt die zuletzt bearbeitete Version von C0 die andere Version.';

  @override
  String get exportCyclockData => 'Cyclock-Daten exportieren';

  @override
  String get exportCyclockDataDescription =>
      'Alle Cyclocks in einer mit Zeitstempel versehenen .cyclocks-Sicherungsdatei speichern.';

  @override
  String get importCyclockData => 'Cyclock-Daten importieren';

  @override
  String get importCyclockDataDescription =>
      'Eine .cyclocks-Sicherung mit den Daten auf diesem Gerät zusammenführen.';

  @override
  String get showCyclocksQrCode => 'Cyclocks-QR-Code anzeigen';

  @override
  String get showCyclocksQrCodeDescription =>
      'Diese Cyclock-Daten mit einem Android- oder iOS-Gerät scannen lassen.';

  @override
  String get scanCyclocksQrCode => 'Cyclocks-QR-Code scannen';

  @override
  String get scanCyclocksQrCodeDescription =>
      'Cyclock-Daten von einem Desktop- oder Webgerät zusammenführen.';

  @override
  String exportedCyclocks(int count, String filename) {
    return '$count Cyclocks nach $filename exportiert.';
  }

  @override
  String couldNotExportCyclockData(Object error) {
    return 'Cyclock-Daten konnten nicht exportiert werden: $error';
  }

  @override
  String couldNotImportCyclockData(Object error) {
    return 'Cyclock-Daten konnten nicht importiert werden: $error';
  }

  @override
  String couldNotCreateQrData(Object error) {
    return 'Cyclocks-QR-Daten konnten nicht erstellt werden: $error';
  }

  @override
  String importComplete(int added, int replaced, int kept) {
    return 'Import abgeschlossen: $added hinzugefügt, $replaced ersetzt und $kept beibehalten.';
  }

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get languageEnglish => 'Englisch';

  @override
  String get languageSpanish => 'Spanisch';

  @override
  String get languagePortuguese => 'Portugiesisch';

  @override
  String get languageFrench => 'Französisch';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageHungarian => 'Ungarisch';

  @override
  String get languageChinese => 'Mandarin-Chinesisch';

  @override
  String get refreshPermissions => 'Berechtigungen aktualisieren';

  @override
  String get androidPermissionsDescription =>
      'Cyclocks prüft diese Android-Berechtigungen beim App-Start und bei jedem Öffnen dieses Tabs. Benachrichtigungs- und Einblendungszugriff können über die Links Berechtigung verwalten erteilt oder entzogen werden.';

  @override
  String get notificationPermissionDescription =>
      'Erforderlich, um Statussymbol, Countdown, Etappenhinweise und Pause- oder Fortsetzen-Steuerung des aktiven Cyclocks anzuzeigen, wenn die App nicht im Vordergrund ist.';

  @override
  String get displayOverOtherApps => 'Über anderen Apps einblenden';

  @override
  String get overlayPermissionDescription =>
      'Nur für die optionale schwebende Cyclock-Steuerung über anderen Apps erforderlich. Die Benachrichtigungssteuerung bleibt auch ohne sie verfügbar.';

  @override
  String get alarmsAndReminders => 'Alarme und Erinnerungen';

  @override
  String get alwaysAllowed => 'Immer erlaubt';

  @override
  String get exactAlarmPermissionDescription =>
      'Unter Android immer gewährt, da genaue Etappenzeiten für Cyclocks wesentlich sind. Dieser Zugriff kann nicht entzogen werden.';

  @override
  String couldNotRefreshAndroidPermissions(Object error) {
    return 'Android-Berechtigungen konnten nicht aktualisiert werden. Erneut versuchen.\n$error';
  }

  @override
  String couldNotOpenAndroidSettings(Object error) {
    return 'Android-Einstellungen konnten nicht geöffnet werden: $error';
  }

  @override
  String get desktop => 'Desktop';

  @override
  String desktopPermissionsDescription(String platform) {
    return 'Cyclocks prüft die Verfügbarkeit visueller Benachrichtigungen unter $platform beim App-Start und bei jedem Öffnen dieses Tabs.';
  }

  @override
  String get visualNotifications => 'Visuelle Benachrichtigungen';

  @override
  String get available => 'Verfügbar';

  @override
  String get unavailable => 'Nicht verfügbar';

  @override
  String visualNotificationsDescription(String platformDetails) {
    return 'Zeigt beim Start jeder Etappe Cyclock-Name, aktuellen Etappennamen und Position (zum Beispiel 1 von 6). $platformDetails';
  }

  @override
  String get requestPermission => 'Berechtigung anfordern';

  @override
  String couldNotRefreshDesktopPermissions(String platform, Object error) {
    return 'Benachrichtigungszugriff unter $platform konnte nicht aktualisiert werden. Erneut versuchen.\n$error';
  }

  @override
  String get macosNotificationExplanation =>
      'macOS benötigt eine Berechtigung für Benachrichtigungen; Cyclocks sendet nur, wenn sie aktiviert ist.';

  @override
  String get linuxNotificationExplanation =>
      'Linux hat keine Berechtigungsabfrage pro App. Die Verfügbarkeit hängt vom Desktop-Benachrichtigungsserver und seiner Textunterstützung ab.';

  @override
  String get windowsNotificationExplanation =>
      'Windows hat keine Berechtigungsabfrage pro App; Systembenachrichtigungen und Fokuseinstellungen bestimmen, ob Meldungen erscheinen.';

  @override
  String get desktopNotificationExplanation =>
      'Ihre Desktop-Umgebung bestimmt, ob Benachrichtigungen erscheinen.';

  @override
  String get desktopNotificationSettingsDescription =>
      'Wählen Sie, welche visuellen Desktop-Benachrichtigungen Cyclocks sendet. Die Zustellung hängt weiterhin vom Zugriff im Tab Berechtigungen und den Systemeinstellungen ab.';

  @override
  String get stepChanges => 'Etappenwechsel';

  @override
  String get stepChangesDescription =>
      'Cyclock-Name, aktuelle Etappe und Position bei jedem Start einer neuen Etappe anzeigen.';

  @override
  String couldNotSaveNotificationPreferences(Object error) {
    return 'Desktop-Benachrichtigungseinstellungen konnten nicht gespeichert werden. Erneut versuchen.\n$error';
  }

  @override
  String get managePermission => 'Berechtigung verwalten';

  @override
  String get granted => 'Gewährt';

  @override
  String get notGranted => 'Nicht gewährt';

  @override
  String get checking => 'Wird geprüft…';

  @override
  String get deleteCyclockQuestion => 'Cyclock löschen?';

  @override
  String deleteCyclockConfirmation(String name) {
    return 'Soll „$name“ wirklich gelöscht werden?';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String cyclockDeleted(String name) {
    return '$name gelöscht';
  }

  @override
  String cyclockIconSemantics(String name) {
    return 'Symbol für $name';
  }

  @override
  String get options => 'Optionen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get addCyclock => 'Cyclock hinzufügen';

  @override
  String get createCyclock => 'Cyclock erstellen';

  @override
  String get editCyclock => 'Cyclock bearbeiten';

  @override
  String get save => 'Speichern';

  @override
  String get cyclockProperties => 'Cyclock-Eigenschaften';

  @override
  String get cyclesAndTimers => 'Zyklen und Timer';

  @override
  String get addCycle => 'Zyklus hinzufügen';

  @override
  String get addTimer => 'Timer hinzufügen';

  @override
  String get cyclockName => 'Cyclock-Name';

  @override
  String get cyclockIcon => 'Cyclock-Symbol';

  @override
  String get completionCue => 'Abschlusston *';

  @override
  String get completionCueHelp =>
      'Erforderlich; fügt die letzte Etappe Ende hinzu und spielt den Ton beim Start dieser Etappe einmal ab.';

  @override
  String get previewCompletionCue => 'Abschlusston vorhören';

  @override
  String get startWithFuse => 'Mit Vorlauf starten?';

  @override
  String secondsShort(int seconds) {
    return '$seconds Sek.';
  }

  @override
  String get off => 'Aus';

  @override
  String get fuseDuration => 'Vorlaufdauer';

  @override
  String secondsUnit(int seconds) {
    return '$seconds s';
  }

  @override
  String get cycleName => 'Zyklusname';

  @override
  String get loops => 'Wiederholungen';

  @override
  String get cycleColor => 'Zyklusfarbe: ';

  @override
  String get interCycleFuse => 'Vorlauf zwischen Zyklen';

  @override
  String get interCycleFuseHelp =>
      'Wird standardmäßig nach jeder Wiederholung außer der letzten abgespielt.';

  @override
  String get previewInterCycleFuse => 'Zwischenvorlauf vorhören';

  @override
  String get playFuseAfterFinalLoop =>
      'Auch nach der letzten Wiederholung abspielen';

  @override
  String get playFuseAfterFinalLoopHelp =>
      'Im letzten Zyklus folgt die Etappe Ende auf diesen Vorlauf.';

  @override
  String get task => 'Aufgabe';

  @override
  String get minutesShort => 'Min.';

  @override
  String get secondsFieldShort => 'Sek.';

  @override
  String get timerColor => 'Timerfarbe: ';

  @override
  String get previewSound => 'Ton vorhören';

  @override
  String get timerCue => 'Timersignal';

  @override
  String defaultCycleName(int number) {
    return 'Zyklus $number';
  }

  @override
  String get defaultWorkName => 'Arbeit';

  @override
  String get defaultTimerName => 'Timer';

  @override
  String get enterName => 'Namen eingeben';

  @override
  String get addAtLeastOneCycle => 'Mindestens einen Zyklus hinzufügen.';

  @override
  String get selectCompletionCue => 'Abschlusston auswählen.';

  @override
  String get allCyclesNeedTimers => 'Alle Zyklen müssen Timer enthalten';

  @override
  String timerCannotBeZero(String name, int cycle) {
    return 'Timer „$name“ in Zyklus $cycle darf nicht 0:00 sein.';
  }

  @override
  String timerTooLong(String name, int cycle) {
    return 'Timer „$name“ in Zyklus $cycle ist zu lang (max. 90:59).';
  }

  @override
  String get workoutComplete => 'Training abgeschlossen!';

  @override
  String get enableFloatingControl =>
      'Schwebende Cyclock-Steuerung aktivieren?';

  @override
  String get floatingControlExplanation =>
      'Android benötigt den Zugriff „Über anderen Apps einblenden“, um die schwebende Steuerung anzuzeigen, während Cyclocks im Hintergrund ist. Sie können ohne sie fortfahren und die Benachrichtigungssteuerung verwenden.';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String couldNotSavePermissionChoice(Object error) {
    return 'Berechtigungsauswahl konnte nicht gespeichert werden: $error';
  }

  @override
  String get jumpToStepQuestion => 'Zur Etappe springen?';

  @override
  String jumpToStepConfirmation(String name) {
    return 'Möchten Sie zu „$name“ springen?';
  }

  @override
  String get jump => 'Springen';

  @override
  String stepOf(int current, int total) {
    return 'Etappe $current von $total';
  }

  @override
  String get stop => 'Stopp';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get starting => 'Wird gestartet…';

  @override
  String get start => 'Start';

  @override
  String get previousCyclockStep => 'Vorherige Cyclock-Etappe';

  @override
  String get pauseCyclock => 'Cyclock pausieren';

  @override
  String get resumeCyclock => 'Cyclock fortsetzen';

  @override
  String get nextCyclockStep => 'Nächste Cyclock-Etappe';

  @override
  String get qrSyncTitle => 'Cyclocks-QR-Synchronisierung';

  @override
  String get scanQrTitle => 'Cyclocks-QR scannen';

  @override
  String get scanFromMobile => 'Mit Cyclocks unter Android oder iOS scannen';

  @override
  String get singleQrHelp =>
      'QR-Code sichtbar lassen, bis das Telefon den Import bestätigt.';

  @override
  String get multipleQrHelp =>
      'Das Telefon auf den Bildschirm richten, während die QR-Bilder automatisch wechseln.';

  @override
  String qrFrameSemantics(int current, int total) {
    return 'Cyclocks-QR-Bild $current von $total';
  }

  @override
  String cyclocksInOneQr(int count) {
    return '$count Cyclocks in einem QR-Code';
  }

  @override
  String frameOf(int current, int total) {
    return 'Bild $current von $total';
  }

  @override
  String get previousFrame => 'Vorheriges Bild';

  @override
  String get play => 'Abspielen';

  @override
  String get nextFrame => 'Nächstes Bild';

  @override
  String get toggleFlashlight => 'Taschenlampe umschalten';

  @override
  String get switchCamera => 'Kamera wechseln';

  @override
  String cameraError(Object errorCode) {
    return 'Cyclocks konnte die Kamera nicht öffnen. Erlauben Sie den Kamerazugriff in den Systemeinstellungen und versuchen Sie es erneut.\n\n$errorCode';
  }

  @override
  String get importingCyclocks => 'Cyclocks werden importiert…';

  @override
  String get pointCameraAtQr => 'Kamera auf einen Cyclocks-QR-Code richten.';

  @override
  String scannedQrFrames(int received, int total) {
    return '$received von $total QR-Bildern gescannt. Kamera weiter auf den Bildschirm richten.';
  }

  @override
  String get howToUseCyclock => 'Cyclock verwenden';

  @override
  String get whatAreCyclocks => 'Was sind Cyclocks?';

  @override
  String get whatAreCyclocksDescription =>
      'Ein Cyclock besteht aus Zyklen, und ein Zyklus aus Timern. Die Pomodoro-Technik lässt sich beispielsweise durch wiederholte Arbeits- und Pausenzyklen darstellen.';

  @override
  String get browseCyclocks => 'Cyclocks durchsuchen';

  @override
  String get browseCyclocksDescription =>
      'Auf dem Hauptbildschirm sehen Sie alle verfügbaren Cyclocks. Tippen Sie einen an, um ihn zu starten.';

  @override
  String get createCustomCyclocks => 'Eigene Cyclocks erstellen';

  @override
  String get createCustomCyclocksDescription =>
      'Tippen Sie auf +, um einen Cyclock mit eigenen Zyklen und Timern zu erstellen.';

  @override
  String get cyclockStructure => 'Cyclock-Struktur';

  @override
  String get cyclockStructureDescription =>
      'Jeder Cyclock hat eine erforderliche letzte Etappe Ende, einen optionalen Startvorlauf und mindestens einen Zyklus mit Timern. Jeder Timer kann sein eigenes Startsignal verwenden.';

  @override
  String get fuseTimer => 'Vorlauftimer';

  @override
  String get fuseTimerDescription =>
      'Der Startvorlauf ist ein Countdown mit wiederholtem Ton. Ein Zyklus mit mindestens zwei Wiederholungen kann nach jeder Wiederholung einen Zwischenvorlauf verwenden. Die letzte wird standardmäßig übersprungen, kann aber pro Zyklus aktiviert werden.';

  @override
  String get timerStages => 'Timeretappen';

  @override
  String get timerStagesDescription =>
      'Jede Timeretappe kann eine eigene Dauer, Farbe und einen eigenen Auslöseton haben.';

  @override
  String get cycles => 'Zyklen';

  @override
  String get cyclesDescription =>
      'Lassen Sie jede Timerfolge ein- bis zehnmal wiederholen. Die erforderliche Etappe Ende folgt dem letzten Zyklus und spielt ihren Ton einmal ab.';

  @override
  String get runningCyclocks => 'Laufende Cyclocks';

  @override
  String get runningCyclocksDescription =>
      'Während der Ausführung sehen Sie die verbleibende Zeit jedes Timers. Sie können außerdem für jeden Cyclock eigene Eigenschaften festlegen.';

  @override
  String get settingsDescription =>
      'In den Einstellungen können Sie Dunkelmodus und Sprache ändern, Daten exportieren oder importieren und die Anleitung lesen.';

  @override
  String get defaultCyclocks => 'Standard-Cyclocks:';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get pomodoroDescription =>
      '60 s Vorlauf, 3 Zyklen aus 25 Min. Arbeit + 5 Min. Pause, letzter Zyklus aus 25 Min. Arbeit + 30 Min. Pause';

  @override
  String get squats => 'Kniebeugen';

  @override
  String get squatsDescription =>
      '10 s Vorlauf, 2 Zyklen aus 2 Min. Übung + 30 s Pause, abschließend 2 Min. Übung';

  @override
  String get stretching => 'Dehnen';

  @override
  String get stretchingDescription =>
      '10 s Vorlauf, 5 Zyklen aus 45 s Dehnen + 15 s Pause, abschließend 45 s Dehnen';

  @override
  String get defaultCoreIntervals => 'Kernintervalle';

  @override
  String get defaultShortBreak => 'Kurze Pause';

  @override
  String get defaultFinalSet => 'Letzter Satz';

  @override
  String get defaultLongBreak => 'Lange Pause';

  @override
  String get defaultSets => 'Sätze';

  @override
  String get defaultExercise => 'Übung';

  @override
  String get defaultRest => 'Pause';

  @override
  String get defaultFinalBurn => 'Endspurt';

  @override
  String get fuse => 'Vorlauf';

  @override
  String get interCycleFuseStage => 'Vorlauf zwischen Zyklen';

  @override
  String get end => 'Ende';

  @override
  String get nextStageStarting => 'Nächste Etappe beginnt';

  @override
  String upNext(String name) {
    return 'Als Nächstes: $name';
  }

  @override
  String get cyclockComplete => 'Cyclock abgeschlossen!';

  @override
  String outOf(int current, int total) {
    return '$current von $total';
  }

  @override
  String get activeCyclock => 'Aktiver Cyclock';

  @override
  String get activeCyclockChannelDescription =>
      'Steuerung für den aktuell aktiven Cyclock';

  @override
  String get paused => 'Pausiert';

  @override
  String get running => 'Läuft';

  @override
  String timeRemaining(String time) {
    return '$time verbleibend';
  }

  @override
  String get openNotification => 'Benachrichtigung öffnen';

  @override
  String get timerFinished => 'Timer beendet';

  @override
  String get timerAlerts => 'Timerhinweise';

  @override
  String get timerAlertsDescription => 'Hinweise beim Ende eines Timers';

  @override
  String get iconTimer => 'Timer';

  @override
  String get iconTomato => 'Tomate';

  @override
  String get iconClock => 'Uhr';

  @override
  String get iconHourglass => 'Sanduhr';

  @override
  String get iconStretching => 'Dehnen';

  @override
  String get iconCardio => 'Ausdauer';

  @override
  String get iconStrength => 'Kraft';

  @override
  String get iconFocus => 'Fokus';

  @override
  String get iconStudy => 'Lernen';

  @override
  String get iconMeditation => 'Meditation';

  @override
  String get iconBreak => 'Pause';

  @override
  String get iconMusic => 'Musik';

  @override
  String get iconChores => 'Hausarbeit';

  @override
  String get soundAlert => 'Alarm';

  @override
  String get soundFuseBurn => 'Brennende Zündschnur';

  @override
  String get soundStaticTv => 'TV-Rauschen';

  @override
  String get soundTarzan => 'Tarzan';

  @override
  String get soundCashRegister => 'Registrierkasse';

  @override
  String get soundDing => 'Klingel';

  @override
  String get soundDoubleDing => 'Doppelklingel';

  @override
  String get soundXylophone => 'Xylophon';

  @override
  String get soundPowerup => 'Power-up';

  @override
  String get soundRooster => 'Hahn';

  @override
  String get soundScroll => 'Schriftrolle';

  @override
  String get soundUnfolding => 'Entfalten';

  @override
  String get soundBeepThree => '3 Pieptöne';

  @override
  String get soundGameOn => 'Los geht’s!';

  @override
  String get soundHitCrowdCheers => 'Treffer und Jubel';

  @override
  String get soundLongBell => 'Lange Glocke';

  @override
  String get soundVictoryFanfare => 'Siegesfanfare';
}
