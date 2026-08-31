// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Cyclocks';

  @override
  String get settings => 'Ajustes';

  @override
  String get general => 'General';

  @override
  String get permissions => 'Permisos';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get instructions => 'Instrucciones';

  @override
  String get createNewCyclock => 'Crear un Cyclock';

  @override
  String get appSettings => 'Ajustes de la aplicación';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get dataManagement => 'Gestión de datos';

  @override
  String get backupDisclaimer =>
      'Los nombres de los Cyclocks se usarán para identificar cada cyclock y la hora se usará como criterio de desempate para decidir cuál conservar. Por tanto, si el dispositivo 1 tiene un cyclock llamado C0 y el dispositivo 2 también tiene uno llamado C0, la última versión editada de C0 sobrescribirá la otra versión.';

  @override
  String get exportCyclockData => 'Exportar datos de Cyclocks';

  @override
  String get exportCyclockDataDescription =>
      'Guarda todos los Cyclocks en un archivo de copia .cyclocks con marca de tiempo.';

  @override
  String get importCyclockData => 'Importar datos de Cyclocks';

  @override
  String get importCyclockDataDescription =>
      'Combina una copia .cyclocks con los datos de este dispositivo.';

  @override
  String get showCyclocksQrCode => 'Mostrar código QR de Cyclocks';

  @override
  String get showCyclocksQrCodeDescription =>
      'Permite que un dispositivo Android o iOS escanee estos datos de Cyclocks.';

  @override
  String get scanCyclocksQrCode => 'Escanear código QR de Cyclocks';

  @override
  String get scanCyclocksQrCodeDescription =>
      'Combina los datos de Cyclocks mostrados en un dispositivo de escritorio o web.';

  @override
  String exportedCyclocks(int count, String filename) {
    return 'Se exportaron $count Cyclocks a $filename.';
  }

  @override
  String couldNotExportCyclockData(Object error) {
    return 'No se pudieron exportar los datos de Cyclocks: $error';
  }

  @override
  String couldNotImportCyclockData(Object error) {
    return 'No se pudieron importar los datos de Cyclocks: $error';
  }

  @override
  String couldNotCreateQrData(Object error) {
    return 'No se pudieron crear los datos QR de Cyclocks: $error';
  }

  @override
  String importComplete(int added, int replaced, int kept) {
    return 'Importación terminada: $added añadidos, $replaced reemplazados y $kept conservados.';
  }

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languagePortuguese => 'Portugués';

  @override
  String get languageFrench => 'Francés';

  @override
  String get languageGerman => 'Alemán';

  @override
  String get languageHungarian => 'Húngaro';

  @override
  String get languageChinese => 'Chino mandarín';

  @override
  String get refreshPermissions => 'Actualizar permisos';

  @override
  String get androidPermissionsDescription =>
      'Cyclocks comprueba estos permisos de Android al iniciar la aplicación y cada vez que se abre esta pestaña. El acceso a notificaciones y superposición puede concederse o revocarse mediante sus enlaces Gestionar permiso.';

  @override
  String get notificationPermissionDescription =>
      'Necesario para mostrar el icono de estado del Cyclock activo, la cuenta atrás, las alertas de etapa y los controles Pausar o Reanudar cuando la aplicación no está en primer plano.';

  @override
  String get displayOverOtherApps => 'Mostrar sobre otras aplicaciones';

  @override
  String get overlayPermissionDescription =>
      'Solo es necesario para el control flotante opcional de Cyclock que aparece sobre otras aplicaciones. Los controles de notificación siguen disponibles sin él.';

  @override
  String get alarmsAndReminders => 'Alarmas y recordatorios';

  @override
  String get alwaysAllowed => 'Siempre permitido';

  @override
  String get exactAlarmPermissionDescription =>
      'Siempre concedido en Android porque la temporización precisa de las etapas es esencial para Cyclocks. Este acceso no se puede revocar.';

  @override
  String couldNotRefreshAndroidPermissions(Object error) {
    return 'No se pudieron actualizar los permisos de Android. Inténtalo de nuevo.\n$error';
  }

  @override
  String couldNotOpenAndroidSettings(Object error) {
    return 'No se pudieron abrir los ajustes de Android: $error';
  }

  @override
  String get desktop => 'Escritorio';

  @override
  String desktopPermissionsDescription(String platform) {
    return 'Cyclocks comprueba la disponibilidad de notificaciones visuales de $platform al iniciar la aplicación y cada vez que se abre esta pestaña.';
  }

  @override
  String get visualNotifications => 'Notificaciones visuales';

  @override
  String get available => 'Disponible';

  @override
  String get unavailable => 'No disponible';

  @override
  String visualNotificationsDescription(String platformDetails) {
    return 'Muestra el nombre del Cyclock, el nombre de la etapa actual y su posición (por ejemplo, 1 de 6) al comenzar cada etapa. $platformDetails';
  }

  @override
  String get requestPermission => 'Solicitar permiso';

  @override
  String couldNotRefreshDesktopPermissions(String platform, Object error) {
    return 'No se pudo actualizar el acceso a notificaciones de $platform. Inténtalo de nuevo.\n$error';
  }

  @override
  String get macosNotificationExplanation =>
      'macOS requiere permiso para alertas de notificación; Cyclocks solo publica cuando está habilitado.';

  @override
  String get linuxNotificationExplanation =>
      'Linux no tiene un aviso de permisos por aplicación, por lo que la disponibilidad depende del servidor de notificaciones del escritorio y de que admita texto.';

  @override
  String get windowsNotificationExplanation =>
      'Windows no tiene un aviso de permisos por aplicación; los ajustes de notificaciones y Concentración determinan si aparecen los avisos enviados.';

  @override
  String get desktopNotificationExplanation =>
      'Tu entorno de escritorio decide si aparecen las notificaciones.';

  @override
  String get desktopNotificationSettingsDescription =>
      'Elige qué notificaciones visuales de escritorio envía Cyclocks. La entrega también depende del acceso mostrado en la pestaña Permisos y de los ajustes de notificación del sistema.';

  @override
  String get stepChanges => 'Cambios de etapa';

  @override
  String get stepChangesDescription =>
      'Muestra el nombre del Cyclock, la etapa actual y la posición cada vez que comienza una nueva etapa.';

  @override
  String couldNotSaveNotificationPreferences(Object error) {
    return 'No se pudieron guardar las preferencias de notificación del escritorio. Inténtalo de nuevo.\n$error';
  }

  @override
  String get managePermission => 'Gestionar permiso';

  @override
  String get granted => 'Concedido';

  @override
  String get notGranted => 'No concedido';

  @override
  String get checking => 'Comprobando…';

  @override
  String get deleteCyclockQuestion => '¿Eliminar Cyclock?';

  @override
  String deleteCyclockConfirmation(String name) {
    return '¿Seguro que quieres eliminar «$name»?';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String cyclockDeleted(String name) {
    return '$name eliminado';
  }

  @override
  String cyclockIconSemantics(String name) {
    return 'Icono de $name';
  }

  @override
  String get options => 'Opciones';

  @override
  String get edit => 'Editar';

  @override
  String get addCyclock => 'Añadir Cyclock';

  @override
  String get createCyclock => 'Crear Cyclock';

  @override
  String get editCyclock => 'Editar Cyclock';

  @override
  String get save => 'Guardar';

  @override
  String get cyclockProperties => 'Propiedades del Cyclock';

  @override
  String get cyclesAndTimers => 'Ciclos y temporizadores';

  @override
  String get addCycle => 'Añadir ciclo';

  @override
  String get addTimer => 'Añadir temporizador';

  @override
  String get cyclockName => 'Nombre del Cyclock';

  @override
  String get cyclockIcon => 'Icono del Cyclock';

  @override
  String get completionCue => 'Señal de finalización *';

  @override
  String get completionCueHelp =>
      'Obligatoria; añade la etapa final Fin y suena una vez al comenzar esa etapa.';

  @override
  String get previewCompletionCue => 'Previsualizar señal de finalización';

  @override
  String get startWithFuse => '¿Empezar con cuenta previa?';

  @override
  String secondsShort(int seconds) {
    return '$seconds s';
  }

  @override
  String get off => 'Desactivado';

  @override
  String get fuseDuration => 'Duración de la cuenta previa';

  @override
  String secondsUnit(int seconds) {
    return '$seconds s';
  }

  @override
  String get cycleName => 'Nombre del ciclo';

  @override
  String get loops => 'Repeticiones';

  @override
  String get cycleColor => 'Color del ciclo: ';

  @override
  String get interCycleFuse => 'Cuenta previa entre ciclos';

  @override
  String get interCycleFuseHelp =>
      'Se reproduce después de cada repetición, salvo la última, de forma predeterminada.';

  @override
  String get previewInterCycleFuse =>
      'Previsualizar cuenta previa entre ciclos';

  @override
  String get playFuseAfterFinalLoop =>
      'Reproducir también tras la última repetición';

  @override
  String get playFuseAfterFinalLoopHelp =>
      'En el ciclo final, la etapa Fin sigue a esta cuenta previa.';

  @override
  String get task => 'Tarea';

  @override
  String get minutesShort => 'Min';

  @override
  String get secondsFieldShort => 'Seg';

  @override
  String get timerColor => 'Color del temporizador: ';

  @override
  String get previewSound => 'Previsualizar sonido';

  @override
  String get timerCue => 'Señal del temporizador';

  @override
  String defaultCycleName(int number) {
    return 'Ciclo $number';
  }

  @override
  String get defaultWorkName => 'Trabajo';

  @override
  String get defaultTimerName => 'Temporizador';

  @override
  String get enterName => 'Introduce un nombre';

  @override
  String get addAtLeastOneCycle => 'Añade al menos un ciclo.';

  @override
  String get selectCompletionCue => 'Selecciona una señal de finalización.';

  @override
  String get allCyclesNeedTimers =>
      'Todos los ciclos deben tener temporizadores';

  @override
  String timerCannotBeZero(String name, int cycle) {
    return 'El temporizador «$name» del ciclo $cycle no puede ser 0:00.';
  }

  @override
  String timerTooLong(String name, int cycle) {
    return 'El temporizador «$name» del ciclo $cycle es demasiado largo (máx. 90:59).';
  }

  @override
  String get workoutComplete => '¡Entrenamiento terminado!';

  @override
  String get enableFloatingControl =>
      '¿Activar el control flotante de Cyclock?';

  @override
  String get floatingControlExplanation =>
      'Android requiere acceso a «Mostrar sobre otras aplicaciones» para mostrar el control flotante mientras Cyclocks está en segundo plano. Puedes continuar sin él y usar los controles de notificación.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String couldNotSavePermissionChoice(Object error) {
    return 'No se pudo guardar la elección de permiso: $error';
  }

  @override
  String get jumpToStepQuestion => '¿Saltar a la etapa?';

  @override
  String jumpToStepConfirmation(String name) {
    return '¿Quieres saltar a «$name»?';
  }

  @override
  String get jump => 'Saltar';

  @override
  String stepOf(int current, int total) {
    return 'Etapa $current de $total';
  }

  @override
  String get stop => 'Detener';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Reanudar';

  @override
  String get starting => 'Iniciando…';

  @override
  String get start => 'Iniciar';

  @override
  String get previousCyclockStep => 'Etapa anterior de Cyclock';

  @override
  String get pauseCyclock => 'Pausar Cyclock';

  @override
  String get resumeCyclock => 'Reanudar Cyclock';

  @override
  String get nextCyclockStep => 'Siguiente etapa de Cyclock';

  @override
  String get qrSyncTitle => 'Sincronización QR de Cyclocks';

  @override
  String get scanQrTitle => 'Escanear QR de Cyclocks';

  @override
  String get scanFromMobile => 'Escanéalo desde Cyclocks en Android o iOS';

  @override
  String get singleQrHelp =>
      'Mantén visible el código QR hasta que el teléfono confirme la importación.';

  @override
  String get multipleQrHelp =>
      'Mantén el teléfono apuntando a la pantalla mientras los cuadros QR avanzan automáticamente.';

  @override
  String qrFrameSemantics(int current, int total) {
    return 'Cuadro QR de Cyclocks $current de $total';
  }

  @override
  String cyclocksInOneQr(int count) {
    return '$count Cyclocks en un código QR';
  }

  @override
  String frameOf(int current, int total) {
    return 'Cuadro $current de $total';
  }

  @override
  String get previousFrame => 'Cuadro anterior';

  @override
  String get play => 'Reproducir';

  @override
  String get nextFrame => 'Cuadro siguiente';

  @override
  String get toggleFlashlight => 'Alternar linterna';

  @override
  String get switchCamera => 'Cambiar cámara';

  @override
  String cameraError(Object errorCode) {
    return 'Cyclocks no pudo abrir la cámara. Permite el acceso a la cámara en los ajustes del sistema e inténtalo de nuevo.\n\n$errorCode';
  }

  @override
  String get importingCyclocks => 'Importando Cyclocks…';

  @override
  String get pointCameraAtQr => 'Apunta la cámara a un código QR de Cyclocks.';

  @override
  String scannedQrFrames(int received, int total) {
    return 'Escaneados $received de $total cuadros QR. Mantén la cámara apuntando a la pantalla.';
  }

  @override
  String get howToUseCyclock => 'Cómo usar Cyclock';

  @override
  String get whatAreCyclocks => '¿Qué son los Cyclocks?';

  @override
  String get whatAreCyclocksDescription =>
      'Un cyclock es un conjunto de ciclos, y un ciclo es un conjunto de temporizadores. Por ejemplo, la técnica Pomodoro puede representarse repitiendo ciclos de temporizadores de trabajo y descanso.';

  @override
  String get browseCyclocks => 'Explorar Cyclocks';

  @override
  String get browseCyclocksDescription =>
      'En la pantalla principal puedes ver todos tus cyclocks disponibles. Toca uno para iniciarlo.';

  @override
  String get createCustomCyclocks => 'Crear Cyclocks personalizados';

  @override
  String get createCustomCyclocksDescription =>
      'Toca el botón + para crear tu propio cyclock con ciclos y temporizadores personalizados.';

  @override
  String get cyclockStructure => 'Estructura de Cyclock';

  @override
  String get cyclockStructureDescription =>
      'Cada cyclock tiene una etapa final Fin obligatoria, una cuenta previa inicial opcional y uno o más ciclos con temporizadores. Cada temporizador puede usar su propia señal inicial.';

  @override
  String get fuseTimer => 'Temporizador de cuenta previa';

  @override
  String get fuseTimerDescription =>
      'La cuenta previa inicial es una cuenta atrás con un sonido repetido. Un ciclo con dos o más repeticiones también puede usar una cuenta previa entre ciclos tras cada repetición. De forma predeterminada se omite en la última, pero puede activarse por ciclo.';

  @override
  String get timerStages => 'Etapas del temporizador';

  @override
  String get timerStagesDescription =>
      'Cada etapa puede tener su propia duración, color y sonido de activación.';

  @override
  String get cycles => 'Ciclos';

  @override
  String get cyclesDescription =>
      'Configura cada secuencia para que se repita de una a diez veces. La etapa Fin obligatoria sigue al ciclo final y reproduce su señal una vez.';

  @override
  String get runningCyclocks => 'Cyclocks en ejecución';

  @override
  String get runningCyclocksDescription =>
      'Durante la ejecución puedes ver representaciones visuales del tiempo restante de cada temporizador. También puedes definir propiedades individuales para cada cyclock.';

  @override
  String get settingsDescription =>
      'Accede a los ajustes para cambiar el modo oscuro y el idioma, exportar o importar datos y leer las instrucciones.';

  @override
  String get defaultCyclocks => 'Cyclocks predeterminados:';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get pomodoroDescription =>
      'Cuenta previa de 60 s, 3 ciclos de 25 min de trabajo + 5 min de descanso y ciclo final de 25 min de trabajo + 30 min de descanso';

  @override
  String get squats => 'Sentadillas';

  @override
  String get squatsDescription =>
      'Cuenta previa de 10 s, 2 ciclos de 2 min de ejercicio + 30 s de descanso y 2 min finales de ejercicio';

  @override
  String get stretching => 'Estiramientos';

  @override
  String get stretchingDescription =>
      'Cuenta previa de 10 s, 5 ciclos de 45 s de estiramiento + 15 s de pausa y 45 s finales de estiramiento';

  @override
  String get defaultCoreIntervals => 'Intervalos principales';

  @override
  String get defaultShortBreak => 'Descanso corto';

  @override
  String get defaultFinalSet => 'Serie final';

  @override
  String get defaultLongBreak => 'Descanso largo';

  @override
  String get defaultSets => 'Series';

  @override
  String get defaultExercise => 'Ejercicio';

  @override
  String get defaultRest => 'Descanso';

  @override
  String get defaultFinalBurn => 'Esfuerzo final';

  @override
  String get fuse => 'Cuenta previa';

  @override
  String get interCycleFuseStage => 'Cuenta previa entre ciclos';

  @override
  String get end => 'Fin';

  @override
  String get nextStageStarting => 'Comienza la siguiente etapa';

  @override
  String upNext(String name) {
    return 'A continuación: $name';
  }

  @override
  String get cyclockComplete => '¡Cyclock terminado!';

  @override
  String outOf(int current, int total) {
    return '$current de $total';
  }

  @override
  String get activeCyclock => 'Cyclock activo';

  @override
  String get activeCyclockChannelDescription => 'Controles del Cyclock activo';

  @override
  String get paused => 'En pausa';

  @override
  String get running => 'En ejecución';

  @override
  String timeRemaining(String time) {
    return 'Quedan $time';
  }

  @override
  String get openNotification => 'Abrir notificación';

  @override
  String get timerFinished => 'Temporizador terminado';

  @override
  String get timerAlerts => 'Alertas del temporizador';

  @override
  String get timerAlertsDescription => 'Alertas al finalizar un temporizador';

  @override
  String get iconTimer => 'Temporizador';

  @override
  String get iconTomato => 'Tomate';

  @override
  String get iconClock => 'Reloj';

  @override
  String get iconHourglass => 'Reloj de arena';

  @override
  String get iconStretching => 'Estiramientos';

  @override
  String get iconCardio => 'Cardio';

  @override
  String get iconStrength => 'Fuerza';

  @override
  String get iconFocus => 'Concentración';

  @override
  String get iconStudy => 'Estudio';

  @override
  String get iconMeditation => 'Meditación';

  @override
  String get iconBreak => 'Descanso';

  @override
  String get iconMusic => 'Música';

  @override
  String get iconChores => 'Tareas domésticas';

  @override
  String get soundAlert => 'Alerta';

  @override
  String get soundFuseBurn => 'Mecha encendida';

  @override
  String get soundStaticTv => 'Estática de TV';

  @override
  String get soundTarzan => 'Tarzán';

  @override
  String get soundCashRegister => 'Caja registradora';

  @override
  String get soundDing => 'Campanilla';

  @override
  String get soundDoubleDing => 'Campanilla doble';

  @override
  String get soundXylophone => 'Xilófono';

  @override
  String get soundPowerup => 'Potenciador';

  @override
  String get soundRooster => 'Gallo';

  @override
  String get soundScroll => 'Pergamino';

  @override
  String get soundUnfolding => 'Despliegue';

  @override
  String get soundBeepThree => '3 pitidos';

  @override
  String get soundGameOn => '¡A jugar!';

  @override
  String get soundHitCrowdCheers => 'Golpe y vítores';

  @override
  String get soundLongBell => 'Campana larga';

  @override
  String get soundVictoryFanfare => 'Fanfarria de victoria';
}

/// The translations for Spanish Castilian, as used in Latin America and the Caribbean (`es_419`).
class AppLocalizationsEs419 extends AppLocalizationsEs {
  AppLocalizationsEs419() : super('es_419');
}
