import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('tl'),
    Locale('tr'),
    Locale('ur'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Ryovx Scan'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Release Your Own Vision. eXcel.'**
  String get appTagline;

  /// No description provided for @scanHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a code'**
  String get scanHint;

  /// No description provided for @resultAnnounce.
  ///
  /// In en, this message translates to:
  /// **'Scanned {text}'**
  String resultAnnounce(String text);

  /// No description provided for @batchOn.
  ///
  /// In en, this message translates to:
  /// **'Batch mode'**
  String get batchOn;

  /// No description provided for @batchOff.
  ///
  /// In en, this message translates to:
  /// **'Batch mode on'**
  String get batchOff;

  /// No description provided for @batchCount.
  ///
  /// In en, this message translates to:
  /// **'{count} scanned'**
  String batchCount(int count);

  /// No description provided for @batchDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Already in the batch'**
  String get batchDuplicate;

  /// No description provided for @batchTitle.
  ///
  /// In en, this message translates to:
  /// **'Batch'**
  String get batchTitle;

  /// No description provided for @batchEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing scanned in this batch yet.'**
  String get batchEmpty;

  /// No description provided for @batchCopyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy all'**
  String get batchCopyAll;

  /// No description provided for @batchShareAll.
  ///
  /// In en, this message translates to:
  /// **'Share all'**
  String get batchShareAll;

  /// No description provided for @batchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear the batch'**
  String get batchClear;

  /// No description provided for @scanLowLight.
  ///
  /// In en, this message translates to:
  /// **'Low light? Turn the flash on.'**
  String get scanLowLight;

  /// No description provided for @scanLowLightAction.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get scanLowLightAction;

  /// No description provided for @scanTorchOn.
  ///
  /// In en, this message translates to:
  /// **'Turn the flash on'**
  String get scanTorchOn;

  /// No description provided for @scanTorchOff.
  ///
  /// In en, this message translates to:
  /// **'Turn the flash off'**
  String get scanTorchOff;

  /// No description provided for @scanSwitchCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get scanSwitchCamera;

  /// No description provided for @scanFromImage.
  ///
  /// In en, this message translates to:
  /// **'Scan from an image'**
  String get scanFromImage;

  /// No description provided for @scanImageNoCode.
  ///
  /// In en, this message translates to:
  /// **'No code was found in that image.'**
  String get scanImageNoCode;

  /// No description provided for @scanImageFailed.
  ///
  /// In en, this message translates to:
  /// **'That image could not be opened.'**
  String get scanImageFailed;

  /// No description provided for @cameraDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off'**
  String get cameraDeniedTitle;

  /// No description provided for @cameraDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Ryovx Scan needs the camera to read codes. It never records or uploads what it sees.'**
  String get cameraDeniedBody;

  /// No description provided for @cameraDeniedAction.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get cameraDeniedAction;

  /// No description provided for @cameraFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The camera did not start'**
  String get cameraFailedTitle;

  /// No description provided for @cameraFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Close any other app that is using the camera, then try again.'**
  String get cameraFailedBody;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @typeLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get typeLink;

  /// No description provided for @typeWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi network'**
  String get typeWifi;

  /// No description provided for @typeContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get typeContact;

  /// No description provided for @typeEmail.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get typeEmail;

  /// No description provided for @typePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get typePhone;

  /// No description provided for @typeSms.
  ///
  /// In en, this message translates to:
  /// **'Text message'**
  String get typeSms;

  /// No description provided for @typeLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get typeLocation;

  /// No description provided for @typeProduct.
  ///
  /// In en, this message translates to:
  /// **'Product code'**
  String get typeProduct;

  /// No description provided for @typeText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get typeText;

  /// No description provided for @actionCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get actionCopy;

  /// No description provided for @actionCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get actionCopied;

  /// No description provided for @actionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get actionShare;

  /// No description provided for @actionShareCode.
  ///
  /// In en, this message translates to:
  /// **'Share the code as an image'**
  String get actionShareCode;

  /// No description provided for @actionOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get actionOpen;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get actionCall;

  /// No description provided for @actionSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get actionSendMessage;

  /// No description provided for @actionSendEmail.
  ///
  /// In en, this message translates to:
  /// **'Send email'**
  String get actionSendEmail;

  /// No description provided for @actionOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in maps'**
  String get actionOpenMaps;

  /// No description provided for @actionOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get actionOpenLink;

  /// No description provided for @linkConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Open this link?'**
  String get linkConfirmTitle;

  /// No description provided for @linkConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You are leaving Ryovx Scan to open this address in your browser.'**
  String get linkConfirmBody;

  /// No description provided for @linkInsecure.
  ///
  /// In en, this message translates to:
  /// **'This address is not encrypted. Anything sent over it can be read on the way.'**
  String get linkInsecure;

  /// No description provided for @wifiNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get wifiNetwork;

  /// No description provided for @wifiPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get wifiPassword;

  /// No description provided for @wifiSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get wifiSecurity;

  /// No description provided for @wifiHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden network'**
  String get wifiHidden;

  /// No description provided for @wifiOpenNetwork.
  ///
  /// In en, this message translates to:
  /// **'Open, no password'**
  String get wifiOpenNetwork;

  /// No description provided for @wifiShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get wifiShowPassword;

  /// No description provided for @wifiHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get wifiHidePassword;

  /// No description provided for @wifiOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Wi-Fi settings'**
  String get wifiOpenSettings;

  /// No description provided for @contactOrganization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get contactOrganization;

  /// No description provided for @contactJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get contactJobTitle;

  /// No description provided for @contactPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get contactPhone;

  /// No description provided for @contactEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactEmail;

  /// No description provided for @contactWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get contactWebsite;

  /// No description provided for @contactNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get contactNote;

  /// No description provided for @contactShare.
  ///
  /// In en, this message translates to:
  /// **'Share contact'**
  String get contactShare;

  /// No description provided for @productNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get productNumber;

  /// No description provided for @productNoLookup.
  ///
  /// In en, this message translates to:
  /// **'Ryovx Scan has no network access, so it does not look up products.'**
  String get productNoLookup;

  /// No description provided for @textContent.
  ///
  /// In en, this message translates to:
  /// **'Scanned text'**
  String get textContent;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No scans yet'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Codes you scan are saved here, on this phone only.'**
  String get historyEmptyBody;

  /// No description provided for @historyClear.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get historyClear;

  /// No description provided for @historyClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete every saved scan?'**
  String get historyClearTitle;

  /// No description provided for @historyClearBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get historyClearBody;

  /// No description provided for @historyDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get historyDeleted;

  /// No description provided for @historySearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get historySearch;

  /// No description provided for @historySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search history'**
  String get historySearchHint;

  /// No description provided for @historyFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get historyFilterAll;

  /// No description provided for @historyExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get historyExport;

  /// No description provided for @historyExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export as CSV'**
  String get historyExportCsv;

  /// No description provided for @historyExportJson.
  ///
  /// In en, this message translates to:
  /// **'Export as JSON'**
  String get historyExportJson;

  /// No description provided for @historySelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String historySelected(int count);

  /// No description provided for @historyDeleteSelected.
  ///
  /// In en, this message translates to:
  /// **'Delete the selected scans'**
  String get historyDeleteSelected;

  /// No description provided for @historyNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches that search.'**
  String get historyNoMatch;

  /// No description provided for @timeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get timeJustNow;

  /// No description provided for @timeToday.
  ///
  /// In en, this message translates to:
  /// **'Today, {time}'**
  String timeToday(String time);

  /// No description provided for @timeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday, {time}'**
  String timeYesterday(String time);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get settingsScanning;

  /// No description provided for @settingsHaptics.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on scan'**
  String get settingsHaptics;

  /// No description provided for @settingsAutoTorch.
  ///
  /// In en, this message translates to:
  /// **'Suggest the flash in low light'**
  String get settingsAutoTorch;

  /// No description provided for @settingsHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get settingsHistory;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsAppearanceSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsAppearanceSystem;

  /// No description provided for @settingsAppearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsAppearanceLight;

  /// No description provided for @settingsAppearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsAppearanceDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System language'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get settingsLegal;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// No description provided for @eulaTitle.
  ///
  /// In en, this message translates to:
  /// **'End User Licence Agreement'**
  String get eulaTitle;

  /// No description provided for @consentTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get consentTitle;

  /// No description provided for @consentBody.
  ///
  /// In en, this message translates to:
  /// **'Ryovx Scan reads codes with the camera and keeps everything on this phone. Read the licence terms, then accept them to continue.'**
  String get consentBody;

  /// No description provided for @consentReadDone.
  ///
  /// In en, this message translates to:
  /// **'Licence read'**
  String get consentReadDone;

  /// No description provided for @consentAgree.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the End User Licence Agreement'**
  String get consentAgree;

  /// No description provided for @consentContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get consentContinue;

  /// No description provided for @consentHint.
  ///
  /// In en, this message translates to:
  /// **'Scroll to the end of the licence to continue.'**
  String get consentHint;

  /// No description provided for @privacyIntro.
  ///
  /// In en, this message translates to:
  /// **'Ryovx Scan reads codes with your phone\'s camera. What it reads stays on your phone.'**
  String get privacyIntro;

  /// No description provided for @privacyPermission.
  ///
  /// In en, this message translates to:
  /// **'It asks for one permission: Camera. There is no other.'**
  String get privacyPermission;

  /// No description provided for @privacyNetwork.
  ///
  /// In en, this message translates to:
  /// **'It has no network permission at all, so it cannot send anything anywhere. You can check this yourself in Android settings, where the app lists no network access.'**
  String get privacyNetwork;

  /// No description provided for @privacyCamera.
  ///
  /// In en, this message translates to:
  /// **'The camera feed is used to find codes and is never recorded or saved.'**
  String get privacyCamera;

  /// No description provided for @privacyData.
  ///
  /// In en, this message translates to:
  /// **'No ads. No analytics. No account. No tracking.'**
  String get privacyData;

  /// No description provided for @privacyHistory.
  ///
  /// In en, this message translates to:
  /// **'Scan history is stored on this device and nowhere else. You can delete it from Settings.'**
  String get privacyHistory;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// No description provided for @aboutLicence.
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get aboutLicence;

  /// No description provided for @aboutLicenceValue.
  ///
  /// In en, this message translates to:
  /// **'GNU General Public License v3.0'**
  String get aboutLicenceValue;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Ryovx Scan is built by Ryovx. It does one thing: it reads codes, quickly and privately.'**
  String get aboutBody;

  /// No description provided for @formatQr.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get formatQr;

  /// No description provided for @formatCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get formatCode;

  /// No description provided for @actionFailed.
  ///
  /// In en, this message translates to:
  /// **'Nothing on this phone can open that.'**
  String get actionFailed;

  /// No description provided for @linkAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get linkAddress;

  /// No description provided for @wifiCopyPassword.
  ///
  /// In en, this message translates to:
  /// **'Copy password'**
  String get wifiCopyPassword;

  /// No description provided for @generateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a code'**
  String get generateTitle;

  /// No description provided for @generateContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get generateContent;

  /// No description provided for @generateShare.
  ///
  /// In en, this message translates to:
  /// **'Share image'**
  String get generateShare;

  /// No description provided for @generateInvalid.
  ///
  /// In en, this message translates to:
  /// **'That content cannot be encoded in this format.'**
  String get generateInvalid;

  /// No description provided for @generateNote.
  ///
  /// In en, this message translates to:
  /// **'The code is drawn on the phone. Nothing is sent anywhere, and the image is shared through the system share sheet, so it goes only where you send it.'**
  String get generateNote;

  /// No description provided for @generateLatinOnly.
  ///
  /// In en, this message translates to:
  /// **'This format carries Latin characters only. QR carries every language.'**
  String get generateLatinOnly;

  /// No description provided for @createQr.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get createQr;

  /// No description provided for @createBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get createBarcode;

  /// No description provided for @qrKind.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get qrKind;

  /// No description provided for @qrLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get qrLink;

  /// No description provided for @qrText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get qrText;

  /// No description provided for @qrWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi network'**
  String get qrWifi;

  /// No description provided for @qrWifiOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get qrWifiOpen;

  /// No description provided for @qrContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get qrContact;

  /// No description provided for @qrEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get qrEmail;

  /// No description provided for @qrPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get qrPhone;

  /// No description provided for @qrSms.
  ///
  /// In en, this message translates to:
  /// **'Text message'**
  String get qrSms;

  /// No description provided for @qrWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp message'**
  String get qrWhatsapp;

  /// No description provided for @qrLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get qrLocation;

  /// No description provided for @qrEvent.
  ///
  /// In en, this message translates to:
  /// **'Calendar event'**
  String get qrEvent;

  /// No description provided for @qrOtp.
  ///
  /// In en, this message translates to:
  /// **'One-time password'**
  String get qrOtp;

  /// No description provided for @qrCrypto.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin address'**
  String get qrCrypto;

  /// No description provided for @qrStyle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get qrStyle;

  /// No description provided for @qrStylePlain.
  ///
  /// In en, this message translates to:
  /// **'Plain black on white'**
  String get qrStylePlain;

  /// No description provided for @qrStyleCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get qrStyleCustom;

  /// No description provided for @qrStyleShape.
  ///
  /// In en, this message translates to:
  /// **'Module shape'**
  String get qrStyleShape;

  /// No description provided for @qrStyleSquare.
  ///
  /// In en, this message translates to:
  /// **'Squares'**
  String get qrStyleSquare;

  /// No description provided for @qrStyleRounded.
  ///
  /// In en, this message translates to:
  /// **'Rounded'**
  String get qrStyleRounded;

  /// No description provided for @qrStyleDots.
  ///
  /// In en, this message translates to:
  /// **'Dots'**
  String get qrStyleDots;

  /// No description provided for @qrStyleDiamond.
  ///
  /// In en, this message translates to:
  /// **'Diamonds'**
  String get qrStyleDiamond;

  /// No description provided for @qrStyleColour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get qrStyleColour;

  /// No description provided for @qrStyleGradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get qrStyleGradient;

  /// No description provided for @qrStyleLogoChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a logo'**
  String get qrStyleLogoChoose;

  /// No description provided for @qrStyleLogoChange.
  ///
  /// In en, this message translates to:
  /// **'Change the logo'**
  String get qrStyleLogoChange;

  /// No description provided for @qrStyleLogoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the logo'**
  String get qrStyleLogoRemove;

  /// No description provided for @qrStyleNote.
  ///
  /// In en, this message translates to:
  /// **'Black on white reads on every phone. A logo or a gradient makes the code look better and can stop a reader at a till, so keep them for screens and print you control.'**
  String get qrStyleNote;

  /// No description provided for @fieldFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get fieldFirstName;

  /// No description provided for @fieldLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get fieldLastName;

  /// No description provided for @fieldSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get fieldSubject;

  /// No description provided for @fieldMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get fieldMessage;

  /// No description provided for @fieldLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get fieldLatitude;

  /// No description provided for @fieldLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get fieldLongitude;

  /// No description provided for @fieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get fieldLabel;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fieldTitle;

  /// No description provided for @fieldPlace.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get fieldPlace;

  /// No description provided for @fieldIssuer.
  ///
  /// In en, this message translates to:
  /// **'Issuer'**
  String get fieldIssuer;

  /// No description provided for @fieldAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get fieldAccount;

  /// No description provided for @fieldSecret.
  ///
  /// In en, this message translates to:
  /// **'Secret key'**
  String get fieldSecret;

  /// No description provided for @fieldAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get fieldAmount;

  /// No description provided for @fieldDurationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String fieldDurationMinutes(int minutes);

  /// No description provided for @eulaVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String eulaVersion(String version);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'en',
    'fr',
    'hi',
    'id',
    'ja',
    'tl',
    'tr',
    'ur',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ja':
      return AppLocalizationsJa();
    case 'tl':
      return AppLocalizationsTl();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
