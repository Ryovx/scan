import 'package:flutter/material.dart';

import '../core/data/history_store.dart';
import '../core/data/preferences_store.dart';
import '../core/platform/system_bridge.dart';
import '../features/scan/scanner_page.dart';
import '../l10n/app_localizations.dart';
import 'scope.dart';
import 'theme/app_theme.dart';

class RyovxScanApp extends StatelessWidget {
  const RyovxScanApp({
    super.key,
    required this.preferences,
    required this.history,
    required this.system,
  });

  final PreferencesStore preferences;
  final HistoryStore history;
  final SystemBridge system;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      preferences: preferences,
      history: history,
      system: system,
      child: MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const ScannerPage(),
      ),
    );
  }
}
