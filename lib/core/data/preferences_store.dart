import 'package:flutter/material.dart';

import '../../app/language.dart';
import 'json_file_store.dart';

enum Appearance { system, light, dark }

final class PreferencesStore extends ChangeNotifier {
  PreferencesStore._(this._store, this._haptics, this._autoTorch, this._appearance, this._language, this._consent);

  final JsonFileStore _store;
  bool _haptics;
  bool _autoTorch;
  Appearance _appearance;
  String _language;
  String? _consent;

  @visibleForTesting
  PreferencesStore.inMemory({
    bool haptics = true,
    bool autoTorch = true,
    Appearance appearance = Appearance.system,
    String language = systemLanguage,
    String? consent,
  }) : this._(JsonFileStore('memory-preferences'), haptics, autoTorch, appearance, language, consent);

  bool get haptics => _haptics;

  bool get autoTorch => _autoTorch;

  Appearance get appearance => _appearance;

  String get language => _language;

  String? get consent => _consent;

  ThemeMode get themeMode => switch (_appearance) {
        Appearance.light => ThemeMode.light,
        Appearance.dark => ThemeMode.dark,
        Appearance.system => ThemeMode.system,
      };

  Locale? get locale => _language == systemLanguage ? null : Locale(_language);

  static Future<PreferencesStore> load() async {
    final store = JsonFileStore('preferences');
    final document = await store.read();
    final appearance = Appearance.values.firstWhere(
      (value) => value.name == document?['appearance'],
      orElse: () => Appearance.system,
    );
    final language = document?['language'];
    final consent = document?['consent'];
    return PreferencesStore._(
      store,
      document?['haptics'] is bool ? document!['haptics']! as bool : true,
      document?['autoTorch'] is bool ? document!['autoTorch']! as bool : true,
      appearance,
      language is String && isAppLanguage(language) ? language : systemLanguage,
      consent is String ? consent : null,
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

  Future<void> setAppearance(Appearance value) async {
    if (_appearance == value) return;
    _appearance = value;
    notifyListeners();
    await _persist();
  }

  Future<void> setLanguage(String code) async {
    final value = code == systemLanguage || isAppLanguage(code) ? code : systemLanguage;
    if (_language == value) return;
    _language = value;
    notifyListeners();
    await _persist();
  }

  Future<void> acceptConsent(String version) async {
    if (_consent == version) return;
    _consent = version;
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() => _store.write({
        'version': 2,
        'haptics': _haptics,
        'autoTorch': _autoTorch,
        'appearance': _appearance.name,
        'language': _language,
        if (_consent != null) 'consent': _consent,
      });
}
