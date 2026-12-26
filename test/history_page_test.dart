import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:ryovx_scan/app/scope.dart';
import 'package:ryovx_scan/app/theme/app_theme.dart';
import 'package:ryovx_scan/core/barcode/model/scan_record.dart';
import 'package:ryovx_scan/core/data/history_store.dart';
import 'package:ryovx_scan/core/data/preferences_store.dart';
import 'package:ryovx_scan/core/platform/system_bridge.dart';
import 'package:ryovx_scan/features/history/history_page.dart';
import 'package:ryovx_scan/l10n/app_localizations.dart';

ScanRecord record(String raw, {BarcodeFormat format = BarcodeFormat.qrCode, int minute = 0}) => ScanRecord(
      id: raw,
      raw: raw,
      format: format,
      scannedAt: DateTime(2026, 12, 26, 9, minute),
    );

Widget app(HistoryStore history) {
  return AppScope(
    preferences: PreferencesStore.inMemory(),
    history: history,
    system: const SystemBridge(),
    child: MaterialApp(
      theme: AppTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const HistoryPage(),
    ),
  );
}

void main() {
  testWidgets('searching hides the rows that do not match', (tester) async {
    final history = HistoryStore.inMemory([
      record('https://ryovx.cc.cd', minute: 1),
      record('6291041500213', format: BarcodeFormat.ean13, minute: 2),
    ]);
    await tester.pumpWidget(app(history));
    expect(find.text('6291041500213'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'ryovx');
    await tester.pumpAndSettle();

    expect(find.text('ryovx.cc.cd'), findsOneWidget);
    expect(find.text('6291041500213'), findsNothing);
  });

  testWidgets('a kind filter hides the other kinds', (tester) async {
    final history = HistoryStore.inMemory([
      record('https://ryovx.cc.cd', minute: 1),
      record('6291041500213', format: BarcodeFormat.ean13, minute: 2),
    ]);
    await tester.pumpWidget(app(history));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Link'));
    await tester.pumpAndSettle();
    expect(find.text('6291041500213'), findsNothing);
    expect(find.text('ryovx.cc.cd'), findsOneWidget);
  });

  testWidgets('selecting two rows and deleting them leaves the third alone', (tester) async {
    final history = HistoryStore.inMemory([
      record('first', minute: 1),
      record('second', minute: 2),
      record('third', minute: 3),
    ]);
    await tester.pumpWidget(app(history));

    await tester.longPress(find.text('first'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('second'));
    await tester.pumpAndSettle();
    expect(find.text('2 selected'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline_rounded));
    await tester.pumpAndSettle();

    expect(history.records.map((entry) => entry.raw), ['third']);
  });

  testWidgets('the result page offers the code as an image', (tester) async {
    final history = HistoryStore.inMemory([record('https://ryovx.cc.cd')]);
    await tester.pumpWidget(app(history));
    await tester.tap(find.text('ryovx.cc.cd'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.qr_code_2_rounded), findsOneWidget);
  });
}
