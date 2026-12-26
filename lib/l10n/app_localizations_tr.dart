// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'Kamerayı bir koda doğrultun';

  @override
  String resultAnnounce(String text) {
    return '$text okundu';
  }

  @override
  String get batchOn => 'Toplu mod';

  @override
  String get batchOff => 'Toplu mod açık';

  @override
  String batchCount(int count) {
    return '$count okundu';
  }

  @override
  String get batchDuplicate => 'Zaten grupta';

  @override
  String get batchTitle => 'Toplu okuma';

  @override
  String get batchEmpty => 'Bu grupta henüz bir şey okunmadı.';

  @override
  String get batchCopyAll => 'Tümünü kopyala';

  @override
  String get batchShareAll => 'Tümünü paylaş';

  @override
  String get batchClear => 'Grubu temizle';

  @override
  String get scanLowLight => 'Işık az mı? Flaşı açın.';

  @override
  String get scanLowLightAction => 'Aç';

  @override
  String get scanTorchOn => 'Flaşı aç';

  @override
  String get scanTorchOff => 'Flaşı kapat';

  @override
  String get scanSwitchCamera => 'Kamerayı değiştir';

  @override
  String get scanFromImage => 'Görselden okut';

  @override
  String get scanImageNoCode => 'Bu görselde kod bulunamadı.';

  @override
  String get scanImageFailed => 'Bu görsel açılamadı.';

  @override
  String get cameraDeniedTitle => 'Kamera erişimi kapalı';

  @override
  String get cameraDeniedBody =>
      'Ryovx Scan kodları okumak için kameraya ihtiyaç duyar. Gördüklerini asla kaydetmez veya yüklemez.';

  @override
  String get cameraDeniedAction => 'Ayarları aç';

  @override
  String get cameraFailedTitle => 'Kamera başlamadı';

  @override
  String get cameraFailedBody =>
      'Kamerayı kullanan başka bir uygulamayı kapatıp yeniden deneyin.';

  @override
  String get retry => 'Yeniden dene';

  @override
  String get typeLink => 'Bağlantı';

  @override
  String get typeWifi => 'Wi-Fi ağı';

  @override
  String get typeContact => 'Kişi';

  @override
  String get typeEmail => 'E-posta adresi';

  @override
  String get typePhone => 'Telefon numarası';

  @override
  String get typeSms => 'Kısa mesaj';

  @override
  String get typeLocation => 'Konum';

  @override
  String get typeProduct => 'Ürün kodu';

  @override
  String get typeText => 'Metin';

  @override
  String get actionCopy => 'Kopyala';

  @override
  String get actionCopied => 'Kopyalandı';

  @override
  String get actionShare => 'Paylaş';

  @override
  String get actionShareCode => 'Kodu görsel olarak paylaş';

  @override
  String get actionOpen => 'Aç';

  @override
  String get actionCancel => 'Vazgeç';

  @override
  String get actionDelete => 'Sil';

  @override
  String get actionCall => 'Ara';

  @override
  String get actionSendMessage => 'Mesaj gönder';

  @override
  String get actionSendEmail => 'E-posta gönder';

  @override
  String get actionOpenMaps => 'Haritada aç';

  @override
  String get actionOpenLink => 'Bağlantıyı aç';

  @override
  String get linkConfirmTitle => 'Bu bağlantı açılsın mı?';

  @override
  String get linkConfirmBody =>
      'Bu adresi tarayıcınızda açmak için Ryovx Scan\'den ayrılıyorsunuz.';

  @override
  String get linkInsecure =>
      'Bu adres şifreli değil. Üzerinden gönderilen her şey yolda okunabilir.';

  @override
  String get wifiNetwork => 'Ağ';

  @override
  String get wifiPassword => 'Şifre';

  @override
  String get wifiSecurity => 'Güvenlik';

  @override
  String get wifiHidden => 'Gizli ağ';

  @override
  String get wifiOpenNetwork => 'Açık, şifresiz';

  @override
  String get wifiShowPassword => 'Şifreyi göster';

  @override
  String get wifiHidePassword => 'Şifreyi gizle';

  @override
  String get wifiOpenSettings => 'Wi-Fi ayarlarını aç';

  @override
  String get contactOrganization => 'Kurum';

  @override
  String get contactJobTitle => 'Görev';

  @override
  String get contactPhone => 'Telefon';

  @override
  String get contactEmail => 'E-posta';

  @override
  String get contactWebsite => 'Web sitesi';

  @override
  String get contactNote => 'Not';

  @override
  String get contactShare => 'Kişiyi paylaş';

  @override
  String get productNumber => 'Numara';

  @override
  String get productNoLookup =>
      'Ryovx Scan ağa erişemez, bu yüzden ürün sorgusu yapmaz.';

  @override
  String get textContent => 'Okunan metin';

  @override
  String get historyTitle => 'Geçmiş';

  @override
  String get historyEmptyTitle => 'Henüz okuma yok';

  @override
  String get historyEmptyBody =>
      'Okuduğunuz kodlar burada, yalnızca bu telefonda saklanır.';

  @override
  String get historyClear => 'Geçmişi temizle';

  @override
  String get historyClearTitle => 'Kayıtlı tüm okumalar silinsin mi?';

  @override
  String get historyClearBody => 'Bu işlem geri alınamaz.';

  @override
  String get historyDeleted => 'Silindi';

  @override
  String get historySearch => 'Ara';

  @override
  String get historySearchHint => 'Geçmişte ara';

  @override
  String get historyFilterAll => 'Tümü';

  @override
  String get historyExport => 'Dışa aktar';

  @override
  String get historyExportCsv => 'CSV olarak aktar';

  @override
  String get historyExportJson => 'JSON olarak aktar';

  @override
  String historySelected(int count) {
    return '$count seçili';
  }

  @override
  String get historyDeleteSelected => 'Seçili okumaları sil';

  @override
  String get historyNoMatch => 'Bu aramayla eşleşen bir şey yok.';

  @override
  String get timeJustNow => 'Az önce';

  @override
  String timeToday(String time) {
    return 'Bugün, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'Dün, $time';
  }

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsScanning => 'Okuma';

  @override
  String get settingsHaptics => 'Okurken titret';

  @override
  String get settingsAutoTorch => 'Az ışıkta flaşı öner';

  @override
  String get settingsHistory => 'Geçmiş';

  @override
  String get settingsPrivacy => 'Gizlilik';

  @override
  String get settingsAppearance => 'Görünüm';

  @override
  String get settingsAppearanceSystem => 'Sistem';

  @override
  String get settingsAppearanceLight => 'Açık';

  @override
  String get settingsAppearanceDark => 'Koyu';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageSystem => 'Sistem dili';

  @override
  String get settingsLegal => 'Yasal';

  @override
  String get privacyTitle => 'Gizlilik';

  @override
  String get eulaTitle => 'Son Kullanıcı Lisans Sözleşmesi';

  @override
  String get consentTitle => 'Başlamadan önce';

  @override
  String get consentBody =>
      'Ryovx Scan kodları kamerayla okur ve her şeyi bu telefonda tutar. Lisans koşullarını okuyun, devam etmek için kabul edin.';

  @override
  String get consentReadDone => 'Lisans okundu';

  @override
  String get consentAgree =>
      'Son Kullanıcı Lisans Sözleşmesi\'ni okudum ve kabul ediyorum';

  @override
  String get consentContinue => 'Devam et';

  @override
  String get consentHint => 'Devam etmek için lisansın sonuna kadar kaydırın.';

  @override
  String get privacyIntro =>
      'Ryovx Scan kodları telefonunuzun kamerasıyla okur. Okuduğu her şey telefonunuzda kalır.';

  @override
  String get privacyPermission => 'Tek bir izin ister: Kamera. Başkası yok.';

  @override
  String get privacyNetwork =>
      'Ağ izni hiç yok, bu yüzden hiçbir yere bir şey gönderemez. Bunu Android ayarlarından kendiniz doğrulayabilirsiniz; uygulama orada hiçbir ağ erişimi göstermez.';

  @override
  String get privacyCamera =>
      'Kamera görüntüsü kod bulmak için kullanılır, asla kaydedilmez veya saklanmaz.';

  @override
  String get privacyData => 'Reklam yok. Analiz yok. Hesap yok. İzleme yok.';

  @override
  String get privacyHistory =>
      'Okuma geçmişi bu cihazda saklanır, başka hiçbir yerde değil. Ayarlardan silebilirsiniz.';

  @override
  String get aboutTitle => 'Hakkında';

  @override
  String get aboutVersion => 'Sürüm';

  @override
  String get aboutLicence => 'Lisans';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ryovx Scan, Ryovx tarafından geliştirilir. Tek bir şey yapar: kodları hızlı ve gizli biçimde okur.';

  @override
  String get formatQr => 'QR kod';

  @override
  String get formatCode => 'Kod';

  @override
  String get actionFailed => 'Bu telefonda bunu açabilecek bir şey yok.';

  @override
  String get linkAddress => 'Adres';

  @override
  String get wifiCopyPassword => 'Şifreyi kopyala';

  @override
  String get generateTitle => 'Kod oluştur';

  @override
  String get generateContent => 'İçerik';

  @override
  String get generateShare => 'Görseli paylaş';

  @override
  String get generateInvalid => 'Bu içerik bu biçimde kodlanamaz.';

  @override
  String get generateNote =>
      'Kod telefonda çizilir. Hiçbir yere gönderilmez ve görsel sistemin paylaşım sayfasıyla çıkar, yani yalnızca sizin gönderdiğiniz yere gider.';

  @override
  String get generateLatinOnly =>
      'Bu biçim yalnızca Latin karakterleri taşır. QR her dili taşır.';

  @override
  String get createQr => 'QR kod';

  @override
  String get createBarcode => 'Barkod';

  @override
  String get qrKind => 'İçerik';

  @override
  String get qrLink => 'Bağlantı';

  @override
  String get qrText => 'Metin';

  @override
  String get qrWifi => 'Wi-Fi ağı';

  @override
  String get qrWifiOpen => 'Açık';

  @override
  String get qrContact => 'Kişi';

  @override
  String get qrEmail => 'E-posta';

  @override
  String get qrPhone => 'Telefon numarası';

  @override
  String get qrSms => 'Kısa mesaj';

  @override
  String get qrWhatsapp => 'WhatsApp mesajı';

  @override
  String get qrLocation => 'Konum';

  @override
  String get qrEvent => 'Takvim etkinliği';

  @override
  String get qrOtp => 'Tek kullanımlık şifre';

  @override
  String get qrCrypto => 'Bitcoin adresi';

  @override
  String get qrStyle => 'Stil';

  @override
  String get qrStylePlain => 'Beyaz üzerine siyah';

  @override
  String get qrStyleCustom => 'Özel';

  @override
  String get qrStyleShape => 'Modül biçimi';

  @override
  String get qrStyleSquare => 'Kareler';

  @override
  String get qrStyleRounded => 'Yuvarlak';

  @override
  String get qrStyleDots => 'Noktalar';

  @override
  String get qrStyleDiamond => 'Elmaslar';

  @override
  String get qrStyleColour => 'Renk';

  @override
  String get qrStyleGradient => 'Renk geçişi';

  @override
  String get qrStyleLogoChoose => 'Logo seç';

  @override
  String get qrStyleLogoChange => 'Logoyu değiştir';

  @override
  String get qrStyleLogoRemove => 'Logoyu kaldır';

  @override
  String get qrStyleNote =>
      'Beyaz üzerine siyah her telefonda okunur. Logo veya renk geçişi kodu güzelleştirir ama kasada okuyucuyu durdurabilir; onları denetiminizdeki ekranlar ve baskılar için saklayın.';

  @override
  String get fieldFirstName => 'Ad';

  @override
  String get fieldLastName => 'Soyad';

  @override
  String get fieldSubject => 'Konu';

  @override
  String get fieldMessage => 'Mesaj';

  @override
  String get fieldLatitude => 'Enlem';

  @override
  String get fieldLongitude => 'Boylam';

  @override
  String get fieldLabel => 'Etiket';

  @override
  String get fieldTitle => 'Başlık';

  @override
  String get fieldPlace => 'Yer';

  @override
  String get fieldIssuer => 'Veren';

  @override
  String get fieldAccount => 'Hesap';

  @override
  String get fieldSecret => 'Gizli anahtar';

  @override
  String get fieldAmount => 'Tutar';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String eulaVersion(String version) {
    return 'Sürüm $version';
  }
}
