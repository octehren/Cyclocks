import 'dart:async';

import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/cyclocks_backup_file_gateway.dart';
import 'package:cyclocks/helpers/cyclocks_backup_service.dart';
import 'package:cyclocks/helpers/cyclocks_qr_platform.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:cyclocks/presentation/screens/cyclock_edit_screen.dart';
import 'package:cyclocks/presentation/screens/cyclocks_qr_display_screen.dart';
import 'package:cyclocks/presentation/screens/cyclocks_qr_scanner_screen.dart';
import 'package:cyclocks/presentation/screens/instructions_screen.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_settings_controller.dart';
import 'package:cyclocks/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.database,
    this.backupFileGateway,
    this.qrRole,
  });

  final AppDatabase database;
  final CyclocksBackupFileGateway? backupFileGateway;
  final CyclocksQrRole? qrRole;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final androidPermissions = context.read<AndroidPermissionController>();
    final desktopPermissions = context
        .read<DesktopNotificationPermissionController>();

    if (!androidPermissions.isSupported && !desktopPermissions.isSupported) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.settings)),
        body: _GeneralSettings(
          database: database,
          settings: settings,
          backupFileGateway: backupFileGateway,
          qrRole: qrRole,
        ),
      );
    }

    return DefaultTabController(
      length: desktopPermissions.isSupported ? 3 : 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.settings),
          bottom: TabBar(
            onTap: (index) {
              if (index != 1) return;
              if (androidPermissions.isSupported) {
                unawaited(androidPermissions.refresh());
              } else {
                unawaited(desktopPermissions.refresh());
              }
            },
            tabs: [
              Tab(text: context.l10n.general),
              Tab(text: context.l10n.permissions),
              if (desktopPermissions.isSupported)
                Tab(text: context.l10n.notifications),
            ],
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _GeneralSettings(
              database: database,
              settings: settings,
              backupFileGateway: backupFileGateway,
              qrRole: qrRole,
            ),
            if (androidPermissions.isSupported)
              const _AndroidPermissionsTab()
            else
              const _DesktopPermissionsTab(),
            if (desktopPermissions.isSupported)
              const _DesktopNotificationsTab(),
          ],
        ),
      ),
    );
  }
}

class _GeneralSettings extends StatefulWidget {
  const _GeneralSettings({
    required this.database,
    required this.settings,
    required this.backupFileGateway,
    required this.qrRole,
  });

  final AppDatabase database;
  final SettingsProvider settings;
  final CyclocksBackupFileGateway? backupFileGateway;
  final CyclocksQrRole? qrRole;

  @override
  State<_GeneralSettings> createState() => _GeneralSettingsState();
}

class _GeneralSettingsState extends State<_GeneralSettings> {
  late final CyclocksBackupService _backupService;
  late final CyclocksBackupFileGateway _backupFiles;
  bool _isManagingData = false;

  @override
  void initState() {
    super.initState();
    _backupService = CyclocksBackupService(widget.database);
    _backupFiles =
        widget.backupFileGateway ?? FilePickerCyclocksBackupFileGateway();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final qrRole = widget.qrRole ?? cyclocksQrRoleFor();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.help_outline),
            title: Text(l10n.instructions),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const InstructionsScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: Text(l10n.createNewCyclock),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CyclockEditScreen(database: database),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.appSettings,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          child: SwitchListTile(
            title: Text(l10n.darkMode),
            value: Theme.of(context).brightness == Brightness.dark,
            onChanged: (value) =>
                unawaited(widget.settings.toggleDarkMode(value)),
            secondary: const Icon(Icons.dark_mode),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.language),
            subtitle: Text(_languageName(l10n, widget.settings.language)),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showLanguageDialog(context),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.dataManagement,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(l10n.backupDisclaimer, key: const Key('cyclocksBackupDisclaimer')),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              ListTile(
                key: const Key('exportCyclocksData'),
                leading: const Icon(Icons.file_upload_outlined),
                title: Text(l10n.exportCyclockData),
                subtitle: Text(l10n.exportCyclockDataDescription),
                trailing: _isManagingData
                    ? null
                    : const Icon(Icons.arrow_forward_ios),
                onTap: _isManagingData
                    ? null
                    : () => unawaited(_exportCyclocks()),
              ),
              const Divider(height: 1),
              ListTile(
                key: const Key('importCyclocksData'),
                leading: const Icon(Icons.file_download_outlined),
                title: Text(l10n.importCyclockData),
                subtitle: Text(l10n.importCyclockDataDescription),
                trailing: _isManagingData
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.arrow_forward_ios),
                onTap: _isManagingData
                    ? null
                    : () => unawaited(_importCyclocks()),
              ),
              if (qrRole != CyclocksQrRole.unavailable) ...[
                const Divider(height: 1),
                ListTile(
                  key: Key(
                    qrRole == CyclocksQrRole.display
                        ? 'showCyclocksQr'
                        : 'scanCyclocksQr',
                  ),
                  leading: Icon(
                    qrRole == CyclocksQrRole.display
                        ? Icons.qr_code_2
                        : Icons.qr_code_scanner,
                  ),
                  title: Text(
                    qrRole == CyclocksQrRole.display
                        ? l10n.showCyclocksQrCode
                        : l10n.scanCyclocksQrCode,
                  ),
                  subtitle: Text(
                    qrRole == CyclocksQrRole.display
                        ? l10n.showCyclocksQrCodeDescription
                        : l10n.scanCyclocksQrCodeDescription,
                  ),
                  trailing: _isManagingData
                      ? null
                      : const Icon(Icons.arrow_forward_ios),
                  onTap: _isManagingData
                      ? null
                      : () => unawaited(_openQrTransfer(qrRole)),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  AppDatabase get database => widget.database;

  Future<void> _exportCyclocks() async {
    final dialogTitle = context.l10n.exportCyclockData;
    setState(() => _isManagingData = true);
    try {
      final backup = await _backupService.createBackup();
      final saved = await _backupFiles.saveBackup(
        filename: backup.filename,
        bytes: backup.bytes,
        dialogTitle: dialogTitle,
      );
      if (!mounted || !saved) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.l10n.exportedCyclocks(backup.cyclockCount, backup.filename),
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotExportCyclockData(error))),
      );
    } finally {
      if (mounted) setState(() => _isManagingData = false);
    }
  }

  Future<void> _importCyclocks() async {
    setState(() => _isManagingData = true);
    try {
      final bytes = await _backupFiles.pickBackup(
        dialogTitle: context.l10n.importCyclockData,
      );
      if (bytes == null) return;
      final result = await _backupService.importBackup(bytes);
      if (!mounted) return;
      _showImportResult(result);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotImportCyclockData(error))),
      );
    } finally {
      if (mounted) setState(() => _isManagingData = false);
    }
  }

  Future<void> _openQrTransfer(CyclocksQrRole role) async {
    if (role == CyclocksQrRole.display) {
      setState(() => _isManagingData = true);
      try {
        final backup = await _backupService.createBackup();
        if (!mounted) return;
        await Navigator.push<void>(
          context,
          MaterialPageRoute(
            builder: (context) => CyclocksQrDisplayScreen(backup: backup),
          ),
        );
      } catch (error) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.couldNotCreateQrData(error))),
        );
      } finally {
        if (mounted) setState(() => _isManagingData = false);
      }
      return;
    }

    if (role == CyclocksQrRole.scan) {
      final result = await Navigator.push<CyclocksImportResult>(
        context,
        MaterialPageRoute(
          builder: (context) => CyclocksQrScannerScreen(database: database),
        ),
      );
      if (!mounted || result == null) return;
      _showImportResult(result);
    }
  }

  void _showImportResult(CyclocksImportResult result) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.l10n.importComplete(
            result.added,
            result.replaced,
            result.kept,
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final l10n = context.l10n;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.selectLanguage),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: SettingsProvider.supportedLanguageCodes
                .map(
                  (code) => ListTile(
                    title: Text(_languageName(l10n, code)),
                    leading: Icon(
                      code == widget.settings.language
                          ? Icons.check
                          : Icons.language,
                    ),
                    onTap: () {
                      unawaited(widget.settings.setLanguage(code));
                      Navigator.pop(context);
                    },
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  String _languageName(AppLocalizations l10n, String code) => switch (code) {
    'es' => l10n.languageSpanish,
    'pt' => l10n.languagePortuguese,
    'fr' => l10n.languageFrench,
    'de' => l10n.languageGerman,
    'hu' => l10n.languageHungarian,
    'zh' => l10n.languageChinese,
    _ => l10n.languageEnglish,
  };
}

class _AndroidPermissionsTab extends StatelessWidget {
  const _AndroidPermissionsTab();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Consumer<AndroidPermissionController>(
      builder: (context, permissions, _) => ListView(
        key: const Key('androidPermissionsTab'),
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.androidPermissionsDescription,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              IconButton(
                key: const Key('refreshAndroidPermissions'),
                tooltip: l10n.refreshPermissions,
                onPressed: permissions.isRefreshing
                    ? null
                    : () => unawaited(permissions.refresh()),
                icon: permissions.isRefreshing
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _PermissionCard(
            statusKey: const Key('notificationPermissionStatus'),
            manageKey: const Key('manageNotificationPermission'),
            icon: Icons.notifications_active_outlined,
            title: l10n.notifications,
            granted: permissions.notificationsGranted,
            explanation: l10n.notificationPermissionDescription,
            onManage: () => unawaited(
              _openPermissionSettings(
                context,
                permissions.openNotificationPermissionSettings,
              ),
            ),
          ),
          _PermissionCard(
            statusKey: const Key('overlayPermissionStatus'),
            manageKey: const Key('manageOverlayPermission'),
            icon: Icons.picture_in_picture_alt_outlined,
            title: l10n.displayOverOtherApps,
            granted: permissions.overlayGranted,
            explanation: l10n.overlayPermissionDescription,
            onManage: () => unawaited(
              _openPermissionSettings(
                context,
                permissions.openOverlayPermissionSettings,
              ),
            ),
          ),
          _PermissionCard(
            statusKey: const Key('exactAlarmPermissionStatus'),
            icon: Icons.alarm_outlined,
            title: l10n.alarmsAndReminders,
            granted: true,
            grantedLabel: l10n.alwaysAllowed,
            explanation: l10n.exactAlarmPermissionDescription,
          ),
          if (permissions.lastError != null)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  l10n.couldNotRefreshAndroidPermissions(
                    permissions.lastError!,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _openPermissionSettings(
    BuildContext context,
    Future<void> Function() openSettings,
  ) async {
    try {
      await openSettings();
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.couldNotOpenAndroidSettings(error)),
        ),
      );
    }
  }
}

class _DesktopPermissionsTab extends StatelessWidget {
  const _DesktopPermissionsTab();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Consumer<DesktopNotificationPermissionController>(
      builder: (context, permissions, _) {
        final platformName = permissions.platformName ?? l10n.desktop;
        final systemManaged = permissions.systemManaged;
        return ListView(
          key: const Key('desktopPermissionsTab'),
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.desktopPermissionsDescription(platformName),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                IconButton(
                  key: const Key('refreshDesktopPermissions'),
                  tooltip: l10n.refreshPermissions,
                  onPressed: permissions.isRefreshing
                      ? null
                      : () => unawaited(permissions.refresh()),
                  icon: permissions.isRefreshing
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _PermissionCard(
              statusKey: const Key('desktopNotificationPermissionStatus'),
              manageKey: const Key('requestDesktopNotificationPermission'),
              icon: Icons.notifications_active_outlined,
              title: l10n.visualNotifications,
              granted: permissions.notificationsAllowed,
              grantedLabel: systemManaged ? l10n.available : null,
              deniedLabel: systemManaged ? l10n.unavailable : null,
              explanation: l10n.visualNotificationsDescription(
                _desktopPermissionExplanation(l10n, platformName),
              ),
              manageLabel: l10n.requestPermission,
              onManage: permissions.canRequestPermission
                  ? () => unawaited(permissions.requestPermission())
                  : null,
            ),
            if (permissions.lastError != null)
              Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    l10n.couldNotRefreshDesktopPermissions(
                      platformName,
                      permissions.lastError!,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  String _desktopPermissionExplanation(
    AppLocalizations l10n,
    String platformName,
  ) {
    return switch (platformName) {
      'macOS' => l10n.macosNotificationExplanation,
      'Linux' => l10n.linuxNotificationExplanation,
      'Windows' => l10n.windowsNotificationExplanation,
      _ => l10n.desktopNotificationExplanation,
    };
  }
}

class _DesktopNotificationsTab extends StatelessWidget {
  const _DesktopNotificationsTab();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Consumer<DesktopNotificationSettingsController>(
      builder: (context, notifications, _) => ListView(
        key: const Key('desktopNotificationsTab'),
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.desktopNotificationSettingsDescription,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              key: const Key('desktopStepChangeNotifications'),
              secondary: const Icon(Icons.task_alt),
              title: Text(l10n.stepChanges),
              subtitle: Text(l10n.stepChangesDescription),
              value: notifications.stepChangesEnabled,
              onChanged: notifications.isLoading
                  ? null
                  : (enabled) =>
                        unawaited(notifications.setStepChangesEnabled(enabled)),
            ),
          ),
          if (notifications.lastError != null)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  l10n.couldNotSaveNotificationPreferences(
                    notifications.lastError!,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({
    required this.statusKey,
    required this.icon,
    required this.title,
    required this.granted,
    required this.explanation,
    this.manageKey,
    this.grantedLabel,
    this.deniedLabel,
    this.manageLabel,
    this.onManage,
  });

  final Key statusKey;
  final Key? manageKey;
  final IconData icon;
  final String title;
  final bool? granted;
  final String? grantedLabel;
  final String? deniedLabel;
  final String? manageLabel;
  final String explanation;
  final VoidCallback? onManage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final status = switch (granted) {
      true => grantedLabel ?? l10n.granted,
      false => deniedLabel ?? l10n.notGranted,
      null => l10n.checking,
    };
    final statusColor = switch (granted) {
      true => Colors.green,
      false => colorScheme.error,
      null => colorScheme.outline,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        status,
                        key: statusKey,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(explanation),
                  if (onManage != null) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        key: manageKey,
                        onPressed: onManage,
                        icon: const Icon(Icons.open_in_new, size: 18),
                        label: Text(manageLabel ?? l10n.managePermission),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
