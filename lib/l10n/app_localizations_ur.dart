// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'کیمرہ کسی کوڈ کی طرف رکھیں';

  @override
  String resultAnnounce(String text) {
    return 'اسکین ہوا: $text';
  }

  @override
  String get batchOn => 'بیچ موڈ';

  @override
  String get batchOff => 'بیچ موڈ آن';

  @override
  String batchCount(int count) {
    return '$count اسکین ہوئے';
  }

  @override
  String get batchDuplicate => 'پہلے ہی بیچ میں ہے';

  @override
  String get batchTitle => 'بیچ';

  @override
  String get batchEmpty => 'اس بیچ میں ابھی کوئی اسکین نہیں ہوا۔';

  @override
  String get batchCopyAll => 'سب کاپی کریں';

  @override
  String get batchShareAll => 'سب شیئر کریں';

  @override
  String get batchClear => 'بیچ خالی کریں';

  @override
  String get scanLowLight => 'روشنی کم ہے؟ فلیش آن کریں۔';

  @override
  String get scanLowLightAction => 'آن کریں';

  @override
  String get scanTorchOn => 'فلیش آن کریں';

  @override
  String get scanTorchOff => 'فلیش بند کریں';

  @override
  String get scanSwitchCamera => 'کیمرہ تبدیل کریں';

  @override
  String get scanFromImage => 'تصویر سے اسکین کریں';

  @override
  String get scanImageNoCode => 'اس تصویر میں کوئی کوڈ نہیں ملا۔';

  @override
  String get scanImageFailed => 'وہ تصویر کھولی نہیں جا سکی۔';

  @override
  String get cameraDeniedTitle => 'کیمرہ تک رسائی بند ہے';

  @override
  String get cameraDeniedBody =>
      'Ryovx Scan کو کوڈ پڑھنے کے لیے کیمرہ چاہیے۔ یہ جو دیکھتا ہے اسے کبھی ریکارڈ یا اپ لوڈ نہیں کرتا۔';

  @override
  String get cameraDeniedAction => 'ترتیبات کھولیں';

  @override
  String get cameraFailedTitle => 'کیمرہ شروع نہیں ہوا';

  @override
  String get cameraFailedBody =>
      'کیمرہ استعمال کرنے والی کوئی دوسری ایپ بند کریں، پھر دوبارہ کوشش کریں۔';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get typeLink => 'لنک';

  @override
  String get typeWifi => 'وائی فائی نیٹ ورک';

  @override
  String get typeContact => 'رابطہ';

  @override
  String get typeEmail => 'ای میل پتہ';

  @override
  String get typePhone => 'فون نمبر';

  @override
  String get typeSms => 'متن پیغام';

  @override
  String get typeLocation => 'مقام';

  @override
  String get typeProduct => 'پروڈکٹ کوڈ';

  @override
  String get typeText => 'متن';

  @override
  String get actionCopy => 'کاپی';

  @override
  String get actionCopied => 'کاپی ہو گیا';

  @override
  String get actionShare => 'شیئر';

  @override
  String get actionShareCode => 'کوڈ تصویر کے طور پر شیئر کریں';

  @override
  String get actionOpen => 'کھولیں';

  @override
  String get actionCancel => 'منسوخ';

  @override
  String get actionDelete => 'حذف کریں';

  @override
  String get actionCall => 'کال کریں';

  @override
  String get actionSendMessage => 'پیغام بھیجیں';

  @override
  String get actionSendEmail => 'ای میل بھیجیں';

  @override
  String get actionOpenMaps => 'نقشے میں کھولیں';

  @override
  String get actionOpenLink => 'لنک کھولیں';

  @override
  String get linkConfirmTitle => 'یہ لنک کھولیں؟';

  @override
  String get linkConfirmBody =>
      'آپ یہ پتہ براؤزر میں کھولنے کے لیے Ryovx Scan سے باہر جا رہے ہیں۔';

  @override
  String get linkInsecure =>
      'یہ پتہ خفیہ نہیں ہے۔ اس پر بھیجی گئی ہر چیز راستے میں پڑھی جا سکتی ہے۔';

  @override
  String get wifiNetwork => 'نیٹ ورک';

  @override
  String get wifiPassword => 'پاس ورڈ';

  @override
  String get wifiSecurity => 'سیکیورٹی';

  @override
  String get wifiHidden => 'چھپا ہوا نیٹ ورک';

  @override
  String get wifiOpenNetwork => 'کھلا، پاس ورڈ نہیں';

  @override
  String get wifiShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get wifiHidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get wifiOpenSettings => 'وائی فائی ترتیبات کھولیں';

  @override
  String get contactOrganization => 'ادارہ';

  @override
  String get contactJobTitle => 'عہدہ';

  @override
  String get contactPhone => 'فون';

  @override
  String get contactEmail => 'ای میل';

  @override
  String get contactWebsite => 'ویب سائٹ';

  @override
  String get contactNote => 'نوٹ';

  @override
  String get contactShare => 'رابطہ شیئر کریں';

  @override
  String get productNumber => 'نمبر';

  @override
  String get productNoLookup =>
      'Ryovx Scan کے پاس نیٹ ورک تک رسائی نہیں، اس لیے یہ پروڈکٹ تلاش نہیں کرتا۔';

  @override
  String get textContent => 'اسکین شدہ متن';

  @override
  String get historyTitle => 'تاریخ';

  @override
  String get historyEmptyTitle => 'ابھی کوئی اسکین نہیں';

  @override
  String get historyEmptyBody =>
      'آپ کے اسکین یہیں، صرف اسی فون پر محفوظ ہوتے ہیں۔';

  @override
  String get historyClear => 'تاریخ صاف کریں';

  @override
  String get historyClearTitle => 'ہر محفوظ اسکین حذف کریں؟';

  @override
  String get historyClearBody => 'اسے واپس نہیں کیا جا سکتا۔';

  @override
  String get historyDeleted => 'حذف ہو گیا';

  @override
  String get historySearch => 'تلاش';

  @override
  String get historySearchHint => 'تاریخ میں تلاش کریں';

  @override
  String get historyFilterAll => 'سب';

  @override
  String get historyExport => 'برآمد کریں';

  @override
  String get historyExportCsv => 'CSV کے طور پر برآمد کریں';

  @override
  String get historyExportJson => 'JSON کے طور پر برآمد کریں';

  @override
  String historySelected(int count) {
    return '$count منتخب';
  }

  @override
  String get historyDeleteSelected => 'منتخب اسکین حذف کریں';

  @override
  String get historyNoMatch => 'اس تلاش سے کچھ نہیں ملا۔';

  @override
  String get timeJustNow => 'ابھی';

  @override
  String timeToday(String time) {
    return 'آج، $time';
  }

  @override
  String timeYesterday(String time) {
    return 'کل، $time';
  }

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsScanning => 'اسکیننگ';

  @override
  String get settingsHaptics => 'اسکین پر کمپن';

  @override
  String get settingsAutoTorch => 'کم روشنی میں فلیش تجویز کریں';

  @override
  String get settingsHistory => 'تاریخ';

  @override
  String get settingsPrivacy => 'رازداری';

  @override
  String get settingsAppearance => 'ظاہری شکل';

  @override
  String get settingsAppearanceSystem => 'سسٹم';

  @override
  String get settingsAppearanceLight => 'روشن';

  @override
  String get settingsAppearanceDark => 'گہرا';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsLanguageSystem => 'سسٹم کی زبان';

  @override
  String get settingsLegal => 'قانونی';

  @override
  String get privacyTitle => 'رازداری';

  @override
  String get eulaTitle => 'اختتامی صارف لائسنس معاہدہ';

  @override
  String get consentTitle => 'شروع کرنے سے پہلے';

  @override
  String get consentBody =>
      'Ryovx Scan کیمرے سے کوڈ پڑھتا ہے اور سب کچھ اسی فون پر رکھتا ہے۔ لائسنس کی شرائط پڑھیں، پھر جاری رکھنے کے لیے انہیں قبول کریں۔';

  @override
  String get consentReadDone => 'لائسنس پڑھ لیا';

  @override
  String get consentAgree =>
      'میں نے اختتامی صارف لائسنس معاہدہ پڑھ لیا اور قبول کرتا ہوں';

  @override
  String get consentContinue => 'جاری رکھیں';

  @override
  String get consentHint => 'جاری رکھنے کے لیے لائسنس کے آخر تک اسکرول کریں۔';

  @override
  String get privacyIntro =>
      'Ryovx Scan آپ کے فون کے کیمرے سے کوڈ پڑھتا ہے۔ جو پڑھا جاتا ہے وہ آپ کے فون پر ہی رہتا ہے۔';

  @override
  String get privacyPermission =>
      'یہ صرف ایک اجازت مانگتا ہے: کیمرہ۔ اس کے علاوہ کوئی نہیں۔';

  @override
  String get privacyNetwork =>
      'اس کے پاس نیٹ ورک کی اجازت بالکل نہیں، اس لیے یہ کچھ بھی کہیں نہیں بھیج سکتا۔ آپ خود اینڈرائیڈ کی ترتیبات میں دیکھ سکتے ہیں، جہاں ایپ کسی نیٹ ورک تک رسائی نہیں دکھاتی۔';

  @override
  String get privacyCamera =>
      'کیمرے کی فیڈ صرف کوڈ ڈھونڈنے کے لیے استعمال ہوتی ہے اور کبھی ریکارڈ یا محفوظ نہیں ہوتی۔';

  @override
  String get privacyData => 'نہ اشتہار۔ نہ تجزیات۔ نہ اکاؤنٹ۔ نہ ٹریکنگ۔';

  @override
  String get privacyHistory =>
      'اسکین کی تاریخ اسی ڈیوائس پر محفوظ ہوتی ہے، کہیں اور نہیں۔ آپ اسے ترتیبات سے حذف کر سکتے ہیں۔';

  @override
  String get aboutTitle => 'تعارف';

  @override
  String get aboutVersion => 'ورژن';

  @override
  String get aboutLicence => 'لائسنس';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ryovx Scan کو Ryovx بناتا ہے۔ یہ ایک کام کرتا ہے: کوڈ پڑھنا، تیز اور نجی طور پر۔';

  @override
  String get formatQr => 'QR کوڈ';

  @override
  String get formatCode => 'کوڈ';

  @override
  String get actionFailed => 'اس فون پر کوئی چیز اسے نہیں کھول سکتی۔';

  @override
  String get linkAddress => 'پتہ';

  @override
  String get wifiCopyPassword => 'پاس ورڈ کاپی کریں';

  @override
  String get generateTitle => 'کوڈ بنائیں';

  @override
  String get generateContent => 'مواد';

  @override
  String get generateShare => 'تصویر شیئر کریں';

  @override
  String get generateInvalid => 'یہ مواد اس فارمیٹ میں انکوڈ نہیں ہو سکتا۔';

  @override
  String get generateNote =>
      'کوڈ فون پر بنایا جاتا ہے۔ کہیں کچھ نہیں بھیجا جاتا، اور تصویر سسٹم کے شیئر شیٹ سے شیئر ہوتی ہے، تو یہ صرف وہیں جاتی ہے جہاں آپ بھیجتے ہیں۔';

  @override
  String get generateLatinOnly =>
      'یہ فارمیٹ صرف لاطینی حروف لے سکتا ہے۔ QR ہر زبان لے سکتا ہے۔';

  @override
  String get createQr => 'QR کوڈ';

  @override
  String get createBarcode => 'بارکوڈ';

  @override
  String get qrKind => 'مواد';

  @override
  String get qrLink => 'لنک';

  @override
  String get qrText => 'متن';

  @override
  String get qrWifi => 'وائی فائی نیٹ ورک';

  @override
  String get qrWifiOpen => 'کھلا';

  @override
  String get qrContact => 'رابطہ';

  @override
  String get qrEmail => 'ای میل';

  @override
  String get qrPhone => 'فون نمبر';

  @override
  String get qrSms => 'متن پیغام';

  @override
  String get qrWhatsapp => 'واٹس ایپ پیغام';

  @override
  String get qrLocation => 'مقام';

  @override
  String get qrEvent => 'کیلنڈر تقریب';

  @override
  String get qrOtp => 'یک وقتی پاس ورڈ';

  @override
  String get qrCrypto => 'بٹ کوائن پتہ';

  @override
  String get qrStyle => 'انداز';

  @override
  String get qrStylePlain => 'سفید پر سادہ سیاہ';

  @override
  String get qrStyleCustom => 'حسبِ ضرورت';

  @override
  String get qrStyleShape => 'ماڈیول کی شکل';

  @override
  String get qrStyleSquare => 'مربع';

  @override
  String get qrStyleRounded => 'گول کنارے';

  @override
  String get qrStyleDots => 'نقطے';

  @override
  String get qrStyleDiamond => 'ہیرے';

  @override
  String get qrStyleColour => 'رنگ';

  @override
  String get qrStyleGradient => 'گریڈینٹ';

  @override
  String get qrStyleLogoChoose => 'لوگو منتخب کریں';

  @override
  String get qrStyleLogoChange => 'لوگو تبدیل کریں';

  @override
  String get qrStyleLogoRemove => 'لوگو ہٹائیں';

  @override
  String get qrStyleNote =>
      'سفید پر سیاہ ہر فون پر پڑھا جاتا ہے۔ لوگو یا گریڈینٹ کوڈ کو بہتر دکھاتا ہے اور کاؤنٹر پر ریڈر روک سکتا ہے، اس لیے انہیں ان اسکرینوں اور پرنٹ کے لیے رکھیں جو آپ کے قابو میں ہیں۔';

  @override
  String get fieldFirstName => 'پہلا نام';

  @override
  String get fieldLastName => 'آخری نام';

  @override
  String get fieldSubject => 'موضوع';

  @override
  String get fieldMessage => 'پیغام';

  @override
  String get fieldLatitude => 'عرض بلد';

  @override
  String get fieldLongitude => 'طول بلد';

  @override
  String get fieldLabel => 'لیبل';

  @override
  String get fieldTitle => 'عنوان';

  @override
  String get fieldPlace => 'جگہ';

  @override
  String get fieldIssuer => 'جاری کنندہ';

  @override
  String get fieldAccount => 'اکاؤنٹ';

  @override
  String get fieldSecret => 'خفیہ کلید';

  @override
  String get fieldAmount => 'رقم';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String eulaVersion(String version) {
    return 'ورژن $version';
  }
}
