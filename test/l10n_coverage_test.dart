import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ryovx_scan/app/language.dart';
import 'package:ryovx_scan/features/legal/eula_text.dart';
import 'package:ryovx_scan/l10n/app_localizations.dart';

void main() {
  final arbFiles = Directory('lib/l10n')
      .listSync()
      .whereType<File>()
      .map((file) => file.uri.pathSegments.last)
      .where((name) => name.startsWith('app_') && name.endsWith('.arb'))
      .map((name) => name.substring(4, name.length - 4))
      .toList()
    ..sort();

  test('every translation file is a language the app offers', () {
    expect(arbFiles, isNotEmpty);
    for (final code in arbFiles) {
      expect(appLanguageCodes, contains(code), reason: '$code has a file but is not offered');
      expect(
        AppLocalizations.supportedLocales.map((locale) => locale.languageCode),
        contains(code),
        reason: '$code has a file but is not generated into supportedLocales',
      );
    }
  });

  test('every offered language has a translation file and a licence', () {
    final englishFirstHeading = eulaSections('en').first.heading;
    for (final code in appLanguageCodes) {
      expect(arbFiles, contains(code), reason: '$code is offered but has no file');
      expect(appLanguageNames[code], isNotNull, reason: '$code has no name');
      if (code != 'en') {
        expect(
          eulaSections(code).first.heading,
          isNot(englishFirstHeading),
          reason: '$code falls back to the English licence',
        );
      }
    }
  });

  test('every generated language resolves to itself', () {
    for (final code in appLanguageCodes) {
      final resolved = basicLocaleListResolution(
        [Locale(code)],
        AppLocalizations.supportedLocales,
      );
      expect(resolved.languageCode, code, reason: '$code resolves to ${resolved.languageCode}');
    }
  });
}
