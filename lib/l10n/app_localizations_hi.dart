// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'कैमरा किसी कोड पर रखें';

  @override
  String resultAnnounce(String text) {
    return 'स्कैन हुआ: $text';
  }

  @override
  String get batchOn => 'बैच मोड';

  @override
  String get batchOff => 'बैच मोड चालू';

  @override
  String batchCount(int count) {
    return '$count स्कैन हुए';
  }

  @override
  String get batchDuplicate => 'पहले से बैच में है';

  @override
  String get batchTitle => 'बैच';

  @override
  String get batchEmpty => 'इस बैच में अभी कुछ स्कैन नहीं हुआ।';

  @override
  String get batchCopyAll => 'सब कॉपी करें';

  @override
  String get batchShareAll => 'सब शेयर करें';

  @override
  String get batchClear => 'बैच खाली करें';

  @override
  String get scanLowLight => 'रोशनी कम है? फ़्लैश चालू करें।';

  @override
  String get scanLowLightAction => 'चालू करें';

  @override
  String get scanTorchOn => 'फ़्लैश चालू करें';

  @override
  String get scanTorchOff => 'फ़्लैश बंद करें';

  @override
  String get scanSwitchCamera => 'कैमरा बदलें';

  @override
  String get scanFromImage => 'किसी तस्वीर से स्कैन करें';

  @override
  String get scanImageNoCode => 'उस तस्वीर में कोई कोड नहीं मिला।';

  @override
  String get scanImageFailed => 'वह तस्वीर खुल नहीं सकी।';

  @override
  String get cameraDeniedTitle => 'कैमरे की अनुमति बंद है';

  @override
  String get cameraDeniedBody =>
      'कोड पढ़ने के लिए Ryovx Scan को कैमरा चाहिए। यह जो देखता है उसे कभी रिकॉर्ड या अपलोड नहीं करता।';

  @override
  String get cameraDeniedAction => 'सेटिंग्स खोलें';

  @override
  String get cameraFailedTitle => 'कैमरा शुरू नहीं हुआ';

  @override
  String get cameraFailedBody =>
      'कैमरा इस्तेमाल करने वाला कोई दूसरा ऐप बंद करें, फिर दोबारा कोशिश करें।';

  @override
  String get retry => 'दोबारा कोशिश करें';

  @override
  String get typeLink => 'लिंक';

  @override
  String get typeWifi => 'वाई-फ़ाई नेटवर्क';

  @override
  String get typeContact => 'संपर्क';

  @override
  String get typeEmail => 'ईमेल पता';

  @override
  String get typePhone => 'फ़ोन नंबर';

  @override
  String get typeSms => 'टेक्स्ट संदेश';

  @override
  String get typeLocation => 'जगह';

  @override
  String get typeProduct => 'प्रोडक्ट कोड';

  @override
  String get typeText => 'टेक्स्ट';

  @override
  String get actionCopy => 'कॉपी';

  @override
  String get actionCopied => 'कॉपी हो गया';

  @override
  String get actionShare => 'शेयर';

  @override
  String get actionShareCode => 'कोड को तस्वीर के रूप में शेयर करें';

  @override
  String get actionOpen => 'खोलें';

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionDelete => 'हटाएँ';

  @override
  String get actionCall => 'कॉल करें';

  @override
  String get actionSendMessage => 'संदेश भेजें';

  @override
  String get actionSendEmail => 'ईमेल भेजें';

  @override
  String get actionOpenMaps => 'मैप में खोलें';

  @override
  String get actionOpenLink => 'लिंक खोलें';

  @override
  String get linkConfirmTitle => 'यह लिंक खोलें?';

  @override
  String get linkConfirmBody =>
      'आप यह पता ब्राउज़र में खोलने के लिए Ryovx Scan से बाहर जा रहे हैं।';

  @override
  String get linkInsecure =>
      'यह पता एन्क्रिप्ट नहीं है। इस पर भेजी गई हर चीज़ रास्ते में पढ़ी जा सकती है।';

  @override
  String get wifiNetwork => 'नेटवर्क';

  @override
  String get wifiPassword => 'पासवर्ड';

  @override
  String get wifiSecurity => 'सुरक्षा';

  @override
  String get wifiHidden => 'छिपा हुआ नेटवर्क';

  @override
  String get wifiOpenNetwork => 'खुला, कोई पासवर्ड नहीं';

  @override
  String get wifiShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get wifiHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get wifiOpenSettings => 'वाई-फ़ाई सेटिंग्स खोलें';

  @override
  String get contactOrganization => 'संस्था';

  @override
  String get contactJobTitle => 'पद';

  @override
  String get contactPhone => 'फ़ोन';

  @override
  String get contactEmail => 'ईमेल';

  @override
  String get contactWebsite => 'वेबसाइट';

  @override
  String get contactNote => 'नोट';

  @override
  String get contactShare => 'संपर्क शेयर करें';

  @override
  String get productNumber => 'नंबर';

  @override
  String get productNoLookup =>
      'Ryovx Scan के पास नेटवर्क की पहुँच नहीं है, इसलिए यह प्रोडक्ट नहीं खोजता।';

  @override
  String get textContent => 'स्कैन किया गया टेक्स्ट';

  @override
  String get historyTitle => 'इतिहास';

  @override
  String get historyEmptyTitle => 'अभी कोई स्कैन नहीं';

  @override
  String get historyEmptyBody =>
      'आपके स्कैन यहीं, सिर्फ़ इसी फ़ोन पर सहेजे जाते हैं।';

  @override
  String get historyClear => 'इतिहास साफ़ करें';

  @override
  String get historyClearTitle => 'हर सहेजा स्कैन हटाएँ?';

  @override
  String get historyClearBody => 'इसे वापस नहीं किया जा सकता।';

  @override
  String get historyDeleted => 'हट गया';

  @override
  String get historySearch => 'खोजें';

  @override
  String get historySearchHint => 'इतिहास में खोजें';

  @override
  String get historyFilterAll => 'सब';

  @override
  String get historyExport => 'एक्सपोर्ट';

  @override
  String get historyExportCsv => 'CSV के रूप में एक्सपोर्ट करें';

  @override
  String get historyExportJson => 'JSON के रूप में एक्सपोर्ट करें';

  @override
  String historySelected(int count) {
    return '$count चुने गए';
  }

  @override
  String get historyDeleteSelected => 'चुने हुए स्कैन हटाएँ';

  @override
  String get historyNoMatch => 'उस खोज से कुछ नहीं मिला।';

  @override
  String get timeJustNow => 'अभी';

  @override
  String timeToday(String time) {
    return 'आज, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'कल, $time';
  }

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsScanning => 'स्कैनिंग';

  @override
  String get settingsHaptics => 'स्कैन पर कंपन';

  @override
  String get settingsAutoTorch => 'कम रोशनी में फ़्लैश सुझाएँ';

  @override
  String get settingsHistory => 'इतिहास';

  @override
  String get settingsPrivacy => 'गोपनीयता';

  @override
  String get settingsAppearance => 'रूप';

  @override
  String get settingsAppearanceSystem => 'सिस्टम';

  @override
  String get settingsAppearanceLight => 'हल्का';

  @override
  String get settingsAppearanceDark => 'गहरा';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageSystem => 'सिस्टम की भाषा';

  @override
  String get settingsLegal => 'कानूनी';

  @override
  String get privacyTitle => 'गोपनीयता';

  @override
  String get eulaTitle => 'अंतिम उपयोगकर्ता लाइसेंस अनुबंध';

  @override
  String get consentTitle => 'शुरू करने से पहले';

  @override
  String get consentBody =>
      'Ryovx Scan कैमरे से कोड पढ़ता है और सब कुछ इसी फ़ोन पर रखता है। लाइसेंस की शर्तें पढ़ें, फिर आगे बढ़ने के लिए उन्हें स्वीकार करें।';

  @override
  String get consentReadDone => 'लाइसेंस पढ़ लिया';

  @override
  String get consentAgree =>
      'मैंने अंतिम उपयोगकर्ता लाइसेंस अनुबंध पढ़ लिया है और स्वीकार करता हूँ';

  @override
  String get consentContinue => 'आगे बढ़ें';

  @override
  String get consentHint => 'आगे बढ़ने के लिए लाइसेंस के अंत तक स्क्रॉल करें।';

  @override
  String get privacyIntro =>
      'Ryovx Scan आपके फ़ोन के कैमरे से कोड पढ़ता है। जो पढ़ा जाता है वह आपके फ़ोन पर ही रहता है।';

  @override
  String get privacyPermission =>
      'यह सिर्फ़ एक अनुमति माँगता है: कैमरा। इसके अलावा कोई नहीं।';

  @override
  String get privacyNetwork =>
      'इसके पास नेटवर्क की अनुमति बिल्कुल नहीं है, इसलिए यह कुछ भी कहीं नहीं भेज सकता। आप इसे Android सेटिंग्स में खुद देख सकते हैं, जहाँ ऐप किसी नेटवर्क की पहुँच नहीं दिखाता।';

  @override
  String get privacyCamera =>
      'कैमरे की फ़ीड सिर्फ़ कोड खोजने के लिए इस्तेमाल होती है और कभी रिकॉर्ड या सहेजी नहीं जाती।';

  @override
  String get privacyData => 'न विज्ञापन। न एनालिटिक्स। न खाता। न ट्रैकिंग।';

  @override
  String get privacyHistory =>
      'स्कैन का इतिहास इसी डिवाइस पर रहता है, कहीं और नहीं। आप इसे सेटिंग्स से हटा सकते हैं।';

  @override
  String get aboutTitle => 'परिचय';

  @override
  String get aboutVersion => 'संस्करण';

  @override
  String get aboutLicence => 'लाइसेंस';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ryovx Scan, Ryovx बनाता है। यह एक काम करता है: कोड पढ़ना, तेज़ और निजी तौर पर।';

  @override
  String get formatQr => 'QR कोड';

  @override
  String get formatCode => 'कोड';

  @override
  String get actionFailed => 'इस फ़ोन पर कोई चीज़ इसे नहीं खोल सकती।';

  @override
  String get linkAddress => 'पता';

  @override
  String get wifiCopyPassword => 'पासवर्ड कॉपी करें';

  @override
  String get generateTitle => 'कोड बनाएँ';

  @override
  String get generateContent => 'सामग्री';

  @override
  String get generateShare => 'तस्वीर शेयर करें';

  @override
  String get generateInvalid =>
      'यह सामग्री इस फ़ॉर्मैट में एन्कोड नहीं हो सकती।';

  @override
  String get generateNote =>
      'कोड फ़ोन पर ही बनाया जाता है। कहीं कुछ नहीं भेजा जाता, और तस्वीर सिस्टम के शेयर शीट से शेयर होती है, इसलिए यह सिर्फ़ वहीं जाती है जहाँ आप भेजते हैं।';

  @override
  String get generateLatinOnly =>
      'यह फ़ॉर्मैट सिर्फ़ लैटिन अक्षर ले सकता है। QR हर भाषा ले सकता है।';

  @override
  String get createQr => 'QR कोड';

  @override
  String get createBarcode => 'बारकोड';

  @override
  String get qrKind => 'सामग्री';

  @override
  String get qrLink => 'लिंक';

  @override
  String get qrText => 'टेक्स्ट';

  @override
  String get qrWifi => 'वाई-फ़ाई नेटवर्क';

  @override
  String get qrWifiOpen => 'खुला';

  @override
  String get qrContact => 'संपर्क';

  @override
  String get qrEmail => 'ईमेल';

  @override
  String get qrPhone => 'फ़ोन नंबर';

  @override
  String get qrSms => 'टेक्स्ट संदेश';

  @override
  String get qrWhatsapp => 'व्हाट्सऐप संदेश';

  @override
  String get qrLocation => 'जगह';

  @override
  String get qrEvent => 'कैलेंडर इवेंट';

  @override
  String get qrOtp => 'एक बार का पासवर्ड';

  @override
  String get qrCrypto => 'बिटकॉइन पता';

  @override
  String get qrStyle => 'शैली';

  @override
  String get qrStylePlain => 'सफ़ेद पर सादा काला';

  @override
  String get qrStyleCustom => 'अपना';

  @override
  String get qrStyleShape => 'मॉड्यूल का आकार';

  @override
  String get qrStyleSquare => 'चौकोर';

  @override
  String get qrStyleRounded => 'गोल';

  @override
  String get qrStyleDots => 'बिंदु';

  @override
  String get qrStyleDiamond => 'हीरे';

  @override
  String get qrStyleColour => 'रंग';

  @override
  String get qrStyleGradient => 'ग्रेडिएंट';

  @override
  String get qrStyleLogoChoose => 'लोगो चुनें';

  @override
  String get qrStyleLogoChange => 'लोगो बदलें';

  @override
  String get qrStyleLogoRemove => 'लोगो हटाएँ';

  @override
  String get qrStyleNote =>
      'सफ़ेद पर काला हर फ़ोन पर पढ़ा जाता है। लोगो या ग्रेडिएंट कोड को बेहतर दिखाता है और काउंटर पर रीडर रोक सकता है, इसलिए इन्हें उन स्क्रीन और प्रिंट के लिए रखें जो आपके काबू में हों।';

  @override
  String get fieldFirstName => 'पहला नाम';

  @override
  String get fieldLastName => 'अंतिम नाम';

  @override
  String get fieldSubject => 'विषय';

  @override
  String get fieldMessage => 'संदेश';

  @override
  String get fieldLatitude => 'अक्षांश';

  @override
  String get fieldLongitude => 'देशांतर';

  @override
  String get fieldLabel => 'लेबल';

  @override
  String get fieldTitle => 'शीर्षक';

  @override
  String get fieldPlace => 'जगह';

  @override
  String get fieldIssuer => 'जारीकर्ता';

  @override
  String get fieldAccount => 'खाता';

  @override
  String get fieldSecret => 'गुप्त कुंजी';

  @override
  String get fieldAmount => 'रकम';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String eulaVersion(String version) {
    return 'संस्करण $version';
  }
}
