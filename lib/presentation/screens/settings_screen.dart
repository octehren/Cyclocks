import 'dart:async';

import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/cyclocks_backup_file_gateway.dart';
import 'package:cyclocks/helpers/cyclocks_backup_service.dart';
import 'package:cyclocks/helpers/cyclocks_qr_platform.dart';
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
        appBar: AppBar(title: const Text('Settings')),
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
          title: const Text('Settings'),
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
              const Tab(text: 'General'),
              const Tab(text: 'Permissions'),
              if (desktopPermissions.isSupported)
                const Tab(text: 'Notifications'),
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
    final qrRole = widget.qrRole ?? cyclocksQrRoleFor();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Instructions'),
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
            title: const Text('Create New Cyclock'),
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
        const Text(
          'App Settings',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          child: SwitchListTile(
            title: const Text('Dark Mode'),
            value: widget.settings.isDarkMode,
            onChanged: widget.settings.toggleDarkMode,
            secondary: const Icon(Icons.dark_mode),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Language'),
            subtitle: const Text('English'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => _showLanguageDialog(context),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Data Management',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              ListTile(
                key: const Key('exportCyclocksData'),
                leading: const Icon(Icons.file_upload_outlined),
                title: const Text('Export Cyclock data'),
                subtitle: const Text(
                  'Save all Cyclocks to a timestamped .cyclocks backup file.',
                ),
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
                title: const Text('Import Cyclock data'),
                subtitle: const Text(
                  'Merge a .cyclocks backup with the data on this device.',
                ),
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
                        ? 'Show Cyclocks QR code'
                        : 'Scan Cyclocks QR code',
                  ),
                  subtitle: Text(
                    qrRole == CyclocksQrRole.display
                        ? 'Let an Android or iOS device scan this Cyclock data.'
                        : 'Merge Cyclock data shown on a desktop or web device.',
                  ),
                  trailing: _isManagingData
                      ? null
                      : const Icon(Icons.arrow_forward_ios),
                  onTap: _isManagingData
                      ? null
                      : () => unawaited(_openQrTransfer(qrRole)),
                ),
              ],
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Text(cyclocksBackupDisclaimer),
              ),
            ],
          ),
        ),
      ],
    );
  }

  AppDatabase get database => widget.database;

  Future<void> _exportCyclocks() async {
    setState(() => _isManagingData = true);
    try {
      final backup = await _backupService.createBackup();
      final saved = await _backupFiles.saveBackup(
        filename: backup.filename,
        bytes: backup.bytes,
      );
      if (!mounted || !saved) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Exported ${backup.cyclockCount} Cyclocks to ${backup.filename}.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not export Cyclock data: $error')),
      );
    } finally {
      if (mounted) setState(() => _isManagingData = false);
    }
  }

  Future<void> _importCyclocks() async {
    setState(() => _isManagingData = true);
    try {
      final bytes = await _backupFiles.pickBackup();
      if (bytes == null) return;
      final result = await _backupService.importBackup(bytes);
      if (!mounted) return;
      _showImportResult(result);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not import Cyclock data: $error')),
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
          SnackBar(content: Text('Could not create Cyclocks QR data: $error')),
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
          'Import complete: ${result.added} added, '
          '${result.replaced} replaced, and ${result.kept} kept.',
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              leading: const Icon(Icons.check),
              onTap: () {
                widget.settings.setLanguage('en');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Spanish'),
              leading: const Icon(Icons.language),
              onTap: () {
                widget.settings.setLanguage('es');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AndroidPermissionsTab extends StatelessWidget {
  const _AndroidPermissionsTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<AndroidPermissionController>(
      builder: (context, permissions, _) => ListView(
        key: const Key('androidPermissionsTab'),
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Cyclocks checks these Android permissions when the app '
                  'starts and whenever this tab is opened. Notification and '
                  'overlay access can be granted or revoked through their '
                  'Manage permission links.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              IconButton(
                key: const Key('refreshAndroidPermissions'),
                tooltip: 'Refresh permissions',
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
            title: 'Notifications',
            granted: permissions.notificationsGranted,
            explanation:
                'Required to show the active Cyclock status-bar icon, '
                'countdown, stage alerts, and Pause or Resume controls while '
                'the app is not in front.',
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
            title: 'Display over other apps',
            granted: permissions.overlayGranted,
            explanation:
                'Required only for the optional floating Cyclock control that '
                'appears over other apps. Notification controls remain '
                'available without it.',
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
            title: 'Alarms and reminders',
            granted: true,
            grantedLabel: 'Always allowed',
            explanation:
                'Always granted on Android because precise stage timing is '
                'essential to Cyclocks. This access cannot be revoked.',
          ),
          if (permissions.lastError != null)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Could not refresh Android permissions. Try again.\n'
                  '${permissions.lastError}',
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
        SnackBar(content: Text('Could not open Android settings: $error')),
      );
    }
  }
}

class _DesktopPermissionsTab extends StatelessWidget {
  const _DesktopPermissionsTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<DesktopNotificationPermissionController>(
      builder: (context, permissions, _) {
        final platformName = permissions.platformName ?? 'Desktop';
        final systemManaged = permissions.systemManaged;
        return ListView(
          key: const Key('desktopPermissionsTab'),
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Cyclocks checks $platformName visual-notification '
                    'availability when the app starts and whenever this tab '
                    'is opened.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                IconButton(
                  key: const Key('refreshDesktopPermissions'),
                  tooltip: 'Refresh permissions',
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
              title: 'Visual notifications',
              granted: permissions.notificationsAllowed,
              grantedLabel: systemManaged ? 'Available' : null,
              deniedLabel: systemManaged ? 'Unavailable' : null,
              explanation:
                  'Shows the Cyclock name, current step name, and step '
                  'position (for example, 1 out of 6) when each step starts. '
                  '${_desktopPermissionExplanation(platformName)}',
              manageLabel: 'Request permission',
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
                    'Could not refresh $platformName notification access. '
                    'Try again.\n${permissions.lastError}',
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  String _desktopPermissionExplanation(String platformName) {
    return switch (platformName) {
      'macOS' =>
        'macOS requires notification alert permission; Cyclocks only posts '
            'when that permission is enabled.',
      'Linux' =>
        'Linux has no app-level notification prompt, so availability depends '
            'on the desktop notification server and its body-text support.',
      'Windows' =>
        'Windows has no app-level notification prompt; system notification '
            'and Focus settings decide whether submitted toasts appear.',
      _ => 'Your desktop environment decides whether notifications appear.',
    };
  }
}

class _DesktopNotificationsTab extends StatelessWidget {
  const _DesktopNotificationsTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<DesktopNotificationSettingsController>(
      builder: (context, notifications, _) => ListView(
        key: const Key('desktopNotificationsTab'),
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Choose which desktop visual notifications Cyclocks sends. '
            'Delivery still depends on the access shown in the Permissions '
            'tab and on system notification settings.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              key: const Key('desktopStepChangeNotifications'),
              secondary: const Icon(Icons.task_alt),
              title: const Text('Step changes'),
              subtitle: const Text(
                'Show the Cyclock name, current step, and position whenever '
                'a new step starts.',
              ),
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
                  'Could not save desktop notification preferences. '
                  'Try again.\n${notifications.lastError}',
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
    this.manageLabel = 'Manage permission',
    this.onManage,
  });

  final Key statusKey;
  final Key? manageKey;
  final IconData icon;
  final String title;
  final bool? granted;
  final String? grantedLabel;
  final String? deniedLabel;
  final String manageLabel;
  final String explanation;
  final VoidCallback? onManage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final status = switch (granted) {
      true => grantedLabel ?? 'Granted',
      false => deniedLabel ?? 'Not granted',
      null => 'Checking…',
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
                        label: Text(manageLabel),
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
