// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Cyclocks';

  @override
  String get settings => 'Settings';

  @override
  String get general => 'General';

  @override
  String get permissions => 'Permissions';

  @override
  String get notifications => 'Notifications';

  @override
  String get instructions => 'Instructions';

  @override
  String get createNewCyclock => 'Create New Cyclock';

  @override
  String get appSettings => 'App Settings';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get backupDisclaimer =>
      'Cyclock names will be used to identify each cyclock and time will be used as a tie breaker criteria to determine which one to keep. So if device 1 has a cyclock named C0 and device 2 also has a cyclock named C0, then the last edited version of C0 will overwrite the other version.';

  @override
  String get exportCyclockData => 'Export Cyclock data';

  @override
  String get exportCyclockDataDescription =>
      'Save all Cyclocks to a timestamped .cyclocks backup file.';

  @override
  String get importCyclockData => 'Import Cyclock data';

  @override
  String get importCyclockDataDescription =>
      'Merge a .cyclocks backup with the data on this device.';

  @override
  String get showCyclocksQrCode => 'Show Cyclocks QR code';

  @override
  String get showCyclocksQrCodeDescription =>
      'Let an Android or iOS device scan this Cyclock data.';

  @override
  String get scanCyclocksQrCode => 'Scan Cyclocks QR code';

  @override
  String get scanCyclocksQrCodeDescription =>
      'Merge Cyclock data shown on a desktop or web device.';

  @override
  String exportedCyclocks(int count, String filename) {
    return 'Exported $count Cyclocks to $filename.';
  }

  @override
  String couldNotExportCyclockData(Object error) {
    return 'Could not export Cyclock data: $error';
  }

  @override
  String couldNotImportCyclockData(Object error) {
    return 'Could not import Cyclock data: $error';
  }

  @override
  String couldNotCreateQrData(Object error) {
    return 'Could not create Cyclocks QR data: $error';
  }

  @override
  String importComplete(int added, int replaced, int kept) {
    return 'Import complete: $added added, $replaced replaced, and $kept kept.';
  }

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get languagePortuguese => 'Portuguese';

  @override
  String get languageFrench => 'French';

  @override
  String get languageGerman => 'German';

  @override
  String get languageHungarian => 'Hungarian';

  @override
  String get languageChinese => 'Mandarin Chinese';

  @override
  String get refreshPermissions => 'Refresh permissions';

  @override
  String get androidPermissionsDescription =>
      'Cyclocks checks these Android permissions when the app starts and whenever this tab is opened. Notification and overlay access can be granted or revoked through their Manage permission links.';

  @override
  String get notificationPermissionDescription =>
      'Required to show the active Cyclock status-bar icon, countdown, stage alerts, and Pause or Resume controls while the app is not in front.';

  @override
  String get displayOverOtherApps => 'Display over other apps';

  @override
  String get overlayPermissionDescription =>
      'Required only for the optional floating Cyclock control that appears over other apps. Notification controls remain available without it.';

  @override
  String get alarmsAndReminders => 'Alarms and reminders';

  @override
  String get alwaysAllowed => 'Always allowed';

  @override
  String get exactAlarmPermissionDescription =>
      'Always granted on Android because precise stage timing is essential to Cyclocks. This access cannot be revoked.';

  @override
  String couldNotRefreshAndroidPermissions(Object error) {
    return 'Could not refresh Android permissions. Try again.\n$error';
  }

  @override
  String couldNotOpenAndroidSettings(Object error) {
    return 'Could not open Android settings: $error';
  }

  @override
  String get desktop => 'Desktop';

  @override
  String desktopPermissionsDescription(String platform) {
    return 'Cyclocks checks $platform visual-notification availability when the app starts and whenever this tab is opened.';
  }

  @override
  String get visualNotifications => 'Visual notifications';

  @override
  String get available => 'Available';

  @override
  String get unavailable => 'Unavailable';

  @override
  String visualNotificationsDescription(String platformDetails) {
    return 'Shows the Cyclock name, current step name, and step position (for example, 1 out of 6) when each step starts. $platformDetails';
  }

  @override
  String get requestPermission => 'Request permission';

  @override
  String couldNotRefreshDesktopPermissions(String platform, Object error) {
    return 'Could not refresh $platform notification access. Try again.\n$error';
  }

  @override
  String get macosNotificationExplanation =>
      'macOS requires notification alert permission; Cyclocks only posts when that permission is enabled.';

  @override
  String get linuxNotificationExplanation =>
      'Linux has no app-level notification prompt, so availability depends on the desktop notification server and its body-text support.';

  @override
  String get windowsNotificationExplanation =>
      'Windows has no app-level notification prompt; system notification and Focus settings decide whether submitted toasts appear.';

  @override
  String get desktopNotificationExplanation =>
      'Your desktop environment decides whether notifications appear.';

  @override
  String get desktopNotificationSettingsDescription =>
      'Choose which desktop visual notifications Cyclocks sends. Delivery still depends on the access shown in the Permissions tab and on system notification settings.';

  @override
  String get stepChanges => 'Step changes';

  @override
  String get stepChangesDescription =>
      'Show the Cyclock name, current step, and position whenever a new step starts.';

  @override
  String couldNotSaveNotificationPreferences(Object error) {
    return 'Could not save desktop notification preferences. Try again.\n$error';
  }

  @override
  String get managePermission => 'Manage permission';

  @override
  String get granted => 'Granted';

  @override
  String get notGranted => 'Not granted';

  @override
  String get checking => 'Checking…';

  @override
  String get deleteCyclockQuestion => 'Delete Cyclock?';

  @override
  String deleteCyclockConfirmation(String name) {
    return 'Are you sure you want to delete “$name”?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String cyclockDeleted(String name) {
    return '$name deleted';
  }

  @override
  String cyclockIconSemantics(String name) {
    return '$name icon';
  }

  @override
  String get options => 'Options';

  @override
  String get edit => 'Edit';

  @override
  String get addCyclock => 'Add Cyclock';

  @override
  String get createCyclock => 'Create Cyclock';

  @override
  String get editCyclock => 'Edit Cyclock';

  @override
  String get save => 'Save';

  @override
  String get cyclockProperties => 'Cyclock Properties';

  @override
  String get cyclesAndTimers => 'Cycles & Timers';

  @override
  String get addCycle => 'Add Cycle';

  @override
  String get addTimer => 'Add Timer';

  @override
  String get cyclockName => 'Cyclock Name';

  @override
  String get cyclockIcon => 'Cyclock icon';

  @override
  String get completionCue => 'Completion cue *';

  @override
  String get completionCueHelp =>
      'Required; adds the final End step and plays once when that step begins.';

  @override
  String get previewCompletionCue => 'Preview completion cue';

  @override
  String get startWithFuse => 'Start with Fuse?';

  @override
  String secondsShort(int seconds) {
    return '$seconds sec';
  }

  @override
  String get off => 'Off';

  @override
  String get fuseDuration => 'Fuse Duration';

  @override
  String secondsUnit(int seconds) {
    return '$seconds s';
  }

  @override
  String get cycleName => 'Cycle Name';

  @override
  String get loops => 'Loops';

  @override
  String get cycleColor => 'Cycle color: ';

  @override
  String get interCycleFuse => 'Inter-cycle fuse';

  @override
  String get interCycleFuseHelp =>
      'Plays after each loop except the final loop by default.';

  @override
  String get previewInterCycleFuse => 'Preview inter-cycle fuse';

  @override
  String get playFuseAfterFinalLoop => 'Play fuse after final loop too';

  @override
  String get playFuseAfterFinalLoopHelp =>
      'On the final cycle, the End step follows this fuse.';

  @override
  String get task => 'Task';

  @override
  String get minutesShort => 'Min';

  @override
  String get secondsFieldShort => 'Sec';

  @override
  String get timerColor => 'Timer color: ';

  @override
  String get previewSound => 'Preview sound';

  @override
  String get timerCue => 'Timer cue';

  @override
  String defaultCycleName(int number) {
    return 'Cycle $number';
  }

  @override
  String get defaultWorkName => 'Work';

  @override
  String get defaultTimerName => 'Timer';

  @override
  String get enterName => 'Enter a name';

  @override
  String get addAtLeastOneCycle => 'Add at least one cycle.';

  @override
  String get selectCompletionCue => 'Select a completion cue.';

  @override
  String get allCyclesNeedTimers => 'All cycles must have timers';

  @override
  String timerCannotBeZero(String name, int cycle) {
    return 'Timer “$name” in Cycle $cycle cannot be 0:00.';
  }

  @override
  String timerTooLong(String name, int cycle) {
    return 'Timer “$name” in Cycle $cycle is too long (max 90:59).';
  }

  @override
  String get workoutComplete => 'Workout Complete!';

  @override
  String get enableFloatingControl => 'Enable floating Cyclock control?';

  @override
  String get floatingControlExplanation =>
      'Android requires “Display over other apps” access to show the floating control while Cyclocks is in the background. You can continue without it and use the notification controls instead.';

  @override
  String get notNow => 'Not now';

  @override
  String get openSettings => 'Open settings';

  @override
  String couldNotSavePermissionChoice(Object error) {
    return 'Could not save permission choice: $error';
  }

  @override
  String get jumpToStepQuestion => 'Jump to Step?';

  @override
  String jumpToStepConfirmation(String name) {
    return 'Do you want to skip to “$name”?';
  }

  @override
  String get jump => 'Jump';

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get stop => 'Stop';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get starting => 'Starting…';

  @override
  String get start => 'Start';

  @override
  String get previousCyclockStep => 'Previous Cyclock step';

  @override
  String get pauseCyclock => 'Pause Cyclock';

  @override
  String get resumeCyclock => 'Resume Cyclock';

  @override
  String get nextCyclockStep => 'Next Cyclock step';

  @override
  String get qrSyncTitle => 'Cyclocks QR sync';

  @override
  String get scanQrTitle => 'Scan Cyclocks QR';

  @override
  String get scanFromMobile => 'Scan this from Cyclocks on Android or iOS';

  @override
  String get singleQrHelp =>
      'Keep the QR code visible until the phone confirms the import.';

  @override
  String get multipleQrHelp =>
      'Keep the phone pointed at the screen while the QR frames advance automatically.';

  @override
  String qrFrameSemantics(int current, int total) {
    return 'Cyclocks QR frame $current of $total';
  }

  @override
  String cyclocksInOneQr(int count) {
    return '$count Cyclocks in one QR code';
  }

  @override
  String frameOf(int current, int total) {
    return 'Frame $current of $total';
  }

  @override
  String get previousFrame => 'Previous frame';

  @override
  String get play => 'Play';

  @override
  String get nextFrame => 'Next frame';

  @override
  String get toggleFlashlight => 'Toggle flashlight';

  @override
  String get switchCamera => 'Switch camera';

  @override
  String cameraError(Object errorCode) {
    return 'Cyclocks could not open the camera. Allow camera access in system settings and try again.\n\n$errorCode';
  }

  @override
  String get importingCyclocks => 'Importing Cyclocks…';

  @override
  String get pointCameraAtQr => 'Point the camera at a Cyclocks QR code.';

  @override
  String scannedQrFrames(int received, int total) {
    return 'Scanned $received of $total QR frames. Keep the camera pointed at the screen.';
  }

  @override
  String get howToUseCyclock => 'How to Use Cyclock';

  @override
  String get whatAreCyclocks => 'What Are Cyclocks?';

  @override
  String get whatAreCyclocksDescription =>
      'A cyclock is a set of cycles, and a cycle is a set of timers. For example, the Pomodoro technique can be represented by repeating work-and-rest timer cycles.';

  @override
  String get browseCyclocks => 'Browse Cyclocks';

  @override
  String get browseCyclocksDescription =>
      'On the main screen, you can see all your available cyclocks. Tap any cyclock to start it.';

  @override
  String get createCustomCyclocks => 'Create Custom Cyclocks';

  @override
  String get createCustomCyclocksDescription =>
      'Tap the + button to create your own cyclock with custom cycles and timers.';

  @override
  String get cyclockStructure => 'Cyclock Structure';

  @override
  String get cyclockStructureDescription =>
      'Each cyclock has a required final End step, an optional starting fuse, and one or more cycles containing timers. Every timer can use its own starting cue.';

  @override
  String get fuseTimer => 'Fuse Timer';

  @override
  String get fuseTimerDescription =>
      'The starting fuse is an initial countdown with a looping sound. A cycle with two or more loops can also use an inter-cycle fuse after each loop. It skips the final loop by default, with a per-cycle option to play there too.';

  @override
  String get timerStages => 'Timer Stages';

  @override
  String get timerStagesDescription =>
      'Each timer stage can have its own duration, color, and trigger sound.';

  @override
  String get cycles => 'Cycles';

  @override
  String get cyclesDescription =>
      'Set each timer sequence to repeat from one to ten times. The required End step follows the final cycle and plays its cue once.';

  @override
  String get runningCyclocks => 'Running Cyclocks';

  @override
  String get runningCyclocksDescription =>
      'During execution, you can see visual representations of time remaining for each timer. You can also set individualized properties for each cyclock.';

  @override
  String get settingsDescription =>
      'Access settings to toggle dark mode, change language, export or import data, and read instructions.';

  @override
  String get defaultCyclocks => 'Default Cyclocks:';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get pomodoroDescription =>
      '60s fuse, 3 cycles of 25min work + 5min break, final cycle of 25min work + 30min break';

  @override
  String get squats => 'Squats';

  @override
  String get squatsDescription =>
      '10s fuse, 2 cycles of 2min exercise + 30s rest, final 2min exercise';

  @override
  String get stretching => 'Stretching';

  @override
  String get stretchingDescription =>
      '10s fuse, 5 cycles of 45s stretch + 15s pause, final 45s stretch';

  @override
  String get defaultCoreIntervals => 'Core Intervals';

  @override
  String get defaultShortBreak => 'Short Break';

  @override
  String get defaultFinalSet => 'Final Set';

  @override
  String get defaultLongBreak => 'Long Break';

  @override
  String get defaultSets => 'Sets';

  @override
  String get defaultExercise => 'Exercise';

  @override
  String get defaultRest => 'Rest';

  @override
  String get defaultFinalBurn => 'Final Burn';

  @override
  String get fuse => 'Fuse';

  @override
  String get interCycleFuseStage => 'Inter-cycle fuse';

  @override
  String get end => 'End';

  @override
  String get nextStageStarting => 'Next stage starting';

  @override
  String upNext(String name) {
    return 'Up next: $name';
  }

  @override
  String get cyclockComplete => 'Cyclock complete!';

  @override
  String outOf(int current, int total) {
    return '$current out of $total';
  }

  @override
  String get activeCyclock => 'Active Cyclock';

  @override
  String get activeCyclockChannelDescription =>
      'Controls for the currently active Cyclock';

  @override
  String get paused => 'Paused';

  @override
  String get running => 'Running';

  @override
  String timeRemaining(String time) {
    return '$time remaining';
  }

  @override
  String get openNotification => 'Open notification';

  @override
  String get timerFinished => 'Timer Finished';

  @override
  String get timerAlerts => 'Timer Alerts';

  @override
  String get timerAlertsDescription => 'Alerts when a timer finishes';

  @override
  String get iconTimer => 'Timer';

  @override
  String get iconTomato => 'Tomato';

  @override
  String get iconClock => 'Clock';

  @override
  String get iconHourglass => 'Hourglass';

  @override
  String get iconStretching => 'Stretching';

  @override
  String get iconCardio => 'Cardio';

  @override
  String get iconStrength => 'Strength';

  @override
  String get iconFocus => 'Focus';

  @override
  String get iconStudy => 'Study';

  @override
  String get iconMeditation => 'Meditation';

  @override
  String get iconBreak => 'Break';

  @override
  String get iconMusic => 'Music';

  @override
  String get iconChores => 'Chores';

  @override
  String get soundAlert => 'Alert';

  @override
  String get soundFuseBurn => 'Fuse Burn';

  @override
  String get soundStaticTv => 'Static TV';

  @override
  String get soundTarzan => 'Tarzan';

  @override
  String get soundCashRegister => 'Cash Register';

  @override
  String get soundDing => 'Ding';

  @override
  String get soundDoubleDing => 'Double Ding';

  @override
  String get soundXylophone => 'Xylophone';

  @override
  String get soundPowerup => 'Powerup';

  @override
  String get soundRooster => 'Rooster';

  @override
  String get soundScroll => 'Scroll';

  @override
  String get soundUnfolding => 'Unfolding';

  @override
  String get soundBeepThree => 'Beep x3';

  @override
  String get soundGameOn => 'Game On!';

  @override
  String get soundHitCrowdCheers => 'Hit, Crowd Cheers';

  @override
  String get soundLongBell => 'Long Bell';

  @override
  String get soundVictoryFanfare => 'Victory Fanfare';
}
