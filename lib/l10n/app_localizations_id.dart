// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'Arahkan kamera ke sebuah kode';

  @override
  String resultAnnounce(String text) {
    return 'Hasil pindai: $text';
  }

  @override
  String get batchOn => 'Mode batch';

  @override
  String get batchOff => 'Mode batch aktif';

  @override
  String batchCount(int count) {
    return '$count dipindai';
  }

  @override
  String get batchDuplicate => 'Sudah ada di batch';

  @override
  String get batchTitle => 'Batch';

  @override
  String get batchEmpty => 'Belum ada yang dipindai di batch ini.';

  @override
  String get batchCopyAll => 'Salin semua';

  @override
  String get batchShareAll => 'Bagikan semua';

  @override
  String get batchClear => 'Kosongkan batch';

  @override
  String get scanLowLight => 'Cahaya kurang? Nyalakan lampu kilat.';

  @override
  String get scanLowLightAction => 'Nyalakan';

  @override
  String get scanTorchOn => 'Nyalakan lampu kilat';

  @override
  String get scanTorchOff => 'Matikan lampu kilat';

  @override
  String get scanSwitchCamera => 'Ganti kamera';

  @override
  String get scanFromImage => 'Pindai dari gambar';

  @override
  String get scanImageNoCode => 'Tidak ada kode di gambar itu.';

  @override
  String get scanImageFailed => 'Gambar itu tidak bisa dibuka.';

  @override
  String get cameraDeniedTitle => 'Akses kamera dimatikan';

  @override
  String get cameraDeniedBody =>
      'Ryovx Scan perlu kamera untuk membaca kode. Aplikasi ini tidak pernah merekam atau mengunggah apa yang dilihatnya.';

  @override
  String get cameraDeniedAction => 'Buka pengaturan';

  @override
  String get cameraFailedTitle => 'Kamera tidak menyala';

  @override
  String get cameraFailedBody =>
      'Tutup aplikasi lain yang memakai kamera, lalu coba lagi.';

  @override
  String get retry => 'Coba lagi';

  @override
  String get typeLink => 'Tautan';

  @override
  String get typeWifi => 'Jaringan Wi-Fi';

  @override
  String get typeContact => 'Kontak';

  @override
  String get typeEmail => 'Alamat email';

  @override
  String get typePhone => 'Nomor telepon';

  @override
  String get typeSms => 'Pesan teks';

  @override
  String get typeLocation => 'Lokasi';

  @override
  String get typeProduct => 'Kode produk';

  @override
  String get typeText => 'Teks';

  @override
  String get actionCopy => 'Salin';

  @override
  String get actionCopied => 'Tersalin';

  @override
  String get actionShare => 'Bagikan';

  @override
  String get actionShareCode => 'Bagikan kode sebagai gambar';

  @override
  String get actionOpen => 'Buka';

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionDelete => 'Hapus';

  @override
  String get actionCall => 'Telepon';

  @override
  String get actionSendMessage => 'Kirim pesan';

  @override
  String get actionSendEmail => 'Kirim email';

  @override
  String get actionOpenMaps => 'Buka di peta';

  @override
  String get actionOpenLink => 'Buka tautan';

  @override
  String get linkConfirmTitle => 'Buka tautan ini?';

  @override
  String get linkConfirmBody =>
      'Anda keluar dari Ryovx Scan untuk membuka alamat ini di browser.';

  @override
  String get linkInsecure =>
      'Alamat ini tidak terenkripsi. Apa pun yang dikirim melaluinya bisa dibaca di jalan.';

  @override
  String get wifiNetwork => 'Jaringan';

  @override
  String get wifiPassword => 'Kata sandi';

  @override
  String get wifiSecurity => 'Keamanan';

  @override
  String get wifiHidden => 'Jaringan tersembunyi';

  @override
  String get wifiOpenNetwork => 'Terbuka, tanpa kata sandi';

  @override
  String get wifiShowPassword => 'Tampilkan kata sandi';

  @override
  String get wifiHidePassword => 'Sembunyikan kata sandi';

  @override
  String get wifiOpenSettings => 'Buka pengaturan Wi-Fi';

  @override
  String get contactOrganization => 'Organisasi';

  @override
  String get contactJobTitle => 'Jabatan';

  @override
  String get contactPhone => 'Telepon';

  @override
  String get contactEmail => 'Email';

  @override
  String get contactWebsite => 'Situs web';

  @override
  String get contactNote => 'Catatan';

  @override
  String get contactShare => 'Bagikan kontak';

  @override
  String get productNumber => 'Nomor';

  @override
  String get productNoLookup =>
      'Ryovx Scan tidak punya akses jaringan, jadi tidak mencari produk.';

  @override
  String get textContent => 'Teks hasil pindai';

  @override
  String get historyTitle => 'Riwayat';

  @override
  String get historyEmptyTitle => 'Belum ada pindaian';

  @override
  String get historyEmptyBody =>
      'Pindaian Anda disimpan di sini, hanya di ponsel ini.';

  @override
  String get historyClear => 'Hapus riwayat';

  @override
  String get historyClearTitle => 'Hapus semua pindaian tersimpan?';

  @override
  String get historyClearBody => 'Ini tidak bisa dibatalkan.';

  @override
  String get historyDeleted => 'Terhapus';

  @override
  String get historySearch => 'Cari';

  @override
  String get historySearchHint => 'Cari di riwayat';

  @override
  String get historyFilterAll => 'Semua';

  @override
  String get historyExport => 'Ekspor';

  @override
  String get historyExportCsv => 'Ekspor sebagai CSV';

  @override
  String get historyExportJson => 'Ekspor sebagai JSON';

  @override
  String historySelected(int count) {
    return '$count dipilih';
  }

  @override
  String get historyDeleteSelected => 'Hapus pindaian terpilih';

  @override
  String get historyNoMatch => 'Tidak ada yang cocok dengan pencarian itu.';

  @override
  String get timeJustNow => 'Baru saja';

  @override
  String timeToday(String time) {
    return 'Hari ini, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'Kemarin, $time';
  }

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsScanning => 'Pemindaian';

  @override
  String get settingsHaptics => 'Getar saat memindai';

  @override
  String get settingsAutoTorch => 'Sarankan lampu kilat saat cahaya kurang';

  @override
  String get settingsHistory => 'Riwayat';

  @override
  String get settingsPrivacy => 'Privasi';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsAppearanceSystem => 'Sistem';

  @override
  String get settingsAppearanceLight => 'Terang';

  @override
  String get settingsAppearanceDark => 'Gelap';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageSystem => 'Bahasa sistem';

  @override
  String get settingsLegal => 'Hukum';

  @override
  String get privacyTitle => 'Privasi';

  @override
  String get eulaTitle => 'Perjanjian Lisensi Pengguna Akhir';

  @override
  String get consentTitle => 'Sebelum mulai';

  @override
  String get consentBody =>
      'Ryovx Scan membaca kode dengan kamera dan menyimpan semuanya di ponsel ini. Baca ketentuan lisensi, lalu terima untuk melanjutkan.';

  @override
  String get consentReadDone => 'Lisensi sudah dibaca';

  @override
  String get consentAgree =>
      'Saya sudah membaca dan menerima Perjanjian Lisensi Pengguna Akhir';

  @override
  String get consentContinue => 'Lanjutkan';

  @override
  String get consentHint => 'Gulir sampai akhir lisensi untuk melanjutkan.';

  @override
  String get privacyIntro =>
      'Ryovx Scan membaca kode dengan kamera ponsel Anda. Yang dibacanya tetap di ponsel Anda.';

  @override
  String get privacyPermission =>
      'Aplikasi ini meminta satu izin: Kamera. Tidak ada yang lain.';

  @override
  String get privacyNetwork =>
      'Aplikasi ini sama sekali tidak punya izin jaringan, jadi tidak bisa mengirim apa pun ke mana pun. Anda bisa memeriksanya sendiri di pengaturan Android, tempat aplikasi ini tidak mencantumkan akses jaringan.';

  @override
  String get privacyCamera =>
      'Umpan kamera dipakai untuk menemukan kode dan tidak pernah direkam atau disimpan.';

  @override
  String get privacyData =>
      'Tanpa iklan. Tanpa analitik. Tanpa akun. Tanpa pelacakan.';

  @override
  String get privacyHistory =>
      'Riwayat pindaian disimpan di perangkat ini dan tidak di tempat lain. Anda bisa menghapusnya dari Pengaturan.';

  @override
  String get aboutTitle => 'Tentang';

  @override
  String get aboutVersion => 'Versi';

  @override
  String get aboutLicence => 'Lisensi';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ryovx Scan dibuat oleh Ryovx. Aplikasi ini melakukan satu hal: membaca kode, cepat dan privat.';

  @override
  String get formatQr => 'Kode QR';

  @override
  String get formatCode => 'Kode';

  @override
  String get actionFailed => 'Tidak ada yang bisa membukanya di ponsel ini.';

  @override
  String get linkAddress => 'Alamat';

  @override
  String get wifiCopyPassword => 'Salin kata sandi';

  @override
  String get generateTitle => 'Buat kode';

  @override
  String get generateContent => 'Isi';

  @override
  String get generateShare => 'Bagikan gambar';

  @override
  String get generateInvalid =>
      'Isi itu tidak bisa dikodekan dalam format ini.';

  @override
  String get generateNote =>
      'Kode digambar di ponsel. Tidak ada yang dikirim ke mana pun, dan gambar dibagikan lewat share sheet sistem, jadi hanya pergi ke tempat yang Anda kirimi.';

  @override
  String get generateLatinOnly =>
      'Format ini hanya memuat huruf Latin. QR memuat semua bahasa.';

  @override
  String get createQr => 'Kode QR';

  @override
  String get createBarcode => 'Barcode';

  @override
  String get qrKind => 'Isi';

  @override
  String get qrLink => 'Tautan';

  @override
  String get qrText => 'Teks';

  @override
  String get qrWifi => 'Jaringan Wi-Fi';

  @override
  String get qrWifiOpen => 'Terbuka';

  @override
  String get qrContact => 'Kontak';

  @override
  String get qrEmail => 'Email';

  @override
  String get qrPhone => 'Nomor telepon';

  @override
  String get qrSms => 'Pesan teks';

  @override
  String get qrWhatsapp => 'Pesan WhatsApp';

  @override
  String get qrLocation => 'Lokasi';

  @override
  String get qrEvent => 'Acara kalender';

  @override
  String get qrOtp => 'Kata sandi sekali pakai';

  @override
  String get qrCrypto => 'Alamat Bitcoin';

  @override
  String get qrStyle => 'Gaya';

  @override
  String get qrStylePlain => 'Hitam di atas putih';

  @override
  String get qrStyleCustom => 'Sendiri';

  @override
  String get qrStyleShape => 'Bentuk modul';

  @override
  String get qrStyleSquare => 'Kotak';

  @override
  String get qrStyleRounded => 'Membulat';

  @override
  String get qrStyleDots => 'Titik';

  @override
  String get qrStyleDiamond => 'Berlian';

  @override
  String get qrStyleColour => 'Warna';

  @override
  String get qrStyleGradient => 'Gradien';

  @override
  String get qrStyleLogoChoose => 'Pilih logo';

  @override
  String get qrStyleLogoChange => 'Ganti logo';

  @override
  String get qrStyleLogoRemove => 'Hapus logo';

  @override
  String get qrStyleNote =>
      'Hitam di atas putih terbaca di semua ponsel. Logo atau gradien membuat kode lebih menarik dan bisa menghentikan pembaca di kasir, jadi simpan untuk layar dan cetakan yang Anda kendalikan.';

  @override
  String get fieldFirstName => 'Nama depan';

  @override
  String get fieldLastName => 'Nama belakang';

  @override
  String get fieldSubject => 'Subjek';

  @override
  String get fieldMessage => 'Pesan';

  @override
  String get fieldLatitude => 'Lintang';

  @override
  String get fieldLongitude => 'Bujur';

  @override
  String get fieldLabel => 'Label';

  @override
  String get fieldTitle => 'Judul';

  @override
  String get fieldPlace => 'Tempat';

  @override
  String get fieldIssuer => 'Penerbit';

  @override
  String get fieldAccount => 'Akun';

  @override
  String get fieldSecret => 'Kunci rahasia';

  @override
  String get fieldAmount => 'Jumlah';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String eulaVersion(String version) {
    return 'Versi $version';
  }
}
