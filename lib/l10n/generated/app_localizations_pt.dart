// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Cyclocks';

  @override
  String get settings => 'Definições';

  @override
  String get general => 'Geral';

  @override
  String get permissions => 'Permissões';

  @override
  String get notifications => 'Notificações';

  @override
  String get instructions => 'Instruções';

  @override
  String get createNewCyclock => 'Criar novo Cyclock';

  @override
  String get appSettings => 'Definições da aplicação';

  @override
  String get darkMode => 'Modo escuro';

  @override
  String get language => 'Idioma';

  @override
  String get dataManagement => 'Gestão de dados';

  @override
  String get backupDisclaimer =>
      'Os nomes dos Cyclocks serão usados para identificar cada cyclock e a hora será usada como critério de desempate para determinar qual manter. Assim, se o dispositivo 1 tiver um cyclock chamado C0 e o dispositivo 2 também tiver um chamado C0, a versão de C0 editada mais recentemente substituirá a outra.';

  @override
  String get exportCyclockData => 'Exportar dados dos Cyclocks';

  @override
  String get exportCyclockDataDescription =>
      'Guarda todos os Cyclocks num ficheiro de cópia .cyclocks com data e hora.';

  @override
  String get importCyclockData => 'Importar dados dos Cyclocks';

  @override
  String get importCyclockDataDescription =>
      'Combina uma cópia .cyclocks com os dados deste dispositivo.';

  @override
  String get showCyclocksQrCode => 'Mostrar código QR dos Cyclocks';

  @override
  String get showCyclocksQrCodeDescription =>
      'Permite que um dispositivo Android ou iOS leia estes dados dos Cyclocks.';

  @override
  String get scanCyclocksQrCode => 'Ler código QR dos Cyclocks';

  @override
  String get scanCyclocksQrCodeDescription =>
      'Combina os dados dos Cyclocks apresentados num computador ou dispositivo web.';

  @override
  String exportedCyclocks(int count, String filename) {
    return 'Foram exportados $count Cyclocks para $filename.';
  }

  @override
  String couldNotExportCyclockData(Object error) {
    return 'Não foi possível exportar os dados dos Cyclocks: $error';
  }

  @override
  String couldNotImportCyclockData(Object error) {
    return 'Não foi possível importar os dados dos Cyclocks: $error';
  }

  @override
  String couldNotCreateQrData(Object error) {
    return 'Não foi possível criar os dados QR dos Cyclocks: $error';
  }

  @override
  String importComplete(int added, int replaced, int kept) {
    return 'Importação concluída: $added adicionados, $replaced substituídos e $kept mantidos.';
  }

  @override
  String get selectLanguage => 'Selecionar idioma';

  @override
  String get languageEnglish => 'Inglês';

  @override
  String get languageSpanish => 'Espanhol';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageFrench => 'Francês';

  @override
  String get languageGerman => 'Alemão';

  @override
  String get languageHungarian => 'Húngaro';

  @override
  String get languageChinese => 'Chinês mandarim';

  @override
  String get refreshPermissions => 'Atualizar permissões';

  @override
  String get androidPermissionsDescription =>
      'O Cyclocks verifica estas permissões do Android ao iniciar e sempre que este separador é aberto. O acesso a notificações e sobreposição pode ser concedido ou revogado nas ligações Gerir permissão.';

  @override
  String get notificationPermissionDescription =>
      'Necessário para mostrar o ícone de estado do Cyclock ativo, a contagem decrescente, os alertas de etapa e os controlos Pausar ou Retomar quando a aplicação não está em primeiro plano.';

  @override
  String get displayOverOtherApps => 'Mostrar sobre outras aplicações';

  @override
  String get overlayPermissionDescription =>
      'Necessário apenas para o controlo flutuante opcional do Cyclock que aparece sobre outras aplicações. Os controlos de notificação continuam disponíveis sem ele.';

  @override
  String get alarmsAndReminders => 'Alarmes e lembretes';

  @override
  String get alwaysAllowed => 'Sempre permitido';

  @override
  String get exactAlarmPermissionDescription =>
      'Sempre concedido no Android porque a temporização precisa das etapas é essencial para os Cyclocks. Este acesso não pode ser revogado.';

  @override
  String couldNotRefreshAndroidPermissions(Object error) {
    return 'Não foi possível atualizar as permissões do Android. Tente novamente.\n$error';
  }

  @override
  String couldNotOpenAndroidSettings(Object error) {
    return 'Não foi possível abrir as definições do Android: $error';
  }

  @override
  String get desktop => 'Computador';

  @override
  String desktopPermissionsDescription(String platform) {
    return 'O Cyclocks verifica a disponibilidade de notificações visuais em $platform ao iniciar e sempre que este separador é aberto.';
  }

  @override
  String get visualNotifications => 'Notificações visuais';

  @override
  String get available => 'Disponível';

  @override
  String get unavailable => 'Indisponível';

  @override
  String visualNotificationsDescription(String platformDetails) {
    return 'Mostra o nome do Cyclock, o nome da etapa atual e a posição (por exemplo, 1 de 6) quando cada etapa começa. $platformDetails';
  }

  @override
  String get requestPermission => 'Pedir permissão';

  @override
  String couldNotRefreshDesktopPermissions(String platform, Object error) {
    return 'Não foi possível atualizar o acesso às notificações de $platform. Tente novamente.\n$error';
  }

  @override
  String get macosNotificationExplanation =>
      'O macOS exige permissão para alertas de notificação; o Cyclocks só publica quando essa permissão está ativa.';

  @override
  String get linuxNotificationExplanation =>
      'O Linux não tem um pedido de permissão por aplicação, pelo que a disponibilidade depende do servidor de notificações do ambiente de trabalho e do suporte a texto.';

  @override
  String get windowsNotificationExplanation =>
      'O Windows não tem um pedido de permissão por aplicação; as definições de notificação e Concentração determinam se os avisos aparecem.';

  @override
  String get desktopNotificationExplanation =>
      'O seu ambiente de trabalho determina se as notificações aparecem.';

  @override
  String get desktopNotificationSettingsDescription =>
      'Escolha as notificações visuais de computador enviadas pelo Cyclocks. A entrega também depende do acesso apresentado no separador Permissões e das definições de notificação do sistema.';

  @override
  String get stepChanges => 'Mudanças de etapa';

  @override
  String get stepChangesDescription =>
      'Mostra o nome do Cyclock, a etapa atual e a posição sempre que uma nova etapa começa.';

  @override
  String couldNotSaveNotificationPreferences(Object error) {
    return 'Não foi possível guardar as preferências de notificação do computador. Tente novamente.\n$error';
  }

  @override
  String get managePermission => 'Gerir permissão';

  @override
  String get granted => 'Concedida';

  @override
  String get notGranted => 'Não concedida';

  @override
  String get checking => 'A verificar…';

  @override
  String get deleteCyclockQuestion => 'Eliminar Cyclock?';

  @override
  String deleteCyclockConfirmation(String name) {
    return 'Tem a certeza de que pretende eliminar “$name”?';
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
    return 'Ícone de $name';
  }

  @override
  String get options => 'Opções';

  @override
  String get edit => 'Editar';

  @override
  String get addCyclock => 'Adicionar Cyclock';

  @override
  String get createCyclock => 'Criar Cyclock';

  @override
  String get editCyclock => 'Editar Cyclock';

  @override
  String get save => 'Guardar';

  @override
  String get cyclockProperties => 'Propriedades do Cyclock';

  @override
  String get cyclesAndTimers => 'Ciclos e temporizadores';

  @override
  String get addCycle => 'Adicionar ciclo';

  @override
  String get addTimer => 'Adicionar temporizador';

  @override
  String get cyclockName => 'Nome do Cyclock';

  @override
  String get cyclockIcon => 'Ícone do Cyclock';

  @override
  String get completionCue => 'Sinal de conclusão *';

  @override
  String get completionCueHelp =>
      'Obrigatório; adiciona a etapa final Fim e toca uma vez quando essa etapa começa.';

  @override
  String get previewCompletionCue => 'Ouvir sinal de conclusão';

  @override
  String get startWithFuse => 'Começar com contagem inicial?';

  @override
  String secondsShort(int seconds) {
    return '$seconds s';
  }

  @override
  String get off => 'Desativado';

  @override
  String get fuseDuration => 'Duração da contagem inicial';

  @override
  String secondsUnit(int seconds) {
    return '$seconds s';
  }

  @override
  String get cycleName => 'Nome do ciclo';

  @override
  String get loops => 'Repetições';

  @override
  String get cycleColor => 'Cor do ciclo: ';

  @override
  String get interCycleFuse => 'Contagem entre ciclos';

  @override
  String get interCycleFuseHelp =>
      'Toca após cada repetição, exceto a última, por predefinição.';

  @override
  String get previewInterCycleFuse => 'Ouvir contagem entre ciclos';

  @override
  String get playFuseAfterFinalLoop => 'Tocar também após a última repetição';

  @override
  String get playFuseAfterFinalLoopHelp =>
      'No ciclo final, a etapa Fim segue esta contagem.';

  @override
  String get task => 'Tarefa';

  @override
  String get minutesShort => 'Min';

  @override
  String get secondsFieldShort => 'Seg';

  @override
  String get timerColor => 'Cor do temporizador: ';

  @override
  String get previewSound => 'Ouvir som';

  @override
  String get timerCue => 'Sinal do temporizador';

  @override
  String defaultCycleName(int number) {
    return 'Ciclo $number';
  }

  @override
  String get defaultWorkName => 'Trabalho';

  @override
  String get defaultTimerName => 'Temporizador';

  @override
  String get enterName => 'Introduza um nome';

  @override
  String get addAtLeastOneCycle => 'Adicione pelo menos um ciclo.';

  @override
  String get selectCompletionCue => 'Selecione um sinal de conclusão.';

  @override
  String get allCyclesNeedTimers =>
      'Todos os ciclos precisam de temporizadores';

  @override
  String timerCannotBeZero(String name, int cycle) {
    return 'O temporizador “$name” no ciclo $cycle não pode ser 0:00.';
  }

  @override
  String timerTooLong(String name, int cycle) {
    return 'O temporizador “$name” no ciclo $cycle é demasiado longo (máx. 90:59).';
  }

  @override
  String get workoutComplete => 'Treino concluído!';

  @override
  String get enableFloatingControl => 'Ativar o controlo flutuante do Cyclock?';

  @override
  String get floatingControlExplanation =>
      'O Android exige acesso a “Mostrar sobre outras aplicações” para apresentar o controlo flutuante enquanto o Cyclocks está em segundo plano. Pode continuar sem ele e usar os controlos de notificação.';

  @override
  String get notNow => 'Agora não';

  @override
  String get openSettings => 'Abrir definições';

  @override
  String couldNotSavePermissionChoice(Object error) {
    return 'Não foi possível guardar a escolha de permissão: $error';
  }

  @override
  String get jumpToStepQuestion => 'Saltar para a etapa?';

  @override
  String jumpToStepConfirmation(String name) {
    return 'Pretende saltar para “$name”?';
  }

  @override
  String get jump => 'Saltar';

  @override
  String stepOf(int current, int total) {
    return 'Etapa $current de $total';
  }

  @override
  String get stop => 'Parar';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Retomar';

  @override
  String get starting => 'A iniciar…';

  @override
  String get start => 'Iniciar';

  @override
  String get previousCyclockStep => 'Etapa anterior do Cyclock';

  @override
  String get pauseCyclock => 'Pausar Cyclock';

  @override
  String get resumeCyclock => 'Retomar Cyclock';

  @override
  String get nextCyclockStep => 'Etapa seguinte do Cyclock';

  @override
  String get qrSyncTitle => 'Sincronização QR dos Cyclocks';

  @override
  String get scanQrTitle => 'Ler QR dos Cyclocks';

  @override
  String get scanFromMobile => 'Leia a partir do Cyclocks no Android ou iOS';

  @override
  String get singleQrHelp =>
      'Mantenha o código QR visível até o telemóvel confirmar a importação.';

  @override
  String get multipleQrHelp =>
      'Mantenha o telemóvel apontado para o ecrã enquanto os quadros QR avançam automaticamente.';

  @override
  String qrFrameSemantics(int current, int total) {
    return 'Quadro QR dos Cyclocks $current de $total';
  }

  @override
  String cyclocksInOneQr(int count) {
    return '$count Cyclocks num código QR';
  }

  @override
  String frameOf(int current, int total) {
    return 'Quadro $current de $total';
  }

  @override
  String get previousFrame => 'Quadro anterior';

  @override
  String get play => 'Reproduzir';

  @override
  String get nextFrame => 'Quadro seguinte';

  @override
  String get toggleFlashlight => 'Alternar lanterna';

  @override
  String get switchCamera => 'Mudar câmara';

  @override
  String cameraError(Object errorCode) {
    return 'O Cyclocks não conseguiu abrir a câmara. Permita o acesso à câmara nas definições do sistema e tente novamente.\n\n$errorCode';
  }

  @override
  String get importingCyclocks => 'A importar Cyclocks…';

  @override
  String get pointCameraAtQr =>
      'Aponte a câmara para um código QR dos Cyclocks.';

  @override
  String scannedQrFrames(int received, int total) {
    return 'Lidos $received de $total quadros QR. Mantenha a câmara apontada para o ecrã.';
  }

  @override
  String get howToUseCyclock => 'Como usar o Cyclock';

  @override
  String get whatAreCyclocks => 'O que são Cyclocks?';

  @override
  String get whatAreCyclocksDescription =>
      'Um cyclock é um conjunto de ciclos, e um ciclo é um conjunto de temporizadores. Por exemplo, a técnica Pomodoro pode ser representada pela repetição de ciclos de trabalho e descanso.';

  @override
  String get browseCyclocks => 'Explorar Cyclocks';

  @override
  String get browseCyclocksDescription =>
      'No ecrã principal pode ver todos os cyclocks disponíveis. Toque num para o iniciar.';

  @override
  String get createCustomCyclocks => 'Criar Cyclocks personalizados';

  @override
  String get createCustomCyclocksDescription =>
      'Toque no botão + para criar o seu cyclock com ciclos e temporizadores personalizados.';

  @override
  String get cyclockStructure => 'Estrutura do Cyclock';

  @override
  String get cyclockStructureDescription =>
      'Cada cyclock tem uma etapa final Fim obrigatória, uma contagem inicial opcional e um ou mais ciclos com temporizadores. Cada temporizador pode usar o seu próprio sinal inicial.';

  @override
  String get fuseTimer => 'Temporizador de contagem inicial';

  @override
  String get fuseTimerDescription =>
      'A contagem inicial é uma contagem decrescente com som repetido. Um ciclo com duas ou mais repetições também pode usar uma contagem entre ciclos após cada repetição. Por predefinição, ignora a última, com uma opção por ciclo para a reproduzir também.';

  @override
  String get timerStages => 'Etapas do temporizador';

  @override
  String get timerStagesDescription =>
      'Cada etapa pode ter a sua própria duração, cor e som de ativação.';

  @override
  String get cycles => 'Ciclos';

  @override
  String get cyclesDescription =>
      'Defina cada sequência para repetir entre uma e dez vezes. A etapa Fim obrigatória segue o ciclo final e toca o seu sinal uma vez.';

  @override
  String get runningCyclocks => 'Cyclocks em execução';

  @override
  String get runningCyclocksDescription =>
      'Durante a execução, pode ver representações visuais do tempo restante de cada temporizador. Também pode definir propriedades individuais para cada cyclock.';

  @override
  String get settingsDescription =>
      'Aceda às definições para alternar o modo escuro, mudar o idioma, exportar ou importar dados e ler as instruções.';

  @override
  String get defaultCyclocks => 'Cyclocks predefinidos:';

  @override
  String get pomodoro => 'Pomodoro';

  @override
  String get pomodoroDescription =>
      'Contagem inicial de 60 s, 3 ciclos de 25 min de trabalho + 5 min de pausa e ciclo final de 25 min de trabalho + 30 min de pausa';

  @override
  String get squats => 'Agachamentos';

  @override
  String get squatsDescription =>
      'Contagem inicial de 10 s, 2 ciclos de 2 min de exercício + 30 s de descanso e 2 min finais de exercício';

  @override
  String get stretching => 'Alongamentos';

  @override
  String get stretchingDescription =>
      'Contagem inicial de 10 s, 5 ciclos de 45 s de alongamento + 15 s de pausa e 45 s finais de alongamento';

  @override
  String get defaultCoreIntervals => 'Intervalos principais';

  @override
  String get defaultShortBreak => 'Pausa curta';

  @override
  String get defaultFinalSet => 'Série final';

  @override
  String get defaultLongBreak => 'Pausa longa';

  @override
  String get defaultSets => 'Séries';

  @override
  String get defaultExercise => 'Exercício';

  @override
  String get defaultRest => 'Descanso';

  @override
  String get defaultFinalBurn => 'Esforço final';

  @override
  String get fuse => 'Contagem inicial';

  @override
  String get interCycleFuseStage => 'Contagem entre ciclos';

  @override
  String get end => 'Fim';

  @override
  String get nextStageStarting => 'A próxima etapa vai começar';

  @override
  String upNext(String name) {
    return 'A seguir: $name';
  }

  @override
  String get cyclockComplete => 'Cyclock concluído!';

  @override
  String outOf(int current, int total) {
    return '$current de $total';
  }

  @override
  String get activeCyclock => 'Cyclock ativo';

  @override
  String get activeCyclockChannelDescription =>
      'Controlos do Cyclock atualmente ativo';

  @override
  String get paused => 'Em pausa';

  @override
  String get running => 'Em execução';

  @override
  String timeRemaining(String time) {
    return '$time restantes';
  }

  @override
  String get openNotification => 'Abrir notificação';

  @override
  String get timerFinished => 'Temporizador terminado';

  @override
  String get timerAlerts => 'Alertas do temporizador';

  @override
  String get timerAlertsDescription => 'Alertas quando um temporizador termina';

  @override
  String get iconTimer => 'Temporizador';

  @override
  String get iconTomato => 'Tomate';

  @override
  String get iconClock => 'Relógio';

  @override
  String get iconHourglass => 'Ampulheta';

  @override
  String get iconStretching => 'Alongamentos';

  @override
  String get iconCardio => 'Cardio';

  @override
  String get iconStrength => 'Força';

  @override
  String get iconFocus => 'Concentração';

  @override
  String get iconStudy => 'Estudo';

  @override
  String get iconMeditation => 'Meditação';

  @override
  String get iconBreak => 'Pausa';

  @override
  String get iconMusic => 'Música';

  @override
  String get iconChores => 'Tarefas domésticas';

  @override
  String get soundAlert => 'Alerta';

  @override
  String get soundFuseBurn => 'Pavio aceso';

  @override
  String get soundStaticTv => 'Estática de TV';

  @override
  String get soundTarzan => 'Tarzan';

  @override
  String get soundCashRegister => 'Caixa registadora';

  @override
  String get soundDing => 'Campainha';

  @override
  String get soundDoubleDing => 'Campainha dupla';

  @override
  String get soundXylophone => 'Xilofone';

  @override
  String get soundPowerup => 'Energia';

  @override
  String get soundRooster => 'Galo';

  @override
  String get soundScroll => 'Pergaminho';

  @override
  String get soundUnfolding => 'Desdobrar';

  @override
  String get soundBeepThree => '3 bipes';

  @override
  String get soundGameOn => 'Vamos jogar!';

  @override
  String get soundHitCrowdCheers => 'Impacto e aplausos';

  @override
  String get soundLongBell => 'Sino longo';

  @override
  String get soundVictoryFanfare => 'Fanfarra da vitória';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');
}
