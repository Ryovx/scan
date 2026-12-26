// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'وجّه الكاميرا نحو الرمز';

  @override
  String resultAnnounce(String text) {
    return 'تم قراءة $text';
  }

  @override
  String get batchOn => 'وضع الدفعة';

  @override
  String get batchOff => 'وضع الدفعة مفعّل';

  @override
  String batchCount(int count) {
    return '$count مقروء';
  }

  @override
  String get batchDuplicate => 'موجود في الدفعة بالفعل';

  @override
  String get batchTitle => 'الدفعة';

  @override
  String get batchEmpty => 'لا شيء في هذه الدفعة بعد.';

  @override
  String get batchCopyAll => 'انسخ الكل';

  @override
  String get batchShareAll => 'شارك الكل';

  @override
  String get batchClear => 'أفرغ الدفعة';

  @override
  String get scanLowLight => 'الإضاءة خفيفة؟ شغّل الفلاش.';

  @override
  String get scanLowLightAction => 'تشغيل';

  @override
  String get scanTorchOn => 'تشغيل الفلاش';

  @override
  String get scanTorchOff => 'إطفاء الفلاش';

  @override
  String get scanSwitchCamera => 'تبديل الكاميرا';

  @override
  String get scanFromImage => 'المسح من صورة';

  @override
  String get scanImageNoCode => 'لا يوجد رمز في هذه الصورة.';

  @override
  String get scanImageFailed => 'تعذّر فتح هذه الصورة.';

  @override
  String get cameraDeniedTitle => 'إذن الكاميرا مغلق';

  @override
  String get cameraDeniedBody =>
      'يحتاج Ryovx Scan إلى الكاميرا لقراءة الرموز، ولا يسجّل ما تراه ولا يرفعه.';

  @override
  String get cameraDeniedAction => 'فتح الإعدادات';

  @override
  String get cameraFailedTitle => 'لم تعمل الكاميرا';

  @override
  String get cameraFailedBody =>
      'أغلق أي تطبيق آخر يستخدم الكاميرا، ثم حاول مرة أخرى.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get typeLink => 'رابط';

  @override
  String get typeWifi => 'شبكة Wi-Fi';

  @override
  String get typeContact => 'جهة اتصال';

  @override
  String get typeEmail => 'بريد إلكتروني';

  @override
  String get typePhone => 'رقم هاتف';

  @override
  String get typeSms => 'رسالة نصية';

  @override
  String get typeLocation => 'موقع';

  @override
  String get typeProduct => 'رمز منتج';

  @override
  String get typeText => 'نص';

  @override
  String get actionCopy => 'نسخ';

  @override
  String get actionCopied => 'تم النسخ';

  @override
  String get actionShare => 'مشاركة';

  @override
  String get actionShareCode => 'شارك الرمز كصورة';

  @override
  String get actionOpen => 'فتح';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionCall => 'اتصال';

  @override
  String get actionSendMessage => 'إرسال رسالة';

  @override
  String get actionSendEmail => 'إرسال بريد';

  @override
  String get actionOpenMaps => 'فتح في الخرائط';

  @override
  String get actionOpenLink => 'فتح الرابط';

  @override
  String get linkConfirmTitle => 'فتح هذا الرابط؟';

  @override
  String get linkConfirmBody =>
      'ستخرج من Ryovx Scan لفتح هذا العنوان في المتصفح.';

  @override
  String get linkInsecure =>
      'هذا العنوان غير مشفّر، وأي شيء يُرسل عبره يمكن قراءته في الطريق.';

  @override
  String get wifiNetwork => 'الشبكة';

  @override
  String get wifiPassword => 'كلمة المرور';

  @override
  String get wifiSecurity => 'الحماية';

  @override
  String get wifiHidden => 'شبكة مخفية';

  @override
  String get wifiOpenNetwork => 'مفتوحة، بلا كلمة مرور';

  @override
  String get wifiShowPassword => 'إظهار كلمة المرور';

  @override
  String get wifiHidePassword => 'إخفاء كلمة المرور';

  @override
  String get wifiOpenSettings => 'فتح إعدادات Wi-Fi';

  @override
  String get contactOrganization => 'جهة العمل';

  @override
  String get contactJobTitle => 'المسمى الوظيفي';

  @override
  String get contactPhone => 'الهاتف';

  @override
  String get contactEmail => 'البريد';

  @override
  String get contactWebsite => 'الموقع';

  @override
  String get contactNote => 'ملاحظة';

  @override
  String get contactShare => 'مشاركة جهة الاتصال';

  @override
  String get productNumber => 'الرقم';

  @override
  String get productNoLookup =>
      'لا يملك Ryovx Scan اتصالًا بالشبكة، لذلك لا يبحث عن بيانات المنتجات.';

  @override
  String get textContent => 'النص الممسوح';

  @override
  String get historyTitle => 'السجل';

  @override
  String get historyEmptyTitle => 'لا توجد عمليات مسح بعد';

  @override
  String get historyEmptyBody =>
      'تُحفظ الرموز التي تمسحها هنا، على هذا الهاتف فقط.';

  @override
  String get historyClear => 'مسح السجل';

  @override
  String get historyClearTitle => 'حذف كل ما حُفظ في السجل؟';

  @override
  String get historyClearBody => 'لا يمكن التراجع عن هذا.';

  @override
  String get historyDeleted => 'تم الحذف';

  @override
  String get historySearch => 'بحث';

  @override
  String get historySearchHint => 'ابحث في السجل';

  @override
  String get historyFilterAll => 'الكل';

  @override
  String get historyExport => 'تصدير';

  @override
  String get historyExportCsv => 'تصدير CSV';

  @override
  String get historyExportJson => 'تصدير JSON';

  @override
  String historySelected(int count) {
    return '$count محدد';
  }

  @override
  String get historyDeleteSelected => 'احذف المقروء المحدد';

  @override
  String get historyNoMatch => 'لا شيء يطابق هذا البحث.';

  @override
  String get timeJustNow => 'الآن';

  @override
  String timeToday(String time) {
    return 'اليوم، $time';
  }

  @override
  String timeYesterday(String time) {
    return 'أمس، $time';
  }

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsScanning => 'المسح';

  @override
  String get settingsHaptics => 'اهتزاز عند المسح';

  @override
  String get settingsAutoTorch => 'اقتراح الفلاش عند ضعف الإضاءة';

  @override
  String get settingsHistory => 'السجل';

  @override
  String get settingsPrivacy => 'الخصوصية';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsAppearanceSystem => 'النظام';

  @override
  String get settingsAppearanceLight => 'فاتح';

  @override
  String get settingsAppearanceDark => 'داكن';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة النظام';

  @override
  String get settingsLegal => 'الشروط';

  @override
  String get privacyTitle => 'الخصوصية';

  @override
  String get eulaTitle => 'اتفاقية ترخيص المستخدم النهائي';

  @override
  String get consentTitle => 'قبل أن تبدأ';

  @override
  String get consentBody =>
      'يقرأ Ryovx Scan الرموز بالكاميرا ويحفظ كل شيء على هذا الهاتف. اقرأ شروط الترخيص ثم وافق عليها للمتابعة.';

  @override
  String get consentReadDone => 'تمت قراءة الترخيص';

  @override
  String get consentAgree => 'قرأت اتفاقية ترخيص المستخدم النهائي وأوافق عليها';

  @override
  String get consentContinue => 'متابعة';

  @override
  String get consentHint => 'مرّر حتى نهاية الترخيص للمتابعة.';

  @override
  String get privacyIntro =>
      'يقرأ Ryovx Scan الرموز بكاميرا هاتفك، وما يقرأه يبقى على هاتفك.';

  @override
  String get privacyPermission =>
      'يطلب التطبيق إذنًا واحدًا فقط: الكاميرا، ولا يطلب غيره.';

  @override
  String get privacyNetwork =>
      'لا يملك التطبيق إذن الشبكة إطلاقًا، فلا يستطيع إرسال أي شيء إلى أي مكان. يمكنك التحقق من ذلك بنفسك في إعدادات أندرويد، حيث لا يظهر له أي وصول إلى الشبكة.';

  @override
  String get privacyCamera =>
      'تُستخدم صورة الكاميرا للعثور على الرموز فقط، ولا تُسجَّل ولا تُحفظ.';

  @override
  String get privacyData => 'لا إعلانات، ولا تحليلات، ولا حساب، ولا تتبّع.';

  @override
  String get privacyHistory =>
      'يُحفظ سجل المسح على هذا الجهاز وحده، ويمكنك حذفه من الإعدادات.';

  @override
  String get aboutTitle => 'حول التطبيق';

  @override
  String get aboutVersion => 'الإصدار';

  @override
  String get aboutLicence => 'الترخيص';

  @override
  String get aboutLicenceValue => 'رخصة جنو العمومية العامة، الإصدار 3.0';

  @override
  String get aboutBody =>
      'Ryovx Scan من تطوير Ryovx، ويفعل شيئًا واحدًا: يقرأ الرموز بسرعة وبخصوصية.';

  @override
  String get formatQr => 'رمز QR';

  @override
  String get formatCode => 'رمز';

  @override
  String get actionFailed => 'لا يوجد تطبيق على هذا الهاتف يمكنه فتح ذلك.';

  @override
  String get linkAddress => 'العنوان';

  @override
  String get wifiCopyPassword => 'نسخ كلمة المرور';

  @override
  String get generateTitle => 'إنشاء رمز';

  @override
  String get generateContent => 'المحتوى';

  @override
  String get generateShare => 'مشاركة الصورة';

  @override
  String get generateInvalid => 'هذا المحتوى لا يمكن ترميزه في هذا النوع.';

  @override
  String get generateNote =>
      'يُرسم الرمز على الهاتف، ولا يُرسل إلى أي مكان، وتُشارك الصورة عبر قائمة المشاركة في النظام، فلا تذهب إلا إلى حيث ترسلها.';

  @override
  String get generateLatinOnly =>
      'هذا النوع يحمل حروفًا لاتينية فقط. أما QR فيحمل كل اللغات.';

  @override
  String get createQr => 'رمز QR';

  @override
  String get createBarcode => 'باركود';

  @override
  String get qrKind => 'المحتوى';

  @override
  String get qrLink => 'رابط';

  @override
  String get qrText => 'نص';

  @override
  String get qrWifi => 'شبكة واي فاي';

  @override
  String get qrWifiOpen => 'مفتوحة';

  @override
  String get qrContact => 'جهة اتصال';

  @override
  String get qrEmail => 'بريد إلكتروني';

  @override
  String get qrPhone => 'رقم هاتف';

  @override
  String get qrSms => 'رسالة نصية';

  @override
  String get qrWhatsapp => 'رسالة واتساب';

  @override
  String get qrLocation => 'موقع';

  @override
  String get qrEvent => 'موعد في التقويم';

  @override
  String get qrOtp => 'كلمة مرور لمرة واحدة';

  @override
  String get qrCrypto => 'عنوان بيتكوين';

  @override
  String get qrStyle => 'التصميم';

  @override
  String get qrStylePlain => 'أسود على أبيض';

  @override
  String get qrStyleCustom => 'مخصص';

  @override
  String get qrStyleShape => 'شكل المربعات';

  @override
  String get qrStyleSquare => 'مربعات';

  @override
  String get qrStyleRounded => 'زوايا دائرية';

  @override
  String get qrStyleDots => 'نقاط';

  @override
  String get qrStyleDiamond => 'معينات';

  @override
  String get qrStyleColour => 'اللون';

  @override
  String get qrStyleGradient => 'تدرج لوني';

  @override
  String get qrStyleLogoChoose => 'اختر شعارًا';

  @override
  String get qrStyleLogoChange => 'غيّر الشعار';

  @override
  String get qrStyleLogoRemove => 'أزل الشعار';

  @override
  String get qrStyleNote =>
      'الأسود على الأبيض يُقرأ على كل هاتف. الشعار أو التدرج يجعل الرمز أجمل وقد يمنع قارئًا في المتجر من قراءته، فاحتفظ بهما للشاشات وللطباعة التي تتحكم بها.';

  @override
  String get fieldFirstName => 'الاسم الأول';

  @override
  String get fieldLastName => 'اسم العائلة';

  @override
  String get fieldSubject => 'الموضوع';

  @override
  String get fieldMessage => 'الرسالة';

  @override
  String get fieldLatitude => 'خط العرض';

  @override
  String get fieldLongitude => 'خط الطول';

  @override
  String get fieldLabel => 'التسمية';

  @override
  String get fieldTitle => 'العنوان';

  @override
  String get fieldPlace => 'المكان';

  @override
  String get fieldIssuer => 'الجهة';

  @override
  String get fieldAccount => 'الحساب';

  @override
  String get fieldSecret => 'المفتاح السري';

  @override
  String get fieldAmount => 'المبلغ';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String eulaVersion(String version) {
    return 'الإصدار $version';
  }
}
