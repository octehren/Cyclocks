import 'dart:async';

import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/presentation/screens/cyclock_edit_screen.dart';
import 'package:cyclocks/presentation/screens/instructions_screen.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:cyclocks/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.database});

  final AppDatabase database;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final permissions = context.read<AndroidPermissionController>();

    if (!permissions.isSupported) {
      return Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: _GeneralSettings(database: database, settings: settings),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Settings'),
          bottom: TabBar(
            onTap: (index) {
              if (index == 1) unawaited(permissions.refresh());
            },
            tabs: const [
              Tab(text: 'General'),
              Tab(text: 'Permissions'),
            ],
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _GeneralSettings(database: database, settings: settings),
            const _AndroidPermissionsTab(),
          ],
        ),
      ),
    );
  }
}

class _GeneralSettings extends StatelessWidget {
  const _GeneralSettings({required this.database, required this.settings});

  final AppDatabase database;
  final SettingsProvider settings;

  @override
  Widget build(BuildContext context) {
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
            value: settings.isDarkMode,
            onChanged: settings.toggleDarkMode,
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
      ],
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
                settings.setLanguage('en');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Spanish'),
              leading: const Icon(Icons.language),
              onTap: () {
                settings.setLanguage('es');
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

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({
    required this.statusKey,
    required this.icon,
    required this.title,
    required this.granted,
    required this.explanation,
    this.manageKey,
    this.grantedLabel,
    this.onManage,
  });

  final Key statusKey;
  final Key? manageKey;
  final IconData icon;
  final String title;
  final bool? granted;
  final String? grantedLabel;
  final String explanation;
  final VoidCallback? onManage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final status = switch (granted) {
      true => grantedLabel ?? 'Granted',
      false => 'Not granted',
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
                        label: const Text('Manage permission'),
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
