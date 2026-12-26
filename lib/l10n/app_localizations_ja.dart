// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'カメラをコードに向けてください';

  @override
  String resultAnnounce(String text) {
    return '$text を読み取りました';
  }

  @override
  String get batchOn => '連続読み取り';

  @override
  String get batchOff => '連続読み取り中';

  @override
  String batchCount(int count) {
    return '$count 件';
  }

  @override
  String get batchDuplicate => 'すでに追加済みです';

  @override
  String get batchTitle => '連続読み取り';

  @override
  String get batchEmpty => 'このバッチにはまだ何もありません。';

  @override
  String get batchCopyAll => 'すべてコピー';

  @override
  String get batchShareAll => 'すべて共有';

  @override
  String get batchClear => 'バッチを消去';

  @override
  String get scanLowLight => '暗いですか？フラッシュを点けてください。';

  @override
  String get scanLowLightAction => '点ける';

  @override
  String get scanTorchOn => 'フラッシュを点ける';

  @override
  String get scanTorchOff => 'フラッシュを消す';

  @override
  String get scanSwitchCamera => 'カメラを切り替える';

  @override
  String get scanFromImage => '画像から読み取る';

  @override
  String get scanImageNoCode => 'この画像にはコードがありません。';

  @override
  String get scanImageFailed => 'この画像を開けませんでした。';

  @override
  String get cameraDeniedTitle => 'カメラへのアクセスがオフです';

  @override
  String get cameraDeniedBody => 'コードを読み取るにはカメラが必要です。映像は記録も送信もされません。';

  @override
  String get cameraDeniedAction => '設定を開く';

  @override
  String get cameraFailedTitle => 'カメラが起動しませんでした';

  @override
  String get cameraFailedBody => 'カメラを使っている他のアプリを閉じて、もう一度お試しください。';

  @override
  String get retry => '再試行';

  @override
  String get typeLink => 'リンク';

  @override
  String get typeWifi => 'Wi-Fiネットワーク';

  @override
  String get typeContact => '連絡先';

  @override
  String get typeEmail => 'メールアドレス';

  @override
  String get typePhone => '電話番号';

  @override
  String get typeSms => 'テキストメッセージ';

  @override
  String get typeLocation => '位置情報';

  @override
  String get typeProduct => '商品コード';

  @override
  String get typeText => 'テキスト';

  @override
  String get actionCopy => 'コピー';

  @override
  String get actionCopied => 'コピーしました';

  @override
  String get actionShare => '共有';

  @override
  String get actionShareCode => 'コードを画像で共有';

  @override
  String get actionOpen => '開く';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionDelete => '削除';

  @override
  String get actionCall => '電話';

  @override
  String get actionSendMessage => 'メッセージを送る';

  @override
  String get actionSendEmail => 'メールを送る';

  @override
  String get actionOpenMaps => '地図で開く';

  @override
  String get actionOpenLink => 'リンクを開く';

  @override
  String get linkConfirmTitle => 'このリンクを開きますか？';

  @override
  String get linkConfirmBody => 'Ryovx Scanを離れて、ブラウザでこのアドレスを開きます。';

  @override
  String get linkInsecure => 'このアドレスは暗号化されていません。送信内容は途中で読まれる可能性があります。';

  @override
  String get wifiNetwork => 'ネットワーク';

  @override
  String get wifiPassword => 'パスワード';

  @override
  String get wifiSecurity => 'セキュリティ';

  @override
  String get wifiHidden => '非表示のネットワーク';

  @override
  String get wifiOpenNetwork => 'オープン（パスワードなし）';

  @override
  String get wifiShowPassword => 'パスワードを表示';

  @override
  String get wifiHidePassword => 'パスワードを隠す';

  @override
  String get wifiOpenSettings => 'Wi-Fi設定を開く';

  @override
  String get contactOrganization => '会社';

  @override
  String get contactJobTitle => '役職';

  @override
  String get contactPhone => '電話';

  @override
  String get contactEmail => 'メール';

  @override
  String get contactWebsite => 'ウェブサイト';

  @override
  String get contactNote => 'メモ';

  @override
  String get contactShare => '連絡先を共有';

  @override
  String get productNumber => '番号';

  @override
  String get productNoLookup => 'Ryovx Scanにはネットワーク接続がないため、商品情報の検索は行いません。';

  @override
  String get textContent => '読み取ったテキスト';

  @override
  String get historyTitle => '履歴';

  @override
  String get historyEmptyTitle => 'まだ読み取りはありません';

  @override
  String get historyEmptyBody => '読み取ったコードはこの端末にのみ保存されます。';

  @override
  String get historyClear => '履歴を消去';

  @override
  String get historyClearTitle => '保存された読み取りをすべて削除しますか？';

  @override
  String get historyClearBody => 'この操作は取り消せません。';

  @override
  String get historyDeleted => '削除しました';

  @override
  String get historySearch => '検索';

  @override
  String get historySearchHint => '履歴を検索';

  @override
  String get historyFilterAll => 'すべて';

  @override
  String get historyExport => '書き出し';

  @override
  String get historyExportCsv => 'CSV で書き出す';

  @override
  String get historyExportJson => 'JSON で書き出す';

  @override
  String historySelected(int count) {
    return '$count 件を選択中';
  }

  @override
  String get historyDeleteSelected => '選択した項目を削除';

  @override
  String get historyNoMatch => '一致する項目がありません。';

  @override
  String get timeJustNow => 'たった今';

  @override
  String timeToday(String time) {
    return '今日 $time';
  }

  @override
  String timeYesterday(String time) {
    return '昨日 $time';
  }

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsScanning => '読み取り';

  @override
  String get settingsHaptics => '読み取り時に振動';

  @override
  String get settingsAutoTorch => '暗いときにフラッシュを提案';

  @override
  String get settingsHistory => '履歴';

  @override
  String get settingsPrivacy => 'プライバシー';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsAppearanceSystem => 'システム';

  @override
  String get settingsAppearanceLight => 'ライト';

  @override
  String get settingsAppearanceDark => 'ダーク';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システムの言語';

  @override
  String get settingsLegal => '法的情報';

  @override
  String get privacyTitle => 'プライバシー';

  @override
  String get eulaTitle => 'エンドユーザーライセンス契約';

  @override
  String get consentTitle => 'はじめる前に';

  @override
  String get consentBody =>
      'Ryovx Scan はカメラでコードを読み取り、すべてをこの端末内に保存します。ライセンス条項を読み、同意してから続けてください。';

  @override
  String get consentReadDone => 'ライセンスを読みました';

  @override
  String get consentAgree => 'エンドユーザーライセンス契約を読み、同意します';

  @override
  String get consentContinue => '続ける';

  @override
  String get consentHint => 'ライセンスの最後までスクロールすると続行できます。';

  @override
  String get privacyIntro => 'Ryovx Scanは端末のカメラでコードを読み取ります。読み取った内容は端末から出ません。';

  @override
  String get privacyPermission => '要求する権限はカメラのみです。他にはありません。';

  @override
  String get privacyNetwork =>
      'ネットワーク権限は一切ありません。どこにも送信できません。Androidの設定で、このアプリにネットワークアクセスがないことをご自身で確認できます。';

  @override
  String get privacyCamera => 'カメラ映像はコードの検出にのみ使われ、記録も保存もされません。';

  @override
  String get privacyData => '広告なし。解析なし。アカウントなし。追跡なし。';

  @override
  String get privacyHistory => '履歴はこの端末にのみ保存されます。設定から削除できます。';

  @override
  String get aboutTitle => 'このアプリについて';

  @override
  String get aboutVersion => 'バージョン';

  @override
  String get aboutLicence => 'ライセンス';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ryovx ScanはRyovxが開発しています。やることは一つ、コードを速く、安全に読み取ることです。';

  @override
  String get formatQr => 'QRコード';

  @override
  String get formatCode => 'コード';

  @override
  String get actionFailed => 'この端末で開けるアプリがありません。';

  @override
  String get linkAddress => 'アドレス';

  @override
  String get wifiCopyPassword => 'パスワードをコピー';

  @override
  String get generateTitle => 'コードを作成';

  @override
  String get generateContent => '内容';

  @override
  String get generateShare => '画像を共有';

  @override
  String get generateInvalid => 'この内容はこの形式ではエンコードできません。';

  @override
  String get generateNote =>
      'コードは端末上で描画されます。どこにも送信されず、画像はシステムの共有メニューを通してのみ共有されます。';

  @override
  String get generateLatinOnly => 'この形式はラテン文字のみです。すべての言語はQRで扱えます。';

  @override
  String get createQr => 'QR コード';

  @override
  String get createBarcode => 'バーコード';

  @override
  String get qrKind => '内容';

  @override
  String get qrLink => 'リンク';

  @override
  String get qrText => 'テキスト';

  @override
  String get qrWifi => 'Wi-Fi ネットワーク';

  @override
  String get qrWifiOpen => 'なし';

  @override
  String get qrContact => '連絡先';

  @override
  String get qrEmail => 'メール';

  @override
  String get qrPhone => '電話番号';

  @override
  String get qrSms => 'SMS';

  @override
  String get qrWhatsapp => 'WhatsApp メッセージ';

  @override
  String get qrLocation => '場所';

  @override
  String get qrEvent => '予定';

  @override
  String get qrOtp => 'ワンタイムパスワード';

  @override
  String get qrCrypto => 'ビットコインアドレス';

  @override
  String get qrStyle => 'スタイル';

  @override
  String get qrStylePlain => '白地に黒';

  @override
  String get qrStyleCustom => 'カスタム';

  @override
  String get qrStyleShape => 'モジュールの形';

  @override
  String get qrStyleSquare => '四角';

  @override
  String get qrStyleRounded => '角丸';

  @override
  String get qrStyleDots => 'ドット';

  @override
  String get qrStyleDiamond => 'ひし形';

  @override
  String get qrStyleColour => '色';

  @override
  String get qrStyleGradient => 'グラデーション';

  @override
  String get qrStyleLogoChoose => 'ロゴを選ぶ';

  @override
  String get qrStyleLogoChange => 'ロゴを変更';

  @override
  String get qrStyleLogoRemove => 'ロゴを削除';

  @override
  String get qrStyleNote =>
      '白地に黒はどの端末でも読めます。ロゴやグラデーションは見栄えは良くなりますが、店頭の読み取り機で読めなくなることがあります。自分で管理できる画面や印刷物向けにしてください。';

  @override
  String get fieldFirstName => '名';

  @override
  String get fieldLastName => '姓';

  @override
  String get fieldSubject => '件名';

  @override
  String get fieldMessage => '本文';

  @override
  String get fieldLatitude => '緯度';

  @override
  String get fieldLongitude => '経度';

  @override
  String get fieldLabel => 'ラベル';

  @override
  String get fieldTitle => 'タイトル';

  @override
  String get fieldPlace => '場所';

  @override
  String get fieldIssuer => '発行元';

  @override
  String get fieldAccount => 'アカウント';

  @override
  String get fieldSecret => 'シークレットキー';

  @override
  String get fieldAmount => '金額';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes 分';
  }

  @override
  String eulaVersion(String version) {
    return '版 $version';
  }
}
