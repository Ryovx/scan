import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ryovx_scan/app/scope.dart';
import 'package:ryovx_scan/app/theme/app_theme.dart';
import 'package:ryovx_scan/core/data/history_store.dart';
import 'package:ryovx_scan/core/data/preferences_store.dart';
import 'package:ryovx_scan/core/platform/system_bridge.dart';
import 'package:ryovx_scan/features/generate/qr/qr_view.dart';
import 'package:ryovx_scan/l10n/app_localizations.dart';

Widget app(Widget child) => AppScope(
      preferences: PreferencesStore.inMemory(),
      history: HistoryStore.inMemory(),
      system: const SystemBridge(),
      child: MaterialApp(
        theme: AppTheme.light,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: child),
      ),
    );

void main() {
  testWidgets('the colour swatches are buttons a screen reader can name', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(app(const QrView()));
    await tester.tap(find.byType(ExpansionTile));
    await tester.pumpAndSettle();

    final swatches = tester
        .widgetList<Semantics>(find.byType(Semantics))
        .where((widget) => widget.properties.label == 'Colour' && widget.properties.button == true)
        .toList();
    expect(swatches, hasLength(8));
    expect(swatches.first.properties.selected, isTrue);
    handle.dispose();
  });
}
