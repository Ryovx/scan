import 'package:flutter/foundation.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BatchEntry {
  const BatchEntry({required this.raw, required this.format, required this.at});

  final String raw;
  final BarcodeFormat format;
  final DateTime at;
}

class BatchSession extends ChangeNotifier {
  final List<BatchEntry> _entries = [];
  int _duplicates = 0;

  List<BatchEntry> get entries => List.unmodifiable(_entries);

  int get count => _entries.length;

  int get duplicates => _duplicates;

  bool get isEmpty => _entries.isEmpty;

  bool add(String raw, BarcodeFormat format, {DateTime? at}) {
    if (_entries.any((entry) => entry.raw == raw)) {
      _duplicates++;
      notifyListeners();
      return false;
    }
    _entries.add(BatchEntry(raw: raw, format: format, at: at ?? DateTime.now()));
    notifyListeners();
    return true;
  }

  void clear() {
    if (_entries.isEmpty) return;
    _entries.clear();
    _duplicates = 0;
    notifyListeners();
  }
}
