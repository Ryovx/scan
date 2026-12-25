import 'package:flutter/material.dart';

import '../../app/app_scope.dart';
import '../../core/app_info.dart';
import '../../l10n/app_localizations.dart';
import '../about/about_page.dart';
import '../about/privacy_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListenableBuilder(
        listenable: scope.preferences,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.only(bottom: 28),
          children: [
            _SectionHeader(l10n.settingsScanning),
            SwitchListTile(
              value: scope.preferences.haptics,
              onChanged: scope.preferences.setHaptics,
              title: Text(l10n.settingsHaptics),
            ),
            SwitchListTile(
              value: scope.preferences.autoTorch,
              onChanged: scope.preferences.setAutoTorch,
              title: Text(l10n.settingsAutoTorch),
            ),
            const SizedBox(height: 8),
            _SectionHeader(l10n.settingsHistory),
            ListenableBuilder(
              listenable: scope.history,
              builder: (context, _) => ListTile(
                enabled: !scope.history.isEmpty,
                leading: Icon(Icons.delete_sweep_outlined, color: scope.history.isEmpty ? scheme.onSurfaceVariant : scheme.error),
                title: Text(l10n.historyClear),
                onTap: () => _confirmClear(context),
              ),
            ),
            const SizedBox(height: 8),
            _SectionHeader(l10n.settingsPrivacy),
            ListTile(
              leading: const Icon(Icons.shield_outlined),
              title: Text(l10n.privacyTitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const PrivacyPage()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline_rounded),
              title: Text(l10n.aboutTitle),
              subtitle: Text('${AppInfo.name} ${AppInfo.version}'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AboutPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final scope = AppScope.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.historyClearTitle),
        content: Text(l10n.historyClearBody),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.actionCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.actionDelete)),
        ],
      ),
    );
    if (confirmed ?? false) await scope.history.clear();
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
