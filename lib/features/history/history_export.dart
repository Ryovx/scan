import 'dart:convert';

import '../../core/barcode/model/scan_record.dart';
import '../../core/barcode/model/scan_payload.dart';
import '../../core/barcode/parse/payload_parser.dart';

abstract final class HistoryExport {
  static const String csvHeader = 'scanned_at,format,kind,content';

  static String csv(List<ScanRecord> records) {
    final lines = <String>[csvHeader];
    for (final record in records) {
      final kind = PayloadParser.parse(record.raw, record.format).kind.name;
      lines.add([
        record.scannedAt.toUtc().toIso8601String(),
        record.format.name,
        kind,
        record.raw,
      ].map(_cell).join(','));
    }
    return lines.join('\n');
  }

  static String json(List<ScanRecord> records) {
    final entries = records
        .map((record) => {
              'scanned_at': record.scannedAt.toUtc().toIso8601String(),
              'format': record.format.name,
              'kind': PayloadParser.parse(record.raw, record.format).kind.name,
              'content': record.raw,
            })
        .toList();
    return const JsonEncoder.withIndent('  ').convert(entries);
  }

  static String fileName(String extension, {DateTime? at}) {
    final stamp = (at ?? DateTime.now()).toUtc();
    String two(int value) => value.toString().padLeft(2, '0');
    return 'ryovx-scan-history-${stamp.year}${two(stamp.month)}${two(stamp.day)}-${two(stamp.hour)}${two(stamp.minute)}.$extension';
  }

  static String _cell(String value) {
    if (value.contains('"') || value.contains(',') || value.contains('\n') || value.contains('\r')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}

extension RecordKind on ScanRecord {
  PayloadKind get kind => PayloadParser.parse(raw, format).kind;
}

extension KindMatch on ScanRecord {
  bool matches(String query, PayloadKind? kind) {
    if (kind != null && this.kind != kind) return false;
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return true;
    return raw.toLowerCase().contains(needle) || format.name.toLowerCase().contains(needle);
  }
}
