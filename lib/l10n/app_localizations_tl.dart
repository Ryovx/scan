// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tagalog (`tl`).
class AppLocalizationsTl extends AppLocalizations {
  AppLocalizationsTl([String locale = 'tl']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'Itutok ang camera sa isang code';

  @override
  String resultAnnounce(String text) {
    return 'Na-scan ang $text';
  }

  @override
  String get batchOn => 'Batch mode';

  @override
  String get batchOff => 'Naka-on ang batch mode';

  @override
  String batchCount(int count) {
    return '$count na-scan';
  }

  @override
  String get batchDuplicate => 'Nasa batch na ito';

  @override
  String get batchTitle => 'Batch';

  @override
  String get batchEmpty => 'Wala pang na-scan sa batch na ito.';

  @override
  String get batchCopyAll => 'Kopyahin lahat';

  @override
  String get batchShareAll => 'Ibahagi lahat';

  @override
  String get batchClear => 'I-empty ang batch';

  @override
  String get scanLowLight => 'Madilim? Buksan ang flash.';

  @override
  String get scanLowLightAction => 'Buksan';

  @override
  String get scanTorchOn => 'Buksan ang flash';

  @override
  String get scanTorchOff => 'Patayin ang flash';

  @override
  String get scanSwitchCamera => 'Palitan ang camera';

  @override
  String get scanFromImage => 'Mag-scan mula sa larawan';

  @override
  String get scanImageNoCode => 'Walang code na nakita sa larawang iyon.';

  @override
  String get scanImageFailed => 'Hindi mabuksan ang larawang iyon.';

  @override
  String get cameraDeniedTitle => 'Naka-off ang access sa camera';

  @override
  String get cameraDeniedBody =>
      'Kailangan ng Ryovx Scan ang camera para makabasa ng code. Hindi nito kailanman nire-record o ina-upload ang nakikita nito.';

  @override
  String get cameraDeniedAction => 'Buksan ang settings';

  @override
  String get cameraFailedTitle => 'Hindi nag-start ang camera';

  @override
  String get cameraFailedBody =>
      'Isara ang ibang app na gumagamit ng camera, pagkatapos subukan muli.';

  @override
  String get retry => 'Subukan muli';

  @override
  String get typeLink => 'Link';

  @override
  String get typeWifi => 'Wi-Fi network';

  @override
  String get typeContact => 'Contact';

  @override
  String get typeEmail => 'Email address';

  @override
  String get typePhone => 'Numero ng telepono';

  @override
  String get typeSms => 'Text message';

  @override
  String get typeLocation => 'Lokasyon';

  @override
  String get typeProduct => 'Product code';

  @override
  String get typeText => 'Text';

  @override
  String get actionCopy => 'Kopyahin';

  @override
  String get actionCopied => 'Nakopya';

  @override
  String get actionShare => 'Ibahagi';

  @override
  String get actionShareCode => 'Ibahagi ang code bilang larawan';

  @override
  String get actionOpen => 'Buksan';

  @override
  String get actionCancel => 'Kanselahin';

  @override
  String get actionDelete => 'Burahin';

  @override
  String get actionCall => 'Tumawag';

  @override
  String get actionSendMessage => 'Magpadala ng mensahe';

  @override
  String get actionSendEmail => 'Magpadala ng email';

  @override
  String get actionOpenMaps => 'Buksan sa maps';

  @override
  String get actionOpenLink => 'Buksan ang link';

  @override
  String get linkConfirmTitle => 'Buksan ang link na ito?';

  @override
  String get linkConfirmBody =>
      'Aalis ka sa Ryovx Scan para buksan ang address na ito sa browser mo.';

  @override
  String get linkInsecure =>
      'Hindi naka-encrypt ang address na ito. Mababasa sa daan ang anumang ipinadala dito.';

  @override
  String get wifiNetwork => 'Network';

  @override
  String get wifiPassword => 'Password';

  @override
  String get wifiSecurity => 'Seguridad';

  @override
  String get wifiHidden => 'Nakatagong network';

  @override
  String get wifiOpenNetwork => 'Bukas, walang password';

  @override
  String get wifiShowPassword => 'Ipakita ang password';

  @override
  String get wifiHidePassword => 'Itago ang password';

  @override
  String get wifiOpenSettings => 'Buksan ang Wi-Fi settings';

  @override
  String get contactOrganization => 'Organisasyon';

  @override
  String get contactJobTitle => 'Tungkulin';

  @override
  String get contactPhone => 'Telepono';

  @override
  String get contactEmail => 'Email';

  @override
  String get contactWebsite => 'Website';

  @override
  String get contactNote => 'Tala';

  @override
  String get contactShare => 'Ibahagi ang contact';

  @override
  String get productNumber => 'Numero';

  @override
  String get productNoLookup =>
      'Walang access sa network ang Ryovx Scan, kaya hindi ito naghahanap ng produkto.';

  @override
  String get textContent => 'Na-scan na text';

  @override
  String get historyTitle => 'Kasaysayan';

  @override
  String get historyEmptyTitle => 'Wala pang scan';

  @override
  String get historyEmptyBody =>
      'Naka-save dito sa teleponong ito lang ang mga scan mo.';

  @override
  String get historyClear => 'Burahin ang kasaysayan';

  @override
  String get historyClearTitle => 'Burahin ang lahat ng naka-save na scan?';

  @override
  String get historyClearBody => 'Hindi na ito maibabalik.';

  @override
  String get historyDeleted => 'Nabura';

  @override
  String get historySearch => 'Maghanap';

  @override
  String get historySearchHint => 'Maghanap sa kasaysayan';

  @override
  String get historyFilterAll => 'Lahat';

  @override
  String get historyExport => 'I-export';

  @override
  String get historyExportCsv => 'I-export bilang CSV';

  @override
  String get historyExportJson => 'I-export bilang JSON';

  @override
  String historySelected(int count) {
    return '$count ang napili';
  }

  @override
  String get historyDeleteSelected => 'Burahin ang mga napiling scan';

  @override
  String get historyNoMatch => 'Walang tumugma sa paghahanap na iyon.';

  @override
  String get timeJustNow => 'Ngayon lang';

  @override
  String timeToday(String time) {
    return 'Ngayon, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'Kahapon, $time';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsScanning => 'Pag-scan';

  @override
  String get settingsHaptics => 'Vibrate kapag may scan';

  @override
  String get settingsAutoTorch => 'Imungkahi ang flash kapag madilim';

  @override
  String get settingsHistory => 'Kasaysayan';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsAppearance => 'Itsura';

  @override
  String get settingsAppearanceSystem => 'System';

  @override
  String get settingsAppearanceLight => 'Maliwanag';

  @override
  String get settingsAppearanceDark => 'Madilim';

  @override
  String get settingsLanguage => 'Wika';

  @override
  String get settingsLanguageSystem => 'Wika ng system';

  @override
  String get settingsLegal => 'Legal';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get eulaTitle => 'Kasunduan sa Lisensya ng End User';

  @override
  String get consentTitle => 'Bago magsimula';

  @override
  String get consentBody =>
      'Nagbabasa ang Ryovx Scan ng code gamit ang camera at inilalagay ang lahat sa teleponong ito. Basahin ang mga tuntunin ng lisensya, pagkatapos tanggapin ang mga ito para magpatuloy.';

  @override
  String get consentReadDone => 'Nabasa ang lisensya';

  @override
  String get consentAgree =>
      'Nabasa ko at tinatanggap ko ang Kasunduan sa Lisensya ng End User';

  @override
  String get consentContinue => 'Magpatuloy';

  @override
  String get consentHint =>
      'Mag-scroll hanggang sa dulo ng lisensya para magpatuloy.';

  @override
  String get privacyIntro =>
      'Nagbabasa ang Ryovx Scan ng code gamit ang camera ng telepono mo. Nananatili sa telepono mo ang nababasa nito.';

  @override
  String get privacyPermission =>
      'Isang pahintulot lang ang hinihingi nito: Camera. Wala nang iba.';

  @override
  String get privacyNetwork =>
      'Wala itong pahintulot sa network, kaya wala itong maipapadala kahit saan. Makikita mo ito mismo sa settings ng Android, kung saan walang nakalistang network access ang app.';

  @override
  String get privacyCamera =>
      'Ginagamit ang camera para humanap ng code at hindi ito kailanman nire-record o nise-save.';

  @override
  String get privacyData =>
      'Walang ads. Walang analytics. Walang account. Walang tracking.';

  @override
  String get privacyHistory =>
      'Naka-save sa device na ito lang ang kasaysayan ng scan. Mabubura mo ito sa Settings.';

  @override
  String get aboutTitle => 'Tungkol';

  @override
  String get aboutVersion => 'Bersyon';

  @override
  String get aboutLicence => 'Lisensya';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ginawa ng Ryovx ang Ryovx Scan. Isang bagay lang ang ginagawa nito: nagbabasa ng code, mabilis at pribado.';

  @override
  String get formatQr => 'QR code';

  @override
  String get formatCode => 'Code';

  @override
  String get actionFailed => 'Walang makakabukas niyan sa teleponong ito.';

  @override
  String get linkAddress => 'Address';

  @override
  String get wifiCopyPassword => 'Kopyahin ang password';

  @override
  String get generateTitle => 'Gumawa ng code';

  @override
  String get generateContent => 'Nilalaman';

  @override
  String get generateShare => 'Ibahagi ang larawan';

  @override
  String get generateInvalid =>
      'Hindi ma-encode ang nilalamang iyan sa format na ito.';

  @override
  String get generateNote =>
      'Ginagawa ang code sa telepono. Walang ipinapadala kahit saan, at ibinabahagi ang larawan sa share sheet ng system, kaya pupunta lang ito kung saan mo ipadala.';

  @override
  String get generateLatinOnly =>
      'Latin na character lang ang kaya ng format na ito. Kaya ng QR ang lahat ng wika.';

  @override
  String get createQr => 'QR code';

  @override
  String get createBarcode => 'Barcode';

  @override
  String get qrKind => 'Nilalaman';

  @override
  String get qrLink => 'Link';

  @override
  String get qrText => 'Text';

  @override
  String get qrWifi => 'Wi-Fi network';

  @override
  String get qrWifiOpen => 'Bukas';

  @override
  String get qrContact => 'Contact';

  @override
  String get qrEmail => 'Email';

  @override
  String get qrPhone => 'Numero ng telepono';

  @override
  String get qrSms => 'Text message';

  @override
  String get qrWhatsapp => 'Mensahe sa WhatsApp';

  @override
  String get qrLocation => 'Lokasyon';

  @override
  String get qrEvent => 'Event sa kalendaryo';

  @override
  String get qrOtp => 'One-time password';

  @override
  String get qrCrypto => 'Bitcoin address';

  @override
  String get qrStyle => 'Istilo';

  @override
  String get qrStylePlain => 'Itim sa puti';

  @override
  String get qrStyleCustom => 'Sarili';

  @override
  String get qrStyleShape => 'Hugis ng module';

  @override
  String get qrStyleSquare => 'Parisukat';

  @override
  String get qrStyleRounded => 'Bilog ang sulok';

  @override
  String get qrStyleDots => 'Tuldok';

  @override
  String get qrStyleDiamond => 'Diyamante';

  @override
  String get qrStyleColour => 'Kulay';

  @override
  String get qrStyleGradient => 'Gradient';

  @override
  String get qrStyleLogoChoose => 'Pumili ng logo';

  @override
  String get qrStyleLogoChange => 'Palitan ang logo';

  @override
  String get qrStyleLogoRemove => 'Alisin ang logo';

  @override
  String get qrStyleNote =>
      'Nababasa ang itim sa puti sa lahat ng telepono. Pinapaganda ng logo o gradient ang code at maaaring hadlangan ang reader sa counter, kaya itabi ang mga ito para sa screen at print na kontrolado mo.';

  @override
  String get fieldFirstName => 'Pangalan';

  @override
  String get fieldLastName => 'Apelyido';

  @override
  String get fieldSubject => 'Paksa';

  @override
  String get fieldMessage => 'Mensahe';

  @override
  String get fieldLatitude => 'Latitude';

  @override
  String get fieldLongitude => 'Longitude';

  @override
  String get fieldLabel => 'Label';

  @override
  String get fieldTitle => 'Pamagat';

  @override
  String get fieldPlace => 'Lugar';

  @override
  String get fieldIssuer => 'Tagapagbigay';

  @override
  String get fieldAccount => 'Account';

  @override
  String get fieldSecret => 'Secret key';

  @override
  String get fieldAmount => 'Halaga';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String eulaVersion(String version) {
    return 'Bersyon $version';
  }
}
