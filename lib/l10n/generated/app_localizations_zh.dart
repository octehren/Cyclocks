// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Cyclocks';

  @override
  String get settings => '设置';

  @override
  String get general => '常规';

  @override
  String get permissions => '权限';

  @override
  String get notifications => '通知';

  @override
  String get instructions => '使用说明';

  @override
  String get createNewCyclock => '新建 Cyclock';

  @override
  String get appSettings => '应用设置';

  @override
  String get darkMode => '深色模式';

  @override
  String get language => '语言';

  @override
  String get dataManagement => '数据管理';

  @override
  String get backupDisclaimer =>
      '系统将使用 Cyclock 名称来识别每个 cyclock，并以时间作为冲突时的取舍标准。因此，如果设备 1 和设备 2 都有一个名为 C0 的 cyclock，则最后编辑的 C0 版本将覆盖另一个版本。';

  @override
  String get exportCyclockData => '导出 Cyclock 数据';

  @override
  String get exportCyclockDataDescription =>
      '将所有 Cyclock 保存到带时间戳的 .cyclocks 备份文件。';

  @override
  String get importCyclockData => '导入 Cyclock 数据';

  @override
  String get importCyclockDataDescription => '将 .cyclocks 备份与此设备上的数据合并。';

  @override
  String get showCyclocksQrCode => '显示 Cyclocks 二维码';

  @override
  String get showCyclocksQrCodeDescription =>
      '让 Android 或 iOS 设备扫描这些 Cyclock 数据。';

  @override
  String get scanCyclocksQrCode => '扫描 Cyclocks 二维码';

  @override
  String get scanCyclocksQrCodeDescription => '合并桌面端或网页端设备显示的 Cyclock 数据。';

  @override
  String exportedCyclocks(int count, String filename) {
    return '已将 $count 个 Cyclock 导出到 $filename。';
  }

  @override
  String couldNotExportCyclockData(Object error) {
    return '无法导出 Cyclock 数据：$error';
  }

  @override
  String couldNotImportCyclockData(Object error) {
    return '无法导入 Cyclock 数据：$error';
  }

  @override
  String couldNotCreateQrData(Object error) {
    return '无法创建 Cyclocks 二维码数据：$error';
  }

  @override
  String importComplete(int added, int replaced, int kept) {
    return '导入完成：新增 $added 个，替换 $replaced 个，保留 $kept 个。';
  }

  @override
  String get selectLanguage => '选择语言';

  @override
  String get languageEnglish => '英语';

  @override
  String get languageSpanish => '西班牙语';

  @override
  String get languagePortuguese => '葡萄牙语';

  @override
  String get languageFrench => '法语';

  @override
  String get languageGerman => '德语';

  @override
  String get languageHungarian => '匈牙利语';

  @override
  String get languageChinese => '中文（普通话）';

  @override
  String get refreshPermissions => '刷新权限';

  @override
  String get androidPermissionsDescription =>
      'Cyclocks 会在应用启动以及每次打开此标签页时检查这些 Android 权限。通知和悬浮显示权限可通过“管理权限”链接授予或撤销。';

  @override
  String get notificationPermissionDescription =>
      '用于在应用不处于前台时显示活动 Cyclock 的状态栏图标、倒计时、阶段提醒以及暂停或继续控制。';

  @override
  String get displayOverOtherApps => '显示在其他应用上层';

  @override
  String get overlayPermissionDescription =>
      '仅用于可选的 Cyclock 悬浮控件。没有此权限时仍可使用通知控制。';

  @override
  String get alarmsAndReminders => '闹钟和提醒';

  @override
  String get alwaysAllowed => '始终允许';

  @override
  String get exactAlarmPermissionDescription =>
      'Android 始终授予此权限，因为精确的阶段计时是 Cyclocks 的核心功能。此权限无法撤销。';

  @override
  String couldNotRefreshAndroidPermissions(Object error) {
    return '无法刷新 Android 权限，请重试。\n$error';
  }

  @override
  String couldNotOpenAndroidSettings(Object error) {
    return '无法打开 Android 设置：$error';
  }

  @override
  String get desktop => '桌面端';

  @override
  String desktopPermissionsDescription(String platform) {
    return 'Cyclocks 会在应用启动以及每次打开此标签页时检查 $platform 的可视通知是否可用。';
  }

  @override
  String get visualNotifications => '可视通知';

  @override
  String get available => '可用';

  @override
  String get unavailable => '不可用';

  @override
  String visualNotificationsDescription(String platformDetails) {
    return '每个阶段开始时显示 Cyclock 名称、当前阶段名称和阶段位置（例如第 1 个，共 6 个）。$platformDetails';
  }

  @override
  String get requestPermission => '请求权限';

  @override
  String couldNotRefreshDesktopPermissions(String platform, Object error) {
    return '无法刷新 $platform 的通知权限，请重试。\n$error';
  }

  @override
  String get macosNotificationExplanation =>
      'macOS 需要通知提醒权限；Cyclocks 只会在该权限启用时发送通知。';

  @override
  String get linuxNotificationExplanation =>
      'Linux 没有应用级通知权限提示，因此可用性取决于桌面通知服务及其正文支持。';

  @override
  String get windowsNotificationExplanation =>
      'Windows 没有应用级通知权限提示；系统通知和专注设置决定是否显示已发送的通知。';

  @override
  String get desktopNotificationExplanation => '是否显示通知由桌面环境决定。';

  @override
  String get desktopNotificationSettingsDescription =>
      '选择 Cyclocks 要发送的桌面可视通知。通知能否送达仍取决于“权限”标签页中的状态和系统通知设置。';

  @override
  String get stepChanges => '阶段变化';

  @override
  String get stepChangesDescription => '每当新阶段开始时显示 Cyclock 名称、当前阶段和位置。';

  @override
  String couldNotSaveNotificationPreferences(Object error) {
    return '无法保存桌面通知偏好，请重试。\n$error';
  }

  @override
  String get managePermission => '管理权限';

  @override
  String get granted => '已授予';

  @override
  String get notGranted => '未授予';

  @override
  String get checking => '正在检查…';

  @override
  String get deleteCyclockQuestion => '删除 Cyclock？';

  @override
  String deleteCyclockConfirmation(String name) {
    return '确定要删除“$name”吗？';
  }

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String cyclockDeleted(String name) {
    return '已删除 $name';
  }

  @override
  String cyclockIconSemantics(String name) {
    return '$name 图标';
  }

  @override
  String get options => '选项';

  @override
  String get edit => '编辑';

  @override
  String get addCyclock => '添加 Cyclock';

  @override
  String get createCyclock => '创建 Cyclock';

  @override
  String get editCyclock => '编辑 Cyclock';

  @override
  String get save => '保存';

  @override
  String get cyclockProperties => 'Cyclock 属性';

  @override
  String get cyclesAndTimers => '循环和计时器';

  @override
  String get addCycle => '添加循环';

  @override
  String get addTimer => '添加计时器';

  @override
  String get cyclockName => 'Cyclock 名称';

  @override
  String get cyclockIcon => 'Cyclock 图标';

  @override
  String get completionCue => '完成提示音 *';

  @override
  String get completionCueHelp => '必选；添加最终的“结束”阶段，并在该阶段开始时播放一次。';

  @override
  String get previewCompletionCue => '试听完成提示音';

  @override
  String get startWithFuse => '以预备倒计时开始？';

  @override
  String secondsShort(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get off => '关闭';

  @override
  String get fuseDuration => '预备倒计时长度';

  @override
  String secondsUnit(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get cycleName => '循环名称';

  @override
  String get loops => '重复次数';

  @override
  String get cycleColor => '循环颜色：';

  @override
  String get interCycleFuse => '循环间预备倒计时';

  @override
  String get interCycleFuseHelp => '默认在每次重复后播放，但最后一次除外。';

  @override
  String get previewInterCycleFuse => '试听循环间预备音';

  @override
  String get playFuseAfterFinalLoop => '最后一次重复后也播放';

  @override
  String get playFuseAfterFinalLoopHelp => '在最终循环中，“结束”阶段会紧随此预备音。';

  @override
  String get task => '任务';

  @override
  String get minutesShort => '分';

  @override
  String get secondsFieldShort => '秒';

  @override
  String get timerColor => '计时器颜色：';

  @override
  String get previewSound => '试听声音';

  @override
  String get timerCue => '计时器提示音';

  @override
  String defaultCycleName(int number) {
    return '循环 $number';
  }

  @override
  String get defaultWorkName => '工作';

  @override
  String get defaultTimerName => '计时器';

  @override
  String get enterName => '请输入名称';

  @override
  String get addAtLeastOneCycle => '请至少添加一个循环。';

  @override
  String get selectCompletionCue => '请选择完成提示音。';

  @override
  String get allCyclesNeedTimers => '所有循环都必须包含计时器';

  @override
  String timerCannotBeZero(String name, int cycle) {
    return '循环 $cycle 中的计时器“$name”不能为 0:00。';
  }

  @override
  String timerTooLong(String name, int cycle) {
    return '循环 $cycle 中的计时器“$name”过长（最长 90:59）。';
  }

  @override
  String get workoutComplete => '训练完成！';

  @override
  String get enableFloatingControl => '启用 Cyclock 悬浮控件？';

  @override
  String get floatingControlExplanation =>
      'Android 需要“显示在其他应用上层”权限，才能在 Cyclocks 位于后台时显示悬浮控件。你也可以不授予此权限，改用通知控制。';

  @override
  String get notNow => '暂不';

  @override
  String get openSettings => '打开设置';

  @override
  String couldNotSavePermissionChoice(Object error) {
    return '无法保存权限选择：$error';
  }

  @override
  String get jumpToStepQuestion => '跳转到此阶段？';

  @override
  String jumpToStepConfirmation(String name) {
    return '要跳到“$name”吗？';
  }

  @override
  String get jump => '跳转';

  @override
  String stepOf(int current, int total) {
    return '第 $current 阶段，共 $total 阶段';
  }

  @override
  String get stop => '停止';

  @override
  String get pause => '暂停';

  @override
  String get resume => '继续';

  @override
  String get starting => '正在启动…';

  @override
  String get start => '开始';

  @override
  String get previousCyclockStep => '上一个 Cyclock 阶段';

  @override
  String get pauseCyclock => '暂停 Cyclock';

  @override
  String get resumeCyclock => '继续 Cyclock';

  @override
  String get nextCyclockStep => '下一个 Cyclock 阶段';

  @override
  String get qrSyncTitle => 'Cyclocks 二维码同步';

  @override
  String get scanQrTitle => '扫描 Cyclocks 二维码';

  @override
  String get scanFromMobile => '请用 Android 或 iOS 上的 Cyclocks 扫描';

  @override
  String get singleQrHelp => '保持二维码可见，直到手机确认导入。';

  @override
  String get multipleQrHelp => '二维码画面自动切换时，请保持手机摄像头对准屏幕。';

  @override
  String qrFrameSemantics(int current, int total) {
    return 'Cyclocks 二维码画面 $current/$total';
  }

  @override
  String cyclocksInOneQr(int count) {
    return '一个二维码中包含 $count 个 Cyclock';
  }

  @override
  String frameOf(int current, int total) {
    return '画面 $current/$total';
  }

  @override
  String get previousFrame => '上一画面';

  @override
  String get play => '播放';

  @override
  String get nextFrame => '下一画面';

  @override
  String get toggleFlashlight => '开关闪光灯';

  @override
  String get switchCamera => '切换摄像头';

  @override
  String cameraError(Object errorCode) {
    return 'Cyclocks 无法打开摄像头。请在系统设置中允许摄像头访问，然后重试。\n\n$errorCode';
  }

  @override
  String get importingCyclocks => '正在导入 Cyclock…';

  @override
  String get pointCameraAtQr => '请将摄像头对准 Cyclocks 二维码。';

  @override
  String scannedQrFrames(int received, int total) {
    return '已扫描 $received/$total 个二维码画面。请保持摄像头对准屏幕。';
  }

  @override
  String get howToUseCyclock => '如何使用 Cyclock';

  @override
  String get whatAreCyclocks => '什么是 Cyclock？';

  @override
  String get whatAreCyclocksDescription =>
      'cyclock 由多个循环组成，每个循环又由多个计时器组成。例如，番茄工作法可以表示为重复的工作与休息计时循环。';

  @override
  String get browseCyclocks => '浏览 Cyclock';

  @override
  String get browseCyclocksDescription => '主屏幕会显示所有可用的 cyclock。点按任意一个即可开始。';

  @override
  String get createCustomCyclocks => '创建自定义 Cyclock';

  @override
  String get createCustomCyclocksDescription =>
      '点按 + 按钮，用自定义循环和计时器创建自己的 cyclock。';

  @override
  String get cyclockStructure => 'Cyclock 结构';

  @override
  String get cyclockStructureDescription =>
      '每个 cyclock 都有必选的最终“结束”阶段、可选的起始预备倒计时，以及一个或多个包含计时器的循环。每个计时器都可使用自己的开始提示音。';

  @override
  String get fuseTimer => '预备倒计时';

  @override
  String get fuseTimerDescription =>
      '起始预备倒计时会循环播放声音。重复至少两次的循环还可以在每次重复后使用循环间预备倒计时；默认跳过最后一次，也可单独设置为播放。';

  @override
  String get timerStages => '计时器阶段';

  @override
  String get timerStagesDescription => '每个计时器阶段都可设置自己的时长、颜色和触发声音。';

  @override
  String get cycles => '循环';

  @override
  String get cyclesDescription => '每个计时器序列可重复一到十次。必选的“结束”阶段紧随最终循环，并播放一次提示音。';

  @override
  String get runningCyclocks => '运行中的 Cyclock';

  @override
  String get runningCyclocksDescription =>
      '运行期间，你可以看到每个计时器剩余时间的可视化显示，也可以为每个 cyclock 设置不同属性。';

  @override
  String get settingsDescription => '在设置中可切换深色模式、更改语言、导入或导出数据并阅读说明。';

  @override
  String get defaultCyclocks => '默认 Cyclock：';

  @override
  String get pomodoro => '番茄钟';

  @override
  String get pomodoroDescription =>
      '60 秒预备倒计时，3 个“工作 25 分钟 + 休息 5 分钟”循环，最后是“工作 25 分钟 + 休息 30 分钟”';

  @override
  String get squats => '深蹲';

  @override
  String get squatsDescription =>
      '10 秒预备倒计时，2 个“锻炼 2 分钟 + 休息 30 秒”循环，最后锻炼 2 分钟';

  @override
  String get stretching => '拉伸';

  @override
  String get stretchingDescription =>
      '10 秒预备倒计时，5 个“拉伸 45 秒 + 暂停 15 秒”循环，最后拉伸 45 秒';

  @override
  String get defaultCoreIntervals => '核心间歇';

  @override
  String get defaultShortBreak => '短休息';

  @override
  String get defaultFinalSet => '最后一组';

  @override
  String get defaultLongBreak => '长休息';

  @override
  String get defaultSets => '组';

  @override
  String get defaultExercise => '锻炼';

  @override
  String get defaultRest => '休息';

  @override
  String get defaultFinalBurn => '最终冲刺';

  @override
  String get fuse => '预备倒计时';

  @override
  String get interCycleFuseStage => '循环间预备倒计时';

  @override
  String get end => '结束';

  @override
  String get nextStageStarting => '下一阶段即将开始';

  @override
  String upNext(String name) {
    return '接下来：$name';
  }

  @override
  String get cyclockComplete => 'Cyclock 已完成！';

  @override
  String outOf(int current, int total) {
    return '第 $current 个，共 $total 个';
  }

  @override
  String get activeCyclock => '活动 Cyclock';

  @override
  String get activeCyclockChannelDescription => '当前活动 Cyclock 的控制';

  @override
  String get paused => '已暂停';

  @override
  String get running => '运行中';

  @override
  String timeRemaining(String time) {
    return '剩余 $time';
  }

  @override
  String get openNotification => '打开通知';

  @override
  String get timerFinished => '计时结束';

  @override
  String get timerAlerts => '计时提醒';

  @override
  String get timerAlertsDescription => '计时器结束时提醒';

  @override
  String get iconTimer => '计时器';

  @override
  String get iconTomato => '番茄';

  @override
  String get iconClock => '时钟';

  @override
  String get iconHourglass => '沙漏';

  @override
  String get iconStretching => '拉伸';

  @override
  String get iconCardio => '有氧运动';

  @override
  String get iconStrength => '力量训练';

  @override
  String get iconFocus => '专注';

  @override
  String get iconStudy => '学习';

  @override
  String get iconMeditation => '冥想';

  @override
  String get iconBreak => '休息';

  @override
  String get iconMusic => '音乐';

  @override
  String get iconChores => '家务';

  @override
  String get soundAlert => '提醒';

  @override
  String get soundFuseBurn => '引线燃烧';

  @override
  String get soundStaticTv => '电视杂音';

  @override
  String get soundTarzan => '泰山';

  @override
  String get soundCashRegister => '收银机';

  @override
  String get soundDing => '叮声';

  @override
  String get soundDoubleDing => '双叮声';

  @override
  String get soundXylophone => '木琴';

  @override
  String get soundPowerup => '能量提升';

  @override
  String get soundRooster => '公鸡';

  @override
  String get soundScroll => '卷轴';

  @override
  String get soundUnfolding => '展开';

  @override
  String get soundBeepThree => '三声蜂鸣';

  @override
  String get soundGameOn => '游戏开始！';

  @override
  String get soundHitCrowdCheers => '击中与欢呼';

  @override
  String get soundLongBell => '长铃声';

  @override
  String get soundVictoryFanfare => '胜利号角';
}
