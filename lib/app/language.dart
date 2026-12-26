const String systemLanguage = 'system';

const List<String> appLanguageCodes = ['en', 'ar', 'fr', 'hi', 'id', 'ja', 'tl', 'tr', 'ur', 'zh'];

const Map<String, String> appLanguageNames = {
  'en': 'English',
  'ar': 'العربية',
  'fr': 'Français',
  'hi': 'हिन्दी',
  'id': 'Bahasa Indonesia',
  'ja': '日本語',
  'tl': 'Tagalog',
  'tr': 'Türkçe',
  'ur': 'اردو',
  'zh': '中文',
};

bool isAppLanguage(String code) => appLanguageCodes.contains(code);
