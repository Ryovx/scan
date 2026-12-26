import 'package:flutter/foundation.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../barcode/model/scan_record.dart';
import 'json_file_store.dart';

final class HistoryStore extends ChangeNotifier {
  HistoryStore._(this._store, this._records);

  static const int _limit = 500;
  static const Duration _duplicateWindow = Duration(seconds: 4);

  final JsonFileStore _store;
  final List<ScanRecord> _records;

  @visibleForTesting
  HistoryStore.inMemory([List<ScanRecord> records = const []])
      : this._(JsonFileStore('memory-history'), List<ScanRecord>.of(records));

  List<ScanRecord> get records => List.unmodifiable(_records);

  bool get isEmpty => _records.isEmpty;

  static Future<HistoryStore> load() async {
    final store = JsonFileStore('history');
    final document = await store.read();
    final entries = document?['records'];
    final records = <ScanRecord>[];
    if (entries is List) {
      for (final entry in entries) {
        if (entry is Map<String, Object?>) {
          final record = ScanRecord.fromJson(entry);
          if (record != null) records.add(record);
        }
      }
    }
    return HistoryStore._(store, records);
  }

  Future<void> add(String raw, BarcodeFormat format, {DateTime? at}) async {
    final scannedAt = at ?? DateTime.now();
    if (_records.isNotEmpty) {
      final newest = _records.first;
      if (newest.raw == raw && scannedAt.difference(newest.scannedAt) < _duplicateWindow) {
        return;
      }
    }
    _records.insert(0, ScanRecord(id: '${scannedAt.microsecondsSinceEpoch}', raw: raw, format: format, scannedAt: scannedAt));
    if (_records.length > _limit) _records.removeRange(_limit, _records.length);
    notifyListeners();
    await _persist();
  }

  Future<void> removeMany(Iterable<String> ids) async {
    final removing = ids.toSet();
    if (removing.isEmpty) return;
    final before = _records.length;
    _records.removeWhere((record) => removing.contains(record.id));
    if (_records.length == before) return;
    notifyListeners();
    await _persist();
  }

  Future<void> remove(String id) async {
    final index = _records.indexWhere((record) => record.id == id);
    if (index < 0) return;
    _records.removeAt(index);
    notifyListeners();
    await _persist();
  }

  Future<void> restore(ScanRecord record, int index) async {
    final position = index.clamp(0, _records.length);
    _records.insert(position, record);
    if (_records.length > _limit) _records.removeRange(_limit, _records.length);
    notifyListeners();
    await _persist();
  }

  Future<void> clear() async {
    if (_records.isEmpty) return;
    _records.clear();
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() => _store.write({
        'version': 1,
        'records': _records.map((record) => record.toJson()).toList(),
      });
}
