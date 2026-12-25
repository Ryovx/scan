import 'package:mobile_scanner/mobile_scanner.dart';

/// One saved scan. Only what was read is stored; the interpretation is rebuilt
/// on read, so a parser fix also fixes old entries.
final class ScanRecord {
  const ScanRecord({required this.id, required this.raw, required this.format, required this.scannedAt});

  final String id;
  final String raw;
  final BarcodeFormat format;
  final DateTime scannedAt;

  Map<String, Object?> toJson() => {
        'id': id,
        'raw': raw,
        'format': format.name,
        'at': scannedAt.toUtc().toIso8601String(),
      };

  static ScanRecord? fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final raw = json['raw'];
    final at = json['at'];
    if (id is! String || raw is! String || at is! String) return null;
    final scannedAt = DateTime.tryParse(at);
    if (scannedAt == null) return null;
    final name = json['format'];
    final format = BarcodeFormat.values.firstWhere(
      (value) => value.name == name,
      orElse: () => BarcodeFormat.unknown,
    );
    return ScanRecord(id: id, raw: raw, format: format, scannedAt: scannedAt.toLocal());
  }
}
