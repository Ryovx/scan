import 'package:flutter/material.dart';

import '../../app/language.dart';
import '../../app/scope.dart';
import '../../core/app_info.dart';
import '../../core/data/preferences_store.dart';
import '../../l10n/app_localizations.dart';
import '../about/about_page.dart';
import '../about/privacy_page.dart';
import '../legal/eula_page.dart';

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
            _SectionHeader(l10n.settingsAppearance),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final appearance in Appearance.values)
                    ChoiceChip(
                      label: Text(_appearanceLabel(l10n, appearance)),
                      selected: scope.preferences.appearance == appearance,
                      onSelected: (_) => scope.preferences.setAppearance(appearance),
                    ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.translate_rounded),
              title: Text(l10n.settingsLanguage),
              subtitle: Text(_languageLabel(l10n, scope.preferences.language)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _chooseLanguage(context, scope.preferences),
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
            _SectionHeader(l10n.settingsLegal),
            ListTile(
              leading: const Icon(Icons.gavel_rounded),
              title: Text(l10n.eulaTitle),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EulaPage()),
              ),
            ),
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

  String _languageLabel(AppLocalizations l10n, String code) =>
      code == systemLanguage ? l10n.settingsLanguageSystem : appLanguageNames[code] ?? code;

  Future<void> _chooseLanguage(BuildContext context, PreferencesStore preferences) async {
    final l10n = AppLocalizations.of(context);
    final selected = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l10n.settingsLanguage),
        children: [
          RadioGroup<String>(
            groupValue: preferences.language,
            onChanged: (value) => Navigator.of(context).pop(value),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final code in [systemLanguage, ...appLanguageCodes])
                  RadioListTile<String>(
                    value: code,
                    title: Text(code == systemLanguage ? l10n.settingsLanguageSystem : appLanguageNames[code]!),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    if (selected != null) await preferences.setLanguage(selected);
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

String _appearanceLabel(AppLocalizations l10n, Appearance appearance) => switch (appearance) {
      Appearance.system => l10n.settingsAppearanceSystem,
      Appearance.light => l10n.settingsAppearanceLight,
      Appearance.dark => l10n.settingsAppearanceDark,
    };
