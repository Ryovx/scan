const String systemLanguage = 'system';

const List<String> appLanguageCodes = ['en', 'ar', 'fr', 'hi', 'ja', 'tr', 'ur', 'zh'];

const Map<String, String> appLanguageNames = {
  'en': 'English',
  'ar': 'العربية',
  'fr': 'Français',
  'hi': 'हिन्दी',
  'ja': '日本語',
  'tr': 'Türkçe',
  'ur': 'اردو',
  'zh': '中文',
};

bool isAppLanguage(String code) => appLanguageCodes.contains(code);
