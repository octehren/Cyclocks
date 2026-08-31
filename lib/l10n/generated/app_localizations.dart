import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('es', '419'),
    Locale('fr'),
    Locale('hu'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Cyclocks'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @permissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissions;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// No description provided for @createNewCyclock.
  ///
  /// In en, this message translates to:
  /// **'Create New Cyclock'**
  String get createNewCyclock;

  /// No description provided for @appSettings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettings;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'Data Management'**
  String get dataManagement;

  /// No description provided for @backupDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Cyclock names will be used to identify each cyclock and time will be used as a tie breaker criteria to determine which one to keep. So if device 1 has a cyclock named C0 and device 2 also has a cyclock named C0, then the last edited version of C0 will overwrite the other version.'**
  String get backupDisclaimer;

  /// No description provided for @exportCyclockData.
  ///
  /// In en, this message translates to:
  /// **'Export Cyclock data'**
  String get exportCyclockData;

  /// No description provided for @exportCyclockDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Save all Cyclocks to a timestamped .cyclocks backup file.'**
  String get exportCyclockDataDescription;

  /// No description provided for @importCyclockData.
  ///
  /// In en, this message translates to:
  /// **'Import Cyclock data'**
  String get importCyclockData;

  /// No description provided for @importCyclockDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Merge a .cyclocks backup with the data on this device.'**
  String get importCyclockDataDescription;

  /// No description provided for @showCyclocksQrCode.
  ///
  /// In en, this message translates to:
  /// **'Show Cyclocks QR code'**
  String get showCyclocksQrCode;

  /// No description provided for @showCyclocksQrCodeDescription.
  ///
  /// In en, this message translates to:
  /// **'Let an Android or iOS device scan this Cyclock data.'**
  String get showCyclocksQrCodeDescription;

  /// No description provided for @scanCyclocksQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan Cyclocks QR code'**
  String get scanCyclocksQrCode;

  /// No description provided for @scanCyclocksQrCodeDescription.
  ///
  /// In en, this message translates to:
  /// **'Merge Cyclock data shown on a desktop or web device.'**
  String get scanCyclocksQrCodeDescription;

  /// No description provided for @exportedCyclocks.
  ///
  /// In en, this message translates to:
  /// **'Exported {count} Cyclocks to {filename}.'**
  String exportedCyclocks(int count, String filename);

  /// No description provided for @couldNotExportCyclockData.
  ///
  /// In en, this message translates to:
  /// **'Could not export Cyclock data: {error}'**
  String couldNotExportCyclockData(Object error);

  /// No description provided for @couldNotImportCyclockData.
  ///
  /// In en, this message translates to:
  /// **'Could not import Cyclock data: {error}'**
  String couldNotImportCyclockData(Object error);

  /// No description provided for @couldNotCreateQrData.
  ///
  /// In en, this message translates to:
  /// **'Could not create Cyclocks QR data: {error}'**
  String couldNotCreateQrData(Object error);

  /// No description provided for @importComplete.
  ///
  /// In en, this message translates to:
  /// **'Import complete: {added} added, {replaced} replaced, and {kept} kept.'**
  String importComplete(int added, int replaced, int kept);

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get languageSpanish;

  /// No description provided for @languagePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get languagePortuguese;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageFrench;

  /// No description provided for @languageGerman.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get languageGerman;

  /// No description provided for @languageHungarian.
  ///
  /// In en, this message translates to:
  /// **'Hungarian'**
  String get languageHungarian;

  /// No description provided for @languageChinese.
  ///
  /// In en, this message translates to:
  /// **'Mandarin Chinese'**
  String get languageChinese;

  /// No description provided for @refreshPermissions.
  ///
  /// In en, this message translates to:
  /// **'Refresh permissions'**
  String get refreshPermissions;

  /// No description provided for @androidPermissionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Cyclocks checks these Android permissions when the app starts and whenever this tab is opened. Notification and overlay access can be granted or revoked through their Manage permission links.'**
  String get androidPermissionsDescription;

  /// No description provided for @notificationPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Required to show the active Cyclock status-bar icon, countdown, stage alerts, and Pause or Resume controls while the app is not in front.'**
  String get notificationPermissionDescription;

  /// No description provided for @displayOverOtherApps.
  ///
  /// In en, this message translates to:
  /// **'Display over other apps'**
  String get displayOverOtherApps;

  /// No description provided for @overlayPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Required only for the optional floating Cyclock control that appears over other apps. Notification controls remain available without it.'**
  String get overlayPermissionDescription;

  /// No description provided for @alarmsAndReminders.
  ///
  /// In en, this message translates to:
  /// **'Alarms and reminders'**
  String get alarmsAndReminders;

  /// No description provided for @alwaysAllowed.
  ///
  /// In en, this message translates to:
  /// **'Always allowed'**
  String get alwaysAllowed;

  /// No description provided for @exactAlarmPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Always granted on Android because precise stage timing is essential to Cyclocks. This access cannot be revoked.'**
  String get exactAlarmPermissionDescription;

  /// No description provided for @couldNotRefreshAndroidPermissions.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh Android permissions. Try again.\n{error}'**
  String couldNotRefreshAndroidPermissions(Object error);

  /// No description provided for @couldNotOpenAndroidSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not open Android settings: {error}'**
  String couldNotOpenAndroidSettings(Object error);

  /// No description provided for @desktop.
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get desktop;

  /// No description provided for @desktopPermissionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Cyclocks checks {platform} visual-notification availability when the app starts and whenever this tab is opened.'**
  String desktopPermissionsDescription(String platform);

  /// No description provided for @visualNotifications.
  ///
  /// In en, this message translates to:
  /// **'Visual notifications'**
  String get visualNotifications;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @visualNotificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Shows the Cyclock name, current step name, and step position (for example, 1 out of 6) when each step starts. {platformDetails}'**
  String visualNotificationsDescription(String platformDetails);

  /// No description provided for @requestPermission.
  ///
  /// In en, this message translates to:
  /// **'Request permission'**
  String get requestPermission;

  /// No description provided for @couldNotRefreshDesktopPermissions.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh {platform} notification access. Try again.\n{error}'**
  String couldNotRefreshDesktopPermissions(String platform, Object error);

  /// No description provided for @macosNotificationExplanation.
  ///
  /// In en, this message translates to:
  /// **'macOS requires notification alert permission; Cyclocks only posts when that permission is enabled.'**
  String get macosNotificationExplanation;

  /// No description provided for @linuxNotificationExplanation.
  ///
  /// In en, this message translates to:
  /// **'Linux has no app-level notification prompt, so availability depends on the desktop notification server and its body-text support.'**
  String get linuxNotificationExplanation;

  /// No description provided for @windowsNotificationExplanation.
  ///
  /// In en, this message translates to:
  /// **'Windows has no app-level notification prompt; system notification and Focus settings decide whether submitted toasts appear.'**
  String get windowsNotificationExplanation;

  /// No description provided for @desktopNotificationExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your desktop environment decides whether notifications appear.'**
  String get desktopNotificationExplanation;

  /// No description provided for @desktopNotificationSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose which desktop visual notifications Cyclocks sends. Delivery still depends on the access shown in the Permissions tab and on system notification settings.'**
  String get desktopNotificationSettingsDescription;

  /// No description provided for @stepChanges.
  ///
  /// In en, this message translates to:
  /// **'Step changes'**
  String get stepChanges;

  /// No description provided for @stepChangesDescription.
  ///
  /// In en, this message translates to:
  /// **'Show the Cyclock name, current step, and position whenever a new step starts.'**
  String get stepChangesDescription;

  /// No description provided for @couldNotSaveNotificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'Could not save desktop notification preferences. Try again.\n{error}'**
  String couldNotSaveNotificationPreferences(Object error);

  /// No description provided for @managePermission.
  ///
  /// In en, this message translates to:
  /// **'Manage permission'**
  String get managePermission;

  /// No description provided for @granted.
  ///
  /// In en, this message translates to:
  /// **'Granted'**
  String get granted;

  /// No description provided for @notGranted.
  ///
  /// In en, this message translates to:
  /// **'Not granted'**
  String get notGranted;

  /// No description provided for @checking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get checking;

  /// No description provided for @deleteCyclockQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete Cyclock?'**
  String get deleteCyclockQuestion;

  /// No description provided for @deleteCyclockConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete “{name}”?'**
  String deleteCyclockConfirmation(String name);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cyclockDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String cyclockDeleted(String name);

  /// No description provided for @cyclockIconSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name} icon'**
  String cyclockIconSemantics(String name);

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @addCyclock.
  ///
  /// In en, this message translates to:
  /// **'Add Cyclock'**
  String get addCyclock;

  /// No description provided for @createCyclock.
  ///
  /// In en, this message translates to:
  /// **'Create Cyclock'**
  String get createCyclock;

  /// No description provided for @editCyclock.
  ///
  /// In en, this message translates to:
  /// **'Edit Cyclock'**
  String get editCyclock;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cyclockProperties.
  ///
  /// In en, this message translates to:
  /// **'Cyclock Properties'**
  String get cyclockProperties;

  /// No description provided for @cyclesAndTimers.
  ///
  /// In en, this message translates to:
  /// **'Cycles & Timers'**
  String get cyclesAndTimers;

  /// No description provided for @addCycle.
  ///
  /// In en, this message translates to:
  /// **'Add Cycle'**
  String get addCycle;

  /// No description provided for @addTimer.
  ///
  /// In en, this message translates to:
  /// **'Add Timer'**
  String get addTimer;

  /// No description provided for @cyclockName.
  ///
  /// In en, this message translates to:
  /// **'Cyclock Name'**
  String get cyclockName;

  /// No description provided for @cyclockIcon.
  ///
  /// In en, this message translates to:
  /// **'Cyclock icon'**
  String get cyclockIcon;

  /// No description provided for @completionCue.
  ///
  /// In en, this message translates to:
  /// **'Completion cue *'**
  String get completionCue;

  /// No description provided for @completionCueHelp.
  ///
  /// In en, this message translates to:
  /// **'Required; adds the final End step and plays once when that step begins.'**
  String get completionCueHelp;

  /// No description provided for @previewCompletionCue.
  ///
  /// In en, this message translates to:
  /// **'Preview completion cue'**
  String get previewCompletionCue;

  /// No description provided for @startWithFuse.
  ///
  /// In en, this message translates to:
  /// **'Start with Fuse?'**
  String get startWithFuse;

  /// No description provided for @secondsShort.
  ///
  /// In en, this message translates to:
  /// **'{seconds} sec'**
  String secondsShort(int seconds);

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @fuseDuration.
  ///
  /// In en, this message translates to:
  /// **'Fuse Duration'**
  String get fuseDuration;

  /// No description provided for @secondsUnit.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String secondsUnit(int seconds);

  /// No description provided for @cycleName.
  ///
  /// In en, this message translates to:
  /// **'Cycle Name'**
  String get cycleName;

  /// No description provided for @loops.
  ///
  /// In en, this message translates to:
  /// **'Loops'**
  String get loops;

  /// No description provided for @cycleColor.
  ///
  /// In en, this message translates to:
  /// **'Cycle color: '**
  String get cycleColor;

  /// No description provided for @interCycleFuse.
  ///
  /// In en, this message translates to:
  /// **'Inter-cycle fuse'**
  String get interCycleFuse;

  /// No description provided for @interCycleFuseHelp.
  ///
  /// In en, this message translates to:
  /// **'Plays after each loop except the final loop by default.'**
  String get interCycleFuseHelp;

  /// No description provided for @previewInterCycleFuse.
  ///
  /// In en, this message translates to:
  /// **'Preview inter-cycle fuse'**
  String get previewInterCycleFuse;

  /// No description provided for @playFuseAfterFinalLoop.
  ///
  /// In en, this message translates to:
  /// **'Play fuse after final loop too'**
  String get playFuseAfterFinalLoop;

  /// No description provided for @playFuseAfterFinalLoopHelp.
  ///
  /// In en, this message translates to:
  /// **'On the final cycle, the End step follows this fuse.'**
  String get playFuseAfterFinalLoopHelp;

  /// No description provided for @task.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get task;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get minutesShort;

  /// No description provided for @secondsFieldShort.
  ///
  /// In en, this message translates to:
  /// **'Sec'**
  String get secondsFieldShort;

  /// No description provided for @timerColor.
  ///
  /// In en, this message translates to:
  /// **'Timer color: '**
  String get timerColor;

  /// No description provided for @previewSound.
  ///
  /// In en, this message translates to:
  /// **'Preview sound'**
  String get previewSound;

  /// No description provided for @timerCue.
  ///
  /// In en, this message translates to:
  /// **'Timer cue'**
  String get timerCue;

  /// No description provided for @defaultCycleName.
  ///
  /// In en, this message translates to:
  /// **'Cycle {number}'**
  String defaultCycleName(int number);

  /// No description provided for @defaultWorkName.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get defaultWorkName;

  /// No description provided for @defaultTimerName.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get defaultTimerName;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get enterName;

  /// No description provided for @addAtLeastOneCycle.
  ///
  /// In en, this message translates to:
  /// **'Add at least one cycle.'**
  String get addAtLeastOneCycle;

  /// No description provided for @selectCompletionCue.
  ///
  /// In en, this message translates to:
  /// **'Select a completion cue.'**
  String get selectCompletionCue;

  /// No description provided for @allCyclesNeedTimers.
  ///
  /// In en, this message translates to:
  /// **'All cycles must have timers'**
  String get allCyclesNeedTimers;

  /// No description provided for @timerCannotBeZero.
  ///
  /// In en, this message translates to:
  /// **'Timer “{name}” in Cycle {cycle} cannot be 0:00.'**
  String timerCannotBeZero(String name, int cycle);

  /// No description provided for @timerTooLong.
  ///
  /// In en, this message translates to:
  /// **'Timer “{name}” in Cycle {cycle} is too long (max 90:59).'**
  String timerTooLong(String name, int cycle);

  /// No description provided for @workoutComplete.
  ///
  /// In en, this message translates to:
  /// **'Workout Complete!'**
  String get workoutComplete;

  /// No description provided for @enableFloatingControl.
  ///
  /// In en, this message translates to:
  /// **'Enable floating Cyclock control?'**
  String get enableFloatingControl;

  /// No description provided for @floatingControlExplanation.
  ///
  /// In en, this message translates to:
  /// **'Android requires “Display over other apps” access to show the floating control while Cyclocks is in the background. You can continue without it and use the notification controls instead.'**
  String get floatingControlExplanation;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @couldNotSavePermissionChoice.
  ///
  /// In en, this message translates to:
  /// **'Could not save permission choice: {error}'**
  String couldNotSavePermissionChoice(Object error);

  /// No description provided for @jumpToStepQuestion.
  ///
  /// In en, this message translates to:
  /// **'Jump to Step?'**
  String get jumpToStepQuestion;

  /// No description provided for @jumpToStepConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Do you want to skip to “{name}”?'**
  String jumpToStepConfirmation(String name);

  /// No description provided for @jump.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get jump;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get starting;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @previousCyclockStep.
  ///
  /// In en, this message translates to:
  /// **'Previous Cyclock step'**
  String get previousCyclockStep;

  /// No description provided for @pauseCyclock.
  ///
  /// In en, this message translates to:
  /// **'Pause Cyclock'**
  String get pauseCyclock;

  /// No description provided for @resumeCyclock.
  ///
  /// In en, this message translates to:
  /// **'Resume Cyclock'**
  String get resumeCyclock;

  /// No description provided for @nextCyclockStep.
  ///
  /// In en, this message translates to:
  /// **'Next Cyclock step'**
  String get nextCyclockStep;

  /// No description provided for @qrSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Cyclocks QR sync'**
  String get qrSyncTitle;

  /// No description provided for @scanQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Cyclocks QR'**
  String get scanQrTitle;

  /// No description provided for @scanFromMobile.
  ///
  /// In en, this message translates to:
  /// **'Scan this from Cyclocks on Android or iOS'**
  String get scanFromMobile;

  /// No description provided for @singleQrHelp.
  ///
  /// In en, this message translates to:
  /// **'Keep the QR code visible until the phone confirms the import.'**
  String get singleQrHelp;

  /// No description provided for @multipleQrHelp.
  ///
  /// In en, this message translates to:
  /// **'Keep the phone pointed at the screen while the QR frames advance automatically.'**
  String get multipleQrHelp;

  /// No description provided for @qrFrameSemantics.
  ///
  /// In en, this message translates to:
  /// **'Cyclocks QR frame {current} of {total}'**
  String qrFrameSemantics(int current, int total);

  /// No description provided for @cyclocksInOneQr.
  ///
  /// In en, this message translates to:
  /// **'{count} Cyclocks in one QR code'**
  String cyclocksInOneQr(int count);

  /// No description provided for @frameOf.
  ///
  /// In en, this message translates to:
  /// **'Frame {current} of {total}'**
  String frameOf(int current, int total);

  /// No description provided for @previousFrame.
  ///
  /// In en, this message translates to:
  /// **'Previous frame'**
  String get previousFrame;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @nextFrame.
  ///
  /// In en, this message translates to:
  /// **'Next frame'**
  String get nextFrame;

  /// No description provided for @toggleFlashlight.
  ///
  /// In en, this message translates to:
  /// **'Toggle flashlight'**
  String get toggleFlashlight;

  /// No description provided for @switchCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get switchCamera;

  /// No description provided for @cameraError.
  ///
  /// In en, this message translates to:
  /// **'Cyclocks could not open the camera. Allow camera access in system settings and try again.\n\n{errorCode}'**
  String cameraError(Object errorCode);

  /// No description provided for @importingCyclocks.
  ///
  /// In en, this message translates to:
  /// **'Importing Cyclocks…'**
  String get importingCyclocks;

  /// No description provided for @pointCameraAtQr.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a Cyclocks QR code.'**
  String get pointCameraAtQr;

  /// No description provided for @scannedQrFrames.
  ///
  /// In en, this message translates to:
  /// **'Scanned {received} of {total} QR frames. Keep the camera pointed at the screen.'**
  String scannedQrFrames(int received, int total);

  /// No description provided for @howToUseCyclock.
  ///
  /// In en, this message translates to:
  /// **'How to Use Cyclock'**
  String get howToUseCyclock;

  /// No description provided for @whatAreCyclocks.
  ///
  /// In en, this message translates to:
  /// **'What Are Cyclocks?'**
  String get whatAreCyclocks;

  /// No description provided for @whatAreCyclocksDescription.
  ///
  /// In en, this message translates to:
  /// **'A cyclock is a set of cycles, and a cycle is a set of timers. For example, the Pomodoro technique can be represented by repeating work-and-rest timer cycles.'**
  String get whatAreCyclocksDescription;

  /// No description provided for @browseCyclocks.
  ///
  /// In en, this message translates to:
  /// **'Browse Cyclocks'**
  String get browseCyclocks;

  /// No description provided for @browseCyclocksDescription.
  ///
  /// In en, this message translates to:
  /// **'On the main screen, you can see all your available cyclocks. Tap any cyclock to start it.'**
  String get browseCyclocksDescription;

  /// No description provided for @createCustomCyclocks.
  ///
  /// In en, this message translates to:
  /// **'Create Custom Cyclocks'**
  String get createCustomCyclocks;

  /// No description provided for @createCustomCyclocksDescription.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to create your own cyclock with custom cycles and timers.'**
  String get createCustomCyclocksDescription;

  /// No description provided for @cyclockStructure.
  ///
  /// In en, this message translates to:
  /// **'Cyclock Structure'**
  String get cyclockStructure;

  /// No description provided for @cyclockStructureDescription.
  ///
  /// In en, this message translates to:
  /// **'Each cyclock has a required final End step, an optional starting fuse, and one or more cycles containing timers. Every timer can use its own starting cue.'**
  String get cyclockStructureDescription;

  /// No description provided for @fuseTimer.
  ///
  /// In en, this message translates to:
  /// **'Fuse Timer'**
  String get fuseTimer;

  /// No description provided for @fuseTimerDescription.
  ///
  /// In en, this message translates to:
  /// **'The starting fuse is an initial countdown with a looping sound. A cycle with two or more loops can also use an inter-cycle fuse after each loop. It skips the final loop by default, with a per-cycle option to play there too.'**
  String get fuseTimerDescription;

  /// No description provided for @timerStages.
  ///
  /// In en, this message translates to:
  /// **'Timer Stages'**
  String get timerStages;

  /// No description provided for @timerStagesDescription.
  ///
  /// In en, this message translates to:
  /// **'Each timer stage can have its own duration, color, and trigger sound.'**
  String get timerStagesDescription;

  /// No description provided for @cycles.
  ///
  /// In en, this message translates to:
  /// **'Cycles'**
  String get cycles;

  /// No description provided for @cyclesDescription.
  ///
  /// In en, this message translates to:
  /// **'Set each timer sequence to repeat from one to ten times. The required End step follows the final cycle and plays its cue once.'**
  String get cyclesDescription;

  /// No description provided for @runningCyclocks.
  ///
  /// In en, this message translates to:
  /// **'Running Cyclocks'**
  String get runningCyclocks;

  /// No description provided for @runningCyclocksDescription.
  ///
  /// In en, this message translates to:
  /// **'During execution, you can see visual representations of time remaining for each timer. You can also set individualized properties for each cyclock.'**
  String get runningCyclocksDescription;

  /// No description provided for @settingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Access settings to toggle dark mode, change language, export or import data, and read instructions.'**
  String get settingsDescription;

  /// No description provided for @defaultCyclocks.
  ///
  /// In en, this message translates to:
  /// **'Default Cyclocks:'**
  String get defaultCyclocks;

  /// No description provided for @pomodoro.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro'**
  String get pomodoro;

  /// No description provided for @pomodoroDescription.
  ///
  /// In en, this message translates to:
  /// **'60s fuse, 3 cycles of 25min work + 5min break, final cycle of 25min work + 30min break'**
  String get pomodoroDescription;

  /// No description provided for @squats.
  ///
  /// In en, this message translates to:
  /// **'Squats'**
  String get squats;

  /// No description provided for @squatsDescription.
  ///
  /// In en, this message translates to:
  /// **'10s fuse, 2 cycles of 2min exercise + 30s rest, final 2min exercise'**
  String get squatsDescription;

  /// No description provided for @stretching.
  ///
  /// In en, this message translates to:
  /// **'Stretching'**
  String get stretching;

  /// No description provided for @stretchingDescription.
  ///
  /// In en, this message translates to:
  /// **'10s fuse, 5 cycles of 45s stretch + 15s pause, final 45s stretch'**
  String get stretchingDescription;

  /// No description provided for @defaultCoreIntervals.
  ///
  /// In en, this message translates to:
  /// **'Core Intervals'**
  String get defaultCoreIntervals;

  /// No description provided for @defaultShortBreak.
  ///
  /// In en, this message translates to:
  /// **'Short Break'**
  String get defaultShortBreak;

  /// No description provided for @defaultFinalSet.
  ///
  /// In en, this message translates to:
  /// **'Final Set'**
  String get defaultFinalSet;

  /// No description provided for @defaultLongBreak.
  ///
  /// In en, this message translates to:
  /// **'Long Break'**
  String get defaultLongBreak;

  /// No description provided for @defaultSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get defaultSets;

  /// No description provided for @defaultExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get defaultExercise;

  /// No description provided for @defaultRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get defaultRest;

  /// No description provided for @defaultFinalBurn.
  ///
  /// In en, this message translates to:
  /// **'Final Burn'**
  String get defaultFinalBurn;

  /// No description provided for @fuse.
  ///
  /// In en, this message translates to:
  /// **'Fuse'**
  String get fuse;

  /// No description provided for @interCycleFuseStage.
  ///
  /// In en, this message translates to:
  /// **'Inter-cycle fuse'**
  String get interCycleFuseStage;

  /// No description provided for @end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get end;

  /// No description provided for @nextStageStarting.
  ///
  /// In en, this message translates to:
  /// **'Next stage starting'**
  String get nextStageStarting;

  /// No description provided for @upNext.
  ///
  /// In en, this message translates to:
  /// **'Up next: {name}'**
  String upNext(String name);

  /// No description provided for @cyclockComplete.
  ///
  /// In en, this message translates to:
  /// **'Cyclock complete!'**
  String get cyclockComplete;

  /// No description provided for @outOf.
  ///
  /// In en, this message translates to:
  /// **'{current} out of {total}'**
  String outOf(int current, int total);

  /// No description provided for @activeCyclock.
  ///
  /// In en, this message translates to:
  /// **'Active Cyclock'**
  String get activeCyclock;

  /// No description provided for @activeCyclockChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Controls for the currently active Cyclock'**
  String get activeCyclockChannelDescription;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @running.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get running;

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String timeRemaining(String time);

  /// No description provided for @openNotification.
  ///
  /// In en, this message translates to:
  /// **'Open notification'**
  String get openNotification;

  /// No description provided for @timerFinished.
  ///
  /// In en, this message translates to:
  /// **'Timer Finished'**
  String get timerFinished;

  /// No description provided for @timerAlerts.
  ///
  /// In en, this message translates to:
  /// **'Timer Alerts'**
  String get timerAlerts;

  /// No description provided for @timerAlertsDescription.
  ///
  /// In en, this message translates to:
  /// **'Alerts when a timer finishes'**
  String get timerAlertsDescription;

  /// No description provided for @iconTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get iconTimer;

  /// No description provided for @iconTomato.
  ///
  /// In en, this message translates to:
  /// **'Tomato'**
  String get iconTomato;

  /// No description provided for @iconClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get iconClock;

  /// No description provided for @iconHourglass.
  ///
  /// In en, this message translates to:
  /// **'Hourglass'**
  String get iconHourglass;

  /// No description provided for @iconStretching.
  ///
  /// In en, this message translates to:
  /// **'Stretching'**
  String get iconStretching;

  /// No description provided for @iconCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get iconCardio;

  /// No description provided for @iconStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get iconStrength;

  /// No description provided for @iconFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get iconFocus;

  /// No description provided for @iconStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get iconStudy;

  /// No description provided for @iconMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get iconMeditation;

  /// No description provided for @iconBreak.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get iconBreak;

  /// No description provided for @iconMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get iconMusic;

  /// No description provided for @iconChores.
  ///
  /// In en, this message translates to:
  /// **'Chores'**
  String get iconChores;

  /// No description provided for @soundAlert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get soundAlert;

  /// No description provided for @soundFuseBurn.
  ///
  /// In en, this message translates to:
  /// **'Fuse Burn'**
  String get soundFuseBurn;

  /// No description provided for @soundStaticTv.
  ///
  /// In en, this message translates to:
  /// **'Static TV'**
  String get soundStaticTv;

  /// No description provided for @soundTarzan.
  ///
  /// In en, this message translates to:
  /// **'Tarzan'**
  String get soundTarzan;

  /// No description provided for @soundCashRegister.
  ///
  /// In en, this message translates to:
  /// **'Cash Register'**
  String get soundCashRegister;

  /// No description provided for @soundDing.
  ///
  /// In en, this message translates to:
  /// **'Ding'**
  String get soundDing;

  /// No description provided for @soundDoubleDing.
  ///
  /// In en, this message translates to:
  /// **'Double Ding'**
  String get soundDoubleDing;

  /// No description provided for @soundXylophone.
  ///
  /// In en, this message translates to:
  /// **'Xylophone'**
  String get soundXylophone;

  /// No description provided for @soundPowerup.
  ///
  /// In en, this message translates to:
  /// **'Powerup'**
  String get soundPowerup;

  /// No description provided for @soundRooster.
  ///
  /// In en, this message translates to:
  /// **'Rooster'**
  String get soundRooster;

  /// No description provided for @soundScroll.
  ///
  /// In en, this message translates to:
  /// **'Scroll'**
  String get soundScroll;

  /// No description provided for @soundUnfolding.
  ///
  /// In en, this message translates to:
  /// **'Unfolding'**
  String get soundUnfolding;

  /// No description provided for @soundBeepThree.
  ///
  /// In en, this message translates to:
  /// **'Beep x3'**
  String get soundBeepThree;

  /// No description provided for @soundGameOn.
  ///
  /// In en, this message translates to:
  /// **'Game On!'**
  String get soundGameOn;

  /// No description provided for @soundHitCrowdCheers.
  ///
  /// In en, this message translates to:
  /// **'Hit, Crowd Cheers'**
  String get soundHitCrowdCheers;

  /// No description provided for @soundLongBell.
  ///
  /// In en, this message translates to:
  /// **'Long Bell'**
  String get soundLongBell;

  /// No description provided for @soundVictoryFanfare.
  ///
  /// In en, this message translates to:
  /// **'Victory Fanfare'**
  String get soundVictoryFanfare;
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
    'de',
    'en',
    'es',
    'fr',
    'hu',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hu':
      return AppLocalizationsHu();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
