import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:ryovx_scan/core/barcode/model/scan_payload.dart';
import 'package:ryovx_scan/core/barcode/model/scan_record.dart';
import 'package:ryovx_scan/core/data/history_store.dart';
import 'package:ryovx_scan/features/history/history_export.dart';

ScanRecord record(String raw, {BarcodeFormat format = BarcodeFormat.qrCode, DateTime? at}) => ScanRecord(
      id: raw,
      raw: raw,
      format: format,
      scannedAt: at ?? DateTime.utc(2026, 12, 26, 9, 30),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CSV', () {
    test('starts with the header and one line per scan', () {
      final csv = HistoryExport.csv([record('https://ryovx.cc.cd'), record('RYOVX-2026', format: BarcodeFormat.code128)]);
      final lines = csv.split('\n');
      expect(lines.first, HistoryExport.csvHeader);
      expect(lines, hasLength(3));
      expect(lines[1], contains('https://ryovx.cc.cd'));
      expect(lines[2], contains('code128'));
    });

    test('quotes a cell that carries a comma, a quote or a line break', () {
      final csv = HistoryExport.csv([record('BEGIN:VCARD\nFN:A, "B"\nEND:VCARD')]);
      expect(csv, contains('"BEGIN:VCARD\nFN:A, ""B""\nEND:VCARD"'));
    });

    test('names the kind of each scan', () {
      final csv = HistoryExport.csv([record('WIFI:S:Ryovx;T:WPA;P:cairo2026!;;')]);
      expect(csv.split('\n')[1].split(',')[2], 'wifi');
    });
  });

  group('JSON', () {
    test('is a readable array of scans', () {
      final decoded = jsonDecode(HistoryExport.json([record('https://ryovx.cc.cd')])) as List<dynamic>;
      expect(decoded, hasLength(1));
      final entry = decoded.first as Map<String, dynamic>;
      expect(entry['content'], 'https://ryovx.cc.cd');
      expect(entry['format'], 'qrCode');
      expect(entry['kind'], 'link');
      expect(entry['scanned_at'], '2026-12-26T09:30:00.000Z');
    });

    test('keeps the order the scans came in', () {
      final decoded = jsonDecode(HistoryExport.json([record('one'), record('two')])) as List<dynamic>;
      expect(decoded.map((entry) => (entry as Map)['content']).toList(), ['one', 'two']);
    });
  });

  test('the file name carries the date and the extension', () {
    expect(HistoryExport.fileName('csv', at: DateTime.utc(2026, 12, 26, 9, 5)), 'ryovx-scan-history-20261226-0905.csv');
  });

  group('filtering', () {
    final wifi = record('WIFI:S:Ryovx;T:WPA;P:cairo2026!;;');
    final link = record('https://ryovx.cc.cd/scan?id=42');

    test('an empty search shows everything', () {
      expect(link.matches('', null), isTrue);
    });

    test('a search matches the content, not just the start', () {
      expect(link.matches('scan?id', null), isTrue);
      expect(link.matches('nothing here', null), isFalse);
    });

    test('a kind filter keeps only that kind', () {
      expect(wifi.matches('', PayloadKind.wifi), isTrue);
      expect(link.matches('', PayloadKind.wifi), isFalse);
      expect(link.matches('', PayloadKind.link), isTrue);
    });
  });

  test('deleting several scans leaves the rest alone', () async {
    final store = HistoryStore.inMemory([record('one'), record('two'), record('three')]);
    await store.removeMany(['one', 'three']);
    expect(store.records.map((entry) => entry.raw), ['two']);
  });
}
