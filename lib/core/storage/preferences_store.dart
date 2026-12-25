import 'package:flutter/foundation.dart';

import 'json_file_store.dart';

/// The two choices the app offers. Everything else is deliberately fixed.
final class PreferencesStore extends ChangeNotifier {
  PreferencesStore._(this._store, this._haptics, this._autoTorch);

  final JsonFileStore _store;
  bool _haptics;
  bool _autoTorch;

  @visibleForTesting
  PreferencesStore.inMemory({bool haptics = true, bool autoTorch = true})
      : this._(JsonFileStore('memory-preferences'), haptics, autoTorch);

  bool get haptics => _haptics;

  bool get autoTorch => _autoTorch;

  static Future<PreferencesStore> load() async {
    final store = JsonFileStore('preferences');
    final document = await store.read();
    return PreferencesStore._(
      store,
      document?['haptics'] is bool ? document!['haptics']! as bool : true,
      document?['autoTorch'] is bool ? document!['autoTorch']! as bool : true,
    );
  }

  Future<void> setHaptics(bool value) async {
    if (_haptics == value) return;
    _haptics = value;
    notifyListeners();
    await _persist();
  }

  Future<void> setAutoTorch(bool value) async {
    if (_autoTorch == value) return;
    _autoTorch = value;
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() => _store.write({'version': 1, 'haptics': _haptics, 'autoTorch': _autoTorch});
}
