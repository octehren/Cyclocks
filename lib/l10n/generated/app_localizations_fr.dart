// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Cyclocks';

  @override
  String get settings => 'Paramètres';

  @override
  String get general => 'Général';

  @override
  String get permissions => 'Autorisations';

  @override
  String get notifications => 'Notifications';

  @override
  String get instructions => 'Instructions';

  @override
  String get createNewCyclock => 'Créer un Cyclock';

  @override
  String get appSettings => 'Paramètres de l’application';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get language => 'Langue';

  @override
  String get dataManagement => 'Gestion des données';

  @override
  String get backupDisclaimer =>
      'Les noms des Cyclocks serviront à identifier chaque cyclock et l’heure servira de critère de départage pour déterminer lequel conserver. Ainsi, si l’appareil 1 possède un cyclock nommé C0 et l’appareil 2 également, la version de C0 modifiée en dernier remplacera l’autre.';

  @override
  String get exportCyclockData => 'Exporter les données Cyclock';

  @override
  String get exportCyclockDataDescription =>
      'Enregistre tous les Cyclocks dans une sauvegarde .cyclocks horodatée.';

  @override
  String get importCyclockData => 'Importer les données Cyclock';

  @override
  String get importCyclockDataDescription =>
      'Fusionne une sauvegarde .cyclocks avec les données de cet appareil.';

  @override
  String get showCyclocksQrCode => 'Afficher le code QR Cyclocks';

  @override
  String get showCyclocksQrCodeDescription =>
      'Permet à un appareil Android ou iOS de scanner ces données Cyclock.';

  @override
  String get scanCyclocksQrCode => 'Scanner le code QR Cyclocks';

  @override
  String get scanCyclocksQrCodeDescription =>
      'Fusionne les données Cyclock affichées sur un ordinateur ou un appareil web.';

  @override
  String exportedCyclocks(int count, String filename) {
    return '$count Cyclocks exportés vers $filename.';
  }

  @override
  String couldNotExportCyclockData(Object error) {
    return 'Impossible d’exporter les données Cyclock : $error';
  }

  @override
  String couldNotImportCyclockData(Object error) {
    return 'Impossible d’importer les données Cyclock : $error';
  }

  @override
  String couldNotCreateQrData(Object error) {
    return 'Impossible de créer les données QR Cyclocks : $error';
  }

  @override
  String importComplete(int added, int replaced, int kept) {
    return 'Importation terminée : $added ajoutés, $replaced remplacés et $kept conservés.';
  }

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageSpanish => 'Espagnol';

  @override
  String get languagePortuguese => 'Portugais';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageGerman => 'Allemand';

  @override
  String get languageHungarian => 'Hongrois';

  @override
  String get languageChinese => 'Chinois mandarin';

  @override
  String get refreshPermissions => 'Actualiser les autorisations';

  @override
  String get androidPermissionsDescription =>
      'Cyclocks vérifie ces autorisations Android au démarrage et à chaque ouverture de cet onglet. L’accès aux notifications et à la superposition peut être accordé ou révoqué via les liens Gérer l’autorisation.';

  @override
  String get notificationPermissionDescription =>
      'Nécessaire pour afficher l’icône d’état du Cyclock actif, le compte à rebours, les alertes d’étape et les commandes Pause ou Reprendre lorsque l’application n’est pas au premier plan.';

  @override
  String get displayOverOtherApps =>
      'Afficher par-dessus les autres applications';

  @override
  String get overlayPermissionDescription =>
      'Nécessaire uniquement pour la commande Cyclock flottante facultative qui apparaît sur les autres applications. Les commandes de notification restent disponibles sans cet accès.';

  @override
  String get alarmsAndReminders => 'Alarmes et rappels';

  @override
  String get alwaysAllowed => 'Toujours autorisé';

  @override
  String get exactAlarmPermissionDescription =>
      'Toujours accordé sur Android, car la précision des étapes est essentielle à Cyclocks. Cet accès ne peut pas être révoqué.';

  @override
  String couldNotRefreshAndroidPermissions(Object error) {
    return 'Impossible d’actualiser les autorisations Android. Réessayez.\n$error';
  }

  @override
  String couldNotOpenAndroidSettings(Object error) {
    return 'Impossible d’ouvrir les paramètres Android : $error';
  }

  @override
  String get desktop => 'Ordinateur';

  @override
  String desktopPermissionsDescription(String platform) {
    return 'Cyclocks vérifie la disponibilité des notifications visuelles de $platform au démarrage et à chaque ouverture de cet onglet.';
  }

  @override
  String get visualNotifications => 'Notifications visuelles';

  @override
  String get available => 'Disponible';

  @override
  String get unavailable => 'Indisponible';

  @override
  String visualNotificationsDescription(String platformDetails) {
    return 'Affiche le nom du Cyclock, l’étape actuelle et sa position (par exemple 1 sur 6) au début de chaque étape. $platformDetails';
  }

  @override
  String get requestPermission => 'Demander l’autorisation';

  @override
  String couldNotRefreshDesktopPermissions(String platform, Object error) {
    return 'Impossible d’actualiser l’accès aux notifications de $platform. Réessayez.\n$error';
  }

  @override
  String get macosNotificationExplanation =>
      'macOS exige l’autorisation des alertes de notification ; Cyclocks ne publie que si elle est activée.';

  @override
  String get linuxNotificationExplanation =>
      'Linux n’a pas de demande d’autorisation par application ; la disponibilité dépend donc du serveur de notifications du bureau et de sa prise en charge du texte.';

  @override
  String get windowsNotificationExplanation =>
      'Windows n’a pas de demande d’autorisation par application ; les paramètres de notification et de concentration déterminent si les notifications apparaissent.';

  @override
  String get desktopNotificationExplanation =>
      'Votre environnement de bureau décide si les notifications apparaissent.';

  @override
  String get desktopNotificationSettingsDescription =>
      'Choisissez les notifications visuelles de bureau envoyées par Cyclocks. Leur diffusion dépend toujours de l’accès indiqué dans l’onglet Autorisations et des paramètres système.';

  @override
  String get stepChanges => 'Changements d’étape';

  @override
  String get stepChangesDescription =>
      'Affiche le nom du Cyclock, l’étape actuelle et sa position au début de chaque nouvelle étape.';

  @override
  String couldNotSaveNotificationPreferences(Object error) {
    return 'Impossible d’enregistrer les préférences de notification du bureau. Réessayez.\n$error';
  }

  @override
  String get managePermission => 'Gérer l’autorisation';

  @override
  String get granted => 'Accordée';

  @override
  String get notGranted => 'Non accordée';

  @override
  String get checking => 'Vérification…';

  @override
  String get deleteCyclockQuestion => 'Supprimer le Cyclock ?';

  @override
  String deleteCyclockConfirmation(String name) {
    return 'Voulez-vous vraiment supprimer « $name » ?';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String cyclockDeleted(String name) {
    return '$name supprimé';
  }

  @override
  String cyclockIconSemantics(String name) {
    return 'Icône de $name';
  }

  @override
  String get options => 'Options';

  @override
  String get edit => 'Modifier';

  @override
  String get addCyclock => 'Ajouter un Cyclock';

  @override
  String get createCyclock => 'Créer un Cyclock';

  @override
  String get editCyclock => 'Modifier le Cyclock';

  @override
  String get save => 'Enregistrer';

  @override
  String get cyclockProperties => 'Propriétés du Cyclock';

  @override
  String get cyclesAndTimers => 'Cycles et minuteurs';

  @override
  String get addCycle => 'Ajouter un cycle';

  @override
  String get addTimer => 'Ajouter un minuteur';

  @override
  String get cyclockName => 'Nom du Cyclock';

  @override
  String get cyclockIcon => 'Icône du Cyclock';

  @override
  String get completionCue => 'Signal de fin *';

  @override
  String get completionCueHelp =>
      'Obligatoire ; ajoute l’étape finale Fin et joue le signal une fois au début de cette étape.';

  @override
  String get previewCompletionCue => 'Écouter le signal de fin';

  @override
  String get startWithFuse => 'Commencer par un décompte ?';

  @override
  String secondsShort(int seconds) {
    return '$seconds s';
  }

  @override
  String get off => 'Désactivé';

  @override
  String get fuseDuration => 'Durée du décompte';

  @override
  String secondsUnit(int seconds) {
    return '$seconds s';
  }

  @override
  String get cycleName => 'Nom du cycle';

  @override
  String get loops => 'Répétitions';

  @override
  String get cycleColor => 'Couleur du cycle : ';

  @override
  String get interCycleFuse => 'Décompte entre cycles';

  @override
  String get interCycleFuseHelp =>
      'Joué après chaque répétition sauf la dernière par défaut.';

  @override
  String get previewInterCycleFuse => 'Écouter le décompte entre cycles';

  @override
  String get playFuseAfterFinalLoop =>
      'Jouer aussi après la dernière répétition';

  @override
  String get playFuseAfterFinalLoopHelp =>
      'Dans le dernier cycle, l’étape Fin suit ce décompte.';

  @override
  String get task => 'Tâche';

  @override
  String get minutesShort => 'Min';

  @override
  String get secondsFieldShort => 'Sec';

  @override
  String get timerColor => 'Couleur du minuteur : ';

  @override
  String get previewSound => 'Écouter le son';

  @override
  String get timerCue => 'Signal du minuteur';

  @override
  String defaultCycleName(int number) {
    return 'Cycle $number';
  }

  @override
  String get defaultWorkName => 'Travail';

  @override
  String get defaultTimerName => 'Minuteur';

  @override
  String get enterName => 'Saisissez un nom';

  @override
  String get addAtLeastOneCycle => 'Ajoutez au moins un cycle.';

  @override
  String get selectCompletionCue => 'Choisissez un signal de fin.';

  @override
  String get allCyclesNeedTimers =>
      'Tous les cycles doivent contenir des minuteurs';

  @override
  String timerCannotBeZero(String name, int cycle) {
    return 'Le minuteur « $name » du cycle $cycle ne peut pas durer 0:00.';
  }

  @override
  String timerTooLong(String name, int cycle) {
    return 'Le minuteur « $name » du cycle $cycle est trop long (max. 90:59).';
  }

  @override
  String get workoutComplete => 'Entraînement terminé !';

  @override
  String get enableFloatingControl => 'Activer la commande Cyclock flottante ?';

  @override
  String get floatingControlExplanation =>
      'Android exige l’accès « Afficher par-dessus les autres applications » pour montrer la commande flottante lorsque Cyclocks est en arrière-plan. Vous pouvez continuer sans et utiliser les commandes de notification.';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String couldNotSavePermissionChoice(Object error) {
    return 'Impossible d’enregistrer le choix d’autorisation : $error';
  }

  @override
  String get jumpToStepQuestion => 'Aller à cette étape ?';

  @override
  String jumpToStepConfirmation(String name) {
    return 'Voulez-vous passer à « $name » ?';
  }

  @override
  String get jump => 'Aller';

  @override
  String stepOf(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get stop => 'Arrêter';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Reprendre';

  @override
  String get starting => 'Démarrage…';

  @override
  String get start => 'Démarrer';

  @override
  String get previousCyclockStep => 'Étape Cyclock précédente';

  @override
  String get pauseCyclock => 'Mettre le Cyclock en pause';

  @override
  String get resumeCyclock => 'Reprendre le Cyclock';

  @override
  String get nextCyclockStep => 'Étape Cyclock suivante';

  @override
  String get qrSyncTitle => 'Synchronisation QR Cyclocks';

  @override
  String get scanQrTitle => 'Scanner le QR Cyclocks';

  @override
  String get scanFromMobile =>
      'Scannez ceci depuis Cyclocks sur Android ou iOS';

  @override
  String get singleQrHelp =>
      'Gardez le code QR visible jusqu’à ce que le téléphone confirme l’importation.';

  @override
  String get multipleQrHelp =>
      'Gardez le téléphone dirigé vers l’écran pendant le défilement automatique des images QR.';

  @override
  String qrFrameSemantics(int current, int total) {
    return 'Image QR Cyclocks $current sur $total';
  }

  @override
  String cyclocksInOneQr(int count) {
    return '$count Cyclocks dans un code QR';
  }

  @override
  String frameOf(int current, int total) {
    return 'Image $current sur $total';
  }

  @override
  String get previousFrame => 'Image précédente';

  @override
  String get play => 'Lire';

  @override
  String get nextFrame => 'Image suivante';

  @override
  String get toggleFlashlight => 'Activer ou désactiver la lampe';

  @override
  String get switchCamera => 'Changer de caméra';

  @override
  String cameraError(Object errorCode) {
    return 'Cyclocks n’a pas pu ouvrir la caméra. Autorisez son accès dans les paramètres système et réessayez.\n\n$errorCode';
  }

  @override
  String get importingCyclocks => 'Importation des Cyclocks…';

  @override
  String get pointCameraAtQr => 'Dirigez la caméra vers un code QR Cyclocks.';

  @override
  String scannedQrFrames(int received, int total) {
    return '$received images QR sur $total scannées. Gardez la caméra dirigée vers l’écran.';
  }

  @override
  String get howToUseCyclock => 'Utiliser Cyclock';

  @override
  String get whatAreCyclocks => 'Que sont les Cyclocks ?';

  @override
  String get whatAreCyclocksDescription =>
      'Un cyclock est un ensemble de cycles, et un cycle est un ensemble de minuteurs. Par exemple, la technique Pomodoro peut être représentée par la répétition de cycles de travail et de repos.';

  @override
  String get browseCyclocks => 'Parcourir les Cyclocks';

  @override
  String get browseCyclocksDescription =>
      'L’écran principal présente tous vos cyclocks disponibles. Touchez-en un pour le démarrer.';

  @override
  String get createCustomCyclocks => 'Créer des Cyclocks personnalisés';

  @override
  String get createCustomCyclocksDescription =>
      'Touchez le bouton + pour créer votre cyclock avec des cycles et minuteurs personnalisés.';

  @override
  String get cyclockStructure => 'Structure d’un Cyclock';

  @override
  String get cyclockStructureDescription =>
      'Chaque cyclock comporte une étape finale Fin obligatoire, un décompte initial facultatif et un ou plusieurs cycles contenant des minuteurs. Chaque minuteur peut utiliser son propre signal de départ.';

  @override
  String get fuseTimer => 'Minuteur de décompte';

  @override
  String get fuseTimerDescription =>
      'Le décompte initial comporte un son en boucle. Un cycle d’au moins deux répétitions peut aussi utiliser un décompte entre les cycles. La dernière répétition est ignorée par défaut, mais une option permet de l’activer.';

  @override
  String get timerStages => 'Étapes du minuteur';

  @override
  String get timerStagesDescription =>
      'Chaque étape peut avoir sa propre durée, couleur et son de déclenchement.';

  @override
  String get cycles => 'Cycles';

  @override
  String get cyclesDescription =>
      'Faites répéter chaque séquence de une à dix fois. L’étape Fin obligatoire suit le dernier cycle et joue son signal une fois.';

  @override
  String get runningCyclocks => 'Cyclocks en cours';

  @override
  String get runningCyclocksDescription =>
      'Pendant l’exécution, vous pouvez voir le temps restant de chaque minuteur. Vous pouvez aussi définir les propriétés de chaque cyclock.';

  @override
  String get settingsDescription =>
      'Accédez aux paramètres pour changer le mode sombre et la langue, exporter ou importer des données et lire les instructions.';

  @override
  String get defaultCyclocks => 'Cyclocks par défaut :';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get pomodoroDescription =>
      'Décompte de 60 s, 3 cycles de 25 min de travail + 5 min de pause, puis cycle final de 25 min de travail + 30 min de pause';

  @override
  String get squats => 'Squats';

  @override
  String get squatsDescription =>
      'Décompte de 10 s, 2 cycles de 2 min d’exercice + 30 s de repos, puis 2 min finales d’exercice';

  @override
  String get stretching => 'Étirements';

  @override
  String get stretchingDescription =>
      'Décompte de 10 s, 5 cycles de 45 s d’étirement + 15 s de pause, puis 45 s finales d’étirement';

  @override
  String get defaultCoreIntervals => 'Intervalles principaux';

  @override
  String get defaultShortBreak => 'Pause courte';

  @override
  String get defaultFinalSet => 'Série finale';

  @override
  String get defaultLongBreak => 'Pause longue';

  @override
  String get defaultSets => 'Séries';

  @override
  String get defaultExercise => 'Exercice';

  @override
  String get defaultRest => 'Repos';

  @override
  String get defaultFinalBurn => 'Effort final';

  @override
  String get fuse => 'Décompte';

  @override
  String get interCycleFuseStage => 'Décompte entre cycles';

  @override
  String get end => 'Fin';

  @override
  String get nextStageStarting => 'Début de la prochaine étape';

  @override
  String upNext(String name) {
    return 'À suivre : $name';
  }

  @override
  String get cyclockComplete => 'Cyclock terminé !';

  @override
  String outOf(int current, int total) {
    return '$current sur $total';
  }

  @override
  String get activeCyclock => 'Cyclock actif';

  @override
  String get activeCyclockChannelDescription =>
      'Commandes du Cyclock actuellement actif';

  @override
  String get paused => 'En pause';

  @override
  String get running => 'En cours';

  @override
  String timeRemaining(String time) {
    return '$time restantes';
  }

  @override
  String get openNotification => 'Ouvrir notification';

  @override
  String get timerFinished => 'Minuteur terminé';

  @override
  String get timerAlerts => 'Alertes du minuteur';

  @override
  String get timerAlertsDescription => 'Alertes à la fin d’un minuteur';

  @override
  String get iconTimer => 'Minuteur';

  @override
  String get iconTomato => 'Tomate';

  @override
  String get iconClock => 'Horloge';

  @override
  String get iconHourglass => 'Sablier';

  @override
  String get iconStretching => 'Étirements';

  @override
  String get iconCardio => 'Cardio';

  @override
  String get iconStrength => 'Force';

  @override
  String get iconFocus => 'Concentration';

  @override
  String get iconStudy => 'Étude';

  @override
  String get iconMeditation => 'Méditation';

  @override
  String get iconBreak => 'Pause';

  @override
  String get iconMusic => 'Musique';

  @override
  String get iconChores => 'Corvées';

  @override
  String get soundAlert => 'Alerte';

  @override
  String get soundFuseBurn => 'Mèche allumée';

  @override
  String get soundStaticTv => 'Parasites TV';

  @override
  String get soundTarzan => 'Tarzan';

  @override
  String get soundCashRegister => 'Caisse enregistreuse';

  @override
  String get soundDing => 'Clochette';

  @override
  String get soundDoubleDing => 'Double clochette';

  @override
  String get soundXylophone => 'Xylophone';

  @override
  String get soundPowerup => 'Bonus';

  @override
  String get soundRooster => 'Coq';

  @override
  String get soundScroll => 'Parchemin';

  @override
  String get soundUnfolding => 'Déploiement';

  @override
  String get soundBeepThree => '3 bips';

  @override
  String get soundGameOn => 'C’est parti !';

  @override
  String get soundHitCrowdCheers => 'Impact et acclamations';

  @override
  String get soundLongBell => 'Longue cloche';

  @override
  String get soundVictoryFanfare => 'Fanfare de victoire';
}
