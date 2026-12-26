const String systemLanguage = 'system';

const List<String> appLanguageCodes = ['en', 'ar', 'fr', 'ja', 'zh'];

const Map<String, String> appLanguageNames = {
  'en': 'English',
  'ar': 'العربية',
  'fr': 'Français',
  'ja': '日本語',
  'zh': '中文',
};

bool isAppLanguage(String code) => appLanguageCodes.contains(code);
