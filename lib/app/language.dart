const String systemLanguage = 'system';

const List<String> appLanguageCodes = ['en', 'ar', 'ja', 'zh'];

const Map<String, String> appLanguageNames = {
  'en': 'English',
  'ar': 'العربية',
  'ja': '日本語',
  'zh': '中文',
};

bool isAppLanguage(String code) => appLanguageCodes.contains(code);
