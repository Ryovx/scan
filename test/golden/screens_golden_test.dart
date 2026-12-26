@Tags(['golden'])
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:ryovx_scan/app/scope.dart';
import 'package:ryovx_scan/app/theme/app_theme.dart';
import 'package:ryovx_scan/core/barcode/model/scan_payload.dart';
import 'package:ryovx_scan/core/barcode/model/scan_record.dart';
import 'package:ryovx_scan/core/barcode/parse/payload_parser.dart';
import 'package:ryovx_scan/core/data/history_store.dart';
import 'package:ryovx_scan/core/data/preferences_store.dart';
import 'package:ryovx_scan/core/platform/system_bridge.dart';
import 'package:ryovx_scan/features/generate/create_page.dart';
import 'package:ryovx_scan/features/generate/qr/qr_kind.dart';
import 'package:ryovx_scan/features/generate/qr/qr_view.dart';
import 'package:ryovx_scan/features/history/history_page.dart';
import 'package:ryovx_scan/features/legal/consent_gate.dart';
import 'package:ryovx_scan/features/legal/eula_page.dart';
import 'package:ryovx_scan/features/result/result_page.dart';
import 'package:ryovx_scan/features/settings/settings_page.dart';
import 'package:ryovx_scan/l10n/app_localizations.dart';

Future<void> _loadFonts() async {
  for (final entry in {
    'PlexArabic': ['Regular', 'Medium', 'SemiBold'],
    'PlexMono': ['Regular', 'Medium'],
  }.entries) {
    final loader = FontLoader(entry.key);
    for (final weight in entry.value) {
      final family = entry.key == 'PlexArabic' ? 'IBMPlexSansArabic' : 'IBMPlexMono';
      loader.addFont(rootBundle.load('assets/fonts/$family-$weight.ttf'));
    }
    await loader.load();
  }
  final latin = FontLoader('PlexLatin');
  for (final weight in const ['Regular', 'Medium', 'SemiBold']) {
    latin.addFont(rootBundle.load('assets/fonts/IBMPlexSansLatin-$weight.ttf'));
  }
  await latin.load();
  final deva = FontLoader('NotoDeva');
  for (final weight in const ['Regular', 'Medium', 'SemiBold']) {
    deva.addFont(rootBundle.load('assets/fonts/NotoSansDevanagari-$weight.ttf'));
  }
  await deva.load();
  for (final cjk in const {'NotoJP': 'NotoSansJP-Subset', 'NotoSC': 'NotoSansSC-Subset'}.entries) {
    final loader = FontLoader(cjk.key);
    loader.addFont(rootBundle.load('assets/fonts/${cjk.value}.ttf'));
    await loader.load();
  }
  final icons = FontLoader('MaterialIcons');
  icons.addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

Widget _app({required Widget child, required Locale locale, double textScale = 1.0}) {
  return AppScope(
    preferences: PreferencesStore.inMemory(),
    history: HistoryStore.inMemory([
      ScanRecord(id: '1', raw: 'https://ryovx.cc.cd', format: BarcodeFormat.qrCode, scannedAt: DateTime(2026, 12, 25, 14, 5)),
      ScanRecord(id: '2', raw: '6291041500213', format: BarcodeFormat.ean13, scannedAt: DateTime(2026, 12, 25, 11, 40)),
    ]),
    system: const SystemBridge(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, widget) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
        child: widget!,
      ),
      home: child,
    ),
  );
}

void main() {
  setUpAll(_loadFonts);

  final payloads = <String, ScanPayload>{
    'link': PayloadParser.parse('http://ryovx.cc.cd/scan?id=42', BarcodeFormat.qrCode),
    'wifi': PayloadParser.parse('WIFI:S:Ryovx Studio;T:WPA;P:cairo2026!;H:false;;', BarcodeFormat.qrCode),
    'contact': PayloadParser.parse(
      'BEGIN:VCARD\nVERSION:3.0\nFN:AbdulRahman Muhammad\nORG:Ryovx\nTITLE:Founder\nTEL;TYPE=CELL:+201202796489\nEMAIL:bedob3401@gmail.com\nEND:VCARD',
      BarcodeFormat.qrCode,
    ),
    'product': PayloadParser.parse('6291041500213', BarcodeFormat.ean13),
    'text': PayloadParser.parse('Gate 4, floor 2, meeting room B', BarcodeFormat.qrCode),
  };

  for (final locale in const [Locale('en'), Locale('ar'), Locale('fr'), Locale('hi'), Locale('id'), Locale('ja'), Locale('tl'), Locale('tr'), Locale('ur'), Locale('zh')]) {
    for (final scale in const [1.0, 1.6]) {
      final suffix = '${locale.languageCode}_${scale == 1.0 ? 'normal' : 'large'}';
      for (final entry in payloads.entries) {
        testWidgets('result ${entry.key} $suffix', (tester) async {
          tester.view.devicePixelRatio = 1;
          tester.view.physicalSize = const Size(412, 915);
          addTearDown(tester.view.reset);
          await tester.pumpWidget(_app(
            locale: locale,
            textScale: scale,
            child: ResultPage(payload: entry.value),
          ));
          await tester.pumpAndSettle();
          await expectLater(
            find.byType(ResultPage),
            matchesGoldenFile('goldens/result_${entry.key}_$suffix.png'),
          );
        });
      }

      testWidgets('history $suffix', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(412, 915);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(locale: locale, textScale: scale, child: const HistoryPage()));
        await tester.pumpAndSettle();
        await expectLater(find.byType(HistoryPage), matchesGoldenFile('goldens/history_$suffix.png'));
      });

      testWidgets('create $suffix', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(412, 915);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(locale: locale, textScale: scale, child: const CreatePage()));
        await tester.pumpAndSettle();
        await expectLater(find.byType(CreatePage), matchesGoldenFile('goldens/create_$suffix.png'));
      });


      testWidgets('consent $suffix', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(412, 915);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(locale: locale, textScale: scale, child: ConsentGate(onAccept: () {})));
        await tester.pumpAndSettle();
        await expectLater(find.byType(ConsentGate), matchesGoldenFile('goldens/consent_$suffix.png'));
      });

      if (scale == 1.0) {
        testWidgets('eula $suffix', (tester) async {
          tester.view.devicePixelRatio = 1;
          tester.view.physicalSize = const Size(412, 915);
          addTearDown(tester.view.reset);
          await tester.pumpWidget(_app(locale: locale, textScale: scale, child: const EulaPage()));
          await tester.pumpAndSettle();
          await expectLater(find.byType(EulaPage), matchesGoldenFile('goldens/eula_$suffix.png'));
        });
      }


      for (final kind in const [QrKind.wifi, QrKind.contact, QrKind.otp, QrKind.location]) {
        testWidgets('qr ${kind.name} $suffix', (tester) async {
          tester.view.devicePixelRatio = 1;
          tester.view.physicalSize = const Size(412, 915);
          addTearDown(tester.view.reset);
          await tester.pumpWidget(_app(locale: locale, textScale: scale, child: Scaffold(body: QrView(initialKind: kind))));
          await tester.pumpAndSettle();
          await expectLater(find.byType(QrView), matchesGoldenFile('goldens/qr_${kind.name}_$suffix.png'));
        });
      }


      testWidgets('qr style $suffix', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(412, 915);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(locale: locale, textScale: scale, child: const Scaffold(body: QrView())));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(ExpansionTile));
        await tester.pumpAndSettle();
        await expectLater(find.byType(QrView), matchesGoldenFile('goldens/qr_style_$suffix.png'));
      });

      testWidgets('settings $suffix', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(412, 915);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(locale: locale, textScale: scale, child: const SettingsPage()));
        await tester.pumpAndSettle();
        await expectLater(find.byType(SettingsPage), matchesGoldenFile('goldens/settings_$suffix.png'));
      });
    }
  }
}
