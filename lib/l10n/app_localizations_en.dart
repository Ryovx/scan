// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'Point the camera at a code';

  @override
  String resultAnnounce(String text) {
    return 'Scanned $text';
  }

  @override
  String get batchOn => 'Batch mode';

  @override
  String get batchOff => 'Batch mode on';

  @override
  String batchCount(int count) {
    return '$count scanned';
  }

  @override
  String get batchDuplicate => 'Already in the batch';

  @override
  String get batchTitle => 'Batch';

  @override
  String get batchEmpty => 'Nothing scanned in this batch yet.';

  @override
  String get batchCopyAll => 'Copy all';

  @override
  String get batchShareAll => 'Share all';

  @override
  String get batchClear => 'Clear the batch';

  @override
  String get scanLowLight => 'Low light? Turn the flash on.';

  @override
  String get scanLowLightAction => 'Turn on';

  @override
  String get scanTorchOn => 'Turn the flash on';

  @override
  String get scanTorchOff => 'Turn the flash off';

  @override
  String get scanSwitchCamera => 'Switch camera';

  @override
  String get scanFromImage => 'Scan from an image';

  @override
  String get scanImageNoCode => 'No code was found in that image.';

  @override
  String get scanImageFailed => 'That image could not be opened.';

  @override
  String get cameraDeniedTitle => 'Camera access is off';

  @override
  String get cameraDeniedBody =>
      'Ryovx Scan needs the camera to read codes. It never records or uploads what it sees.';

  @override
  String get cameraDeniedAction => 'Open settings';

  @override
  String get cameraFailedTitle => 'The camera did not start';

  @override
  String get cameraFailedBody =>
      'Close any other app that is using the camera, then try again.';

  @override
  String get retry => 'Try again';

  @override
  String get typeLink => 'Link';

  @override
  String get typeWifi => 'Wi-Fi network';

  @override
  String get typeContact => 'Contact';

  @override
  String get typeEmail => 'Email address';

  @override
  String get typePhone => 'Phone number';

  @override
  String get typeSms => 'Text message';

  @override
  String get typeLocation => 'Location';

  @override
  String get typeProduct => 'Product code';

  @override
  String get typeText => 'Text';

  @override
  String get actionCopy => 'Copy';

  @override
  String get actionCopied => 'Copied';

  @override
  String get actionShare => 'Share';

  @override
  String get actionShareCode => 'Share the code as an image';

  @override
  String get actionOpen => 'Open';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionCall => 'Call';

  @override
  String get actionSendMessage => 'Send message';

  @override
  String get actionSendEmail => 'Send email';

  @override
  String get actionOpenMaps => 'Open in maps';

  @override
  String get actionOpenLink => 'Open link';

  @override
  String get linkConfirmTitle => 'Open this link?';

  @override
  String get linkConfirmBody =>
      'You are leaving Ryovx Scan to open this address in your browser.';

  @override
  String get linkInsecure =>
      'This address is not encrypted. Anything sent over it can be read on the way.';

  @override
  String get wifiNetwork => 'Network';

  @override
  String get wifiPassword => 'Password';

  @override
  String get wifiSecurity => 'Security';

  @override
  String get wifiHidden => 'Hidden network';

  @override
  String get wifiOpenNetwork => 'Open, no password';

  @override
  String get wifiShowPassword => 'Show password';

  @override
  String get wifiHidePassword => 'Hide password';

  @override
  String get wifiOpenSettings => 'Open Wi-Fi settings';

  @override
  String get contactOrganization => 'Organization';

  @override
  String get contactJobTitle => 'Title';

  @override
  String get contactPhone => 'Phone';

  @override
  String get contactEmail => 'Email';

  @override
  String get contactWebsite => 'Website';

  @override
  String get contactNote => 'Note';

  @override
  String get contactShare => 'Share contact';

  @override
  String get productNumber => 'Number';

  @override
  String get productNoLookup =>
      'Ryovx Scan has no network access, so it does not look up products.';

  @override
  String get textContent => 'Scanned text';

  @override
  String get historyTitle => 'History';

  @override
  String get historyEmptyTitle => 'No scans yet';

  @override
  String get historyEmptyBody =>
      'Codes you scan are saved here, on this phone only.';

  @override
  String get historyClear => 'Clear history';

  @override
  String get historyClearTitle => 'Delete every saved scan?';

  @override
  String get historyClearBody => 'This cannot be undone.';

  @override
  String get historyDeleted => 'Deleted';

  @override
  String get historySearch => 'Search';

  @override
  String get historySearchHint => 'Search history';

  @override
  String get historyFilterAll => 'All';

  @override
  String get historyExport => 'Export';

  @override
  String get historyExportCsv => 'Export as CSV';

  @override
  String get historyExportJson => 'Export as JSON';

  @override
  String historySelected(int count) {
    return '$count selected';
  }

  @override
  String get historyDeleteSelected => 'Delete the selected scans';

  @override
  String get historyNoMatch => 'Nothing matches that search.';

  @override
  String get timeJustNow => 'Just now';

  @override
  String timeToday(String time) {
    return 'Today, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'Yesterday, $time';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsScanning => 'Scanning';

  @override
  String get settingsHaptics => 'Vibrate on scan';

  @override
  String get settingsAutoTorch => 'Suggest the flash in low light';

  @override
  String get settingsHistory => 'History';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceSystem => 'System';

  @override
  String get settingsAppearanceLight => 'Light';

  @override
  String get settingsAppearanceDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System language';

  @override
  String get settingsLegal => 'Legal';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get eulaTitle => 'End User Licence Agreement';

  @override
  String get consentTitle => 'Before you start';

  @override
  String get consentBody =>
      'Ryovx Scan reads codes with the camera and keeps everything on this phone. Read the licence terms, then accept them to continue.';

  @override
  String get consentReadDone => 'Licence read';

  @override
  String get consentAgree =>
      'I have read and accept the End User Licence Agreement';

  @override
  String get consentContinue => 'Continue';

  @override
  String get consentHint => 'Scroll to the end of the licence to continue.';

  @override
  String get privacyIntro =>
      'Ryovx Scan reads codes with your phone\'s camera. What it reads stays on your phone.';

  @override
  String get privacyPermission =>
      'It asks for one permission: Camera. There is no other.';

  @override
  String get privacyNetwork =>
      'It has no network permission at all, so it cannot send anything anywhere. You can check this yourself in Android settings, where the app lists no network access.';

  @override
  String get privacyCamera =>
      'The camera feed is used to find codes and is never recorded or saved.';

  @override
  String get privacyData => 'No ads. No analytics. No account. No tracking.';

  @override
  String get privacyHistory =>
      'Scan history is stored on this device and nowhere else. You can delete it from Settings.';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutLicence => 'Licence';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ryovx Scan is built by Ryovx. It does one thing: it reads codes, quickly and privately.';

  @override
  String get formatQr => 'QR code';

  @override
  String get formatCode => 'Code';

  @override
  String get actionFailed => 'Nothing on this phone can open that.';

  @override
  String get linkAddress => 'Address';

  @override
  String get wifiCopyPassword => 'Copy password';

  @override
  String get generateTitle => 'Create a code';

  @override
  String get generateContent => 'Content';

  @override
  String get generateShare => 'Share image';

  @override
  String get generateInvalid =>
      'That content cannot be encoded in this format.';

  @override
  String get generateNote =>
      'The code is drawn on the phone. Nothing is sent anywhere, and the image is shared through the system share sheet, so it goes only where you send it.';

  @override
  String get generateLatinOnly =>
      'This format carries Latin characters only. QR carries every language.';

  @override
  String get createQr => 'QR code';

  @override
  String get createBarcode => 'Barcode';

  @override
  String get qrKind => 'Content';

  @override
  String get qrLink => 'Link';

  @override
  String get qrText => 'Text';

  @override
  String get qrWifi => 'Wi-Fi network';

  @override
  String get qrWifiOpen => 'Open';

  @override
  String get qrContact => 'Contact';

  @override
  String get qrEmail => 'Email';

  @override
  String get qrPhone => 'Phone number';

  @override
  String get qrSms => 'Text message';

  @override
  String get qrWhatsapp => 'WhatsApp message';

  @override
  String get qrLocation => 'Location';

  @override
  String get qrEvent => 'Calendar event';

  @override
  String get qrOtp => 'One-time password';

  @override
  String get qrCrypto => 'Bitcoin address';

  @override
  String get qrStyle => 'Style';

  @override
  String get qrStylePlain => 'Plain black on white';

  @override
  String get qrStyleCustom => 'Custom';

  @override
  String get qrStyleShape => 'Module shape';

  @override
  String get qrStyleSquare => 'Squares';

  @override
  String get qrStyleRounded => 'Rounded';

  @override
  String get qrStyleDots => 'Dots';

  @override
  String get qrStyleDiamond => 'Diamonds';

  @override
  String get qrStyleColour => 'Colour';

  @override
  String get qrStyleGradient => 'Gradient';

  @override
  String get qrStyleLogoChoose => 'Choose a logo';

  @override
  String get qrStyleLogoChange => 'Change the logo';

  @override
  String get qrStyleLogoRemove => 'Remove the logo';

  @override
  String get qrStyleNote =>
      'Black on white reads on every phone. A logo or a gradient makes the code look better and can stop a reader at a till, so keep them for screens and print you control.';

  @override
  String get fieldFirstName => 'First name';

  @override
  String get fieldLastName => 'Last name';

  @override
  String get fieldSubject => 'Subject';

  @override
  String get fieldMessage => 'Message';

  @override
  String get fieldLatitude => 'Latitude';

  @override
  String get fieldLongitude => 'Longitude';

  @override
  String get fieldLabel => 'Label';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldPlace => 'Place';

  @override
  String get fieldIssuer => 'Issuer';

  @override
  String get fieldAccount => 'Account';

  @override
  String get fieldSecret => 'Secret key';

  @override
  String get fieldAmount => 'Amount';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String eulaVersion(String version) {
    return 'Version $version';
  }
}
