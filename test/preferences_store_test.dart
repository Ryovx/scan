import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ryovx_scan/app/language.dart';
import 'package:ryovx_scan/core/data/preferences_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('starts with the system appearance and the system language', () {
    final preferences = PreferencesStore.inMemory();
    expect(preferences.appearance, Appearance.system);
    expect(preferences.themeMode, ThemeMode.system);
    expect(preferences.language, systemLanguage);
    expect(preferences.locale, isNull);
    expect(preferences.consent, isNull);
  });

  test('maps each appearance onto a theme mode', () async {
    final preferences = PreferencesStore.inMemory();
    await preferences.setAppearance(Appearance.dark);
    expect(preferences.themeMode, ThemeMode.dark);
    await preferences.setAppearance(Appearance.light);
    expect(preferences.themeMode, ThemeMode.light);
  });

  test('only keeps a language the app carries', () async {
    final preferences = PreferencesStore.inMemory();
    await preferences.setLanguage('ar');
    expect(preferences.locale, const Locale('ar'));
    await preferences.setLanguage('de');
    expect(preferences.language, systemLanguage);
    expect(preferences.locale, isNull);
  });

  test('records the accepted licence version', () async {
    final preferences = PreferencesStore.inMemory();
    await preferences.acceptConsent('1.0');
    expect(preferences.consent, '1.0');
  });
}
