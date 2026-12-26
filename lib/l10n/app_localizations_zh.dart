// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => '将摄像头对准二维码或条形码';

  @override
  String resultAnnounce(String text) {
    return '已读取 $text';
  }

  @override
  String get batchOn => '批量扫描';

  @override
  String get batchOff => '批量模式已开';

  @override
  String batchCount(int count) {
    return '已扫描 $count 个';
  }

  @override
  String get batchDuplicate => '已在批量中';

  @override
  String get batchTitle => '批量';

  @override
  String get batchEmpty => '这一批还没有内容。';

  @override
  String get batchCopyAll => '全部复制';

  @override
  String get batchShareAll => '全部分享';

  @override
  String get batchClear => '清空批量';

  @override
  String get scanLowLight => '光线不足？请打开闪光灯。';

  @override
  String get scanLowLightAction => '打开';

  @override
  String get scanTorchOn => '打开闪光灯';

  @override
  String get scanTorchOff => '关闭闪光灯';

  @override
  String get scanSwitchCamera => '切换摄像头';

  @override
  String get scanFromImage => '从图片扫描';

  @override
  String get scanImageNoCode => '该图片中没有找到码。';

  @override
  String get scanImageFailed => '无法打开该图片。';

  @override
  String get cameraDeniedTitle => '相机权限已关闭';

  @override
  String get cameraDeniedBody => '读取码需要使用相机。画面不会被录制或上传。';

  @override
  String get cameraDeniedAction => '打开设置';

  @override
  String get cameraFailedTitle => '相机未能启动';

  @override
  String get cameraFailedBody => '请关闭其他正在使用相机的应用，然后重试。';

  @override
  String get retry => '重试';

  @override
  String get typeLink => '链接';

  @override
  String get typeWifi => 'Wi-Fi 网络';

  @override
  String get typeContact => '联系人';

  @override
  String get typeEmail => '电子邮箱';

  @override
  String get typePhone => '电话号码';

  @override
  String get typeSms => '短信';

  @override
  String get typeLocation => '位置';

  @override
  String get typeProduct => '商品条码';

  @override
  String get typeText => '文本';

  @override
  String get actionCopy => '复制';

  @override
  String get actionCopied => '已复制';

  @override
  String get actionShare => '分享';

  @override
  String get actionShareCode => '把码作为图片分享';

  @override
  String get actionOpen => '打开';

  @override
  String get actionCancel => '取消';

  @override
  String get actionDelete => '删除';

  @override
  String get actionCall => '拨号';

  @override
  String get actionSendMessage => '发送短信';

  @override
  String get actionSendEmail => '发送邮件';

  @override
  String get actionOpenMaps => '在地图中打开';

  @override
  String get actionOpenLink => '打开链接';

  @override
  String get linkConfirmTitle => '要打开此链接吗？';

  @override
  String get linkConfirmBody => '将离开 Ryovx Scan，在浏览器中打开该地址。';

  @override
  String get linkInsecure => '该地址未加密，传输内容可能在途中被读取。';

  @override
  String get wifiNetwork => '网络';

  @override
  String get wifiPassword => '密码';

  @override
  String get wifiSecurity => '安全类型';

  @override
  String get wifiHidden => '隐藏网络';

  @override
  String get wifiOpenNetwork => '开放（无密码）';

  @override
  String get wifiShowPassword => '显示密码';

  @override
  String get wifiHidePassword => '隐藏密码';

  @override
  String get wifiOpenSettings => '打开 Wi-Fi 设置';

  @override
  String get contactOrganization => '单位';

  @override
  String get contactJobTitle => '职位';

  @override
  String get contactPhone => '电话';

  @override
  String get contactEmail => '邮箱';

  @override
  String get contactWebsite => '网站';

  @override
  String get contactNote => '备注';

  @override
  String get contactShare => '分享联系人';

  @override
  String get productNumber => '号码';

  @override
  String get productNoLookup => 'Ryovx Scan 没有网络权限，因此不会查询商品信息。';

  @override
  String get textContent => '扫描到的文本';

  @override
  String get historyTitle => '记录';

  @override
  String get historyEmptyTitle => '暂无扫描记录';

  @override
  String get historyEmptyBody => '扫描过的码只保存在这台手机上。';

  @override
  String get historyClear => '清除记录';

  @override
  String get historyClearTitle => '删除所有已保存的扫描记录？';

  @override
  String get historyClearBody => '此操作无法撤销。';

  @override
  String get historyDeleted => '已删除';

  @override
  String get historySearch => '搜索';

  @override
  String get historySearchHint => '搜索记录';

  @override
  String get historyFilterAll => '全部';

  @override
  String get historyExport => '导出';

  @override
  String get historyExportCsv => '导出为 CSV';

  @override
  String get historyExportJson => '导出为 JSON';

  @override
  String historySelected(int count) {
    return '已选 $count 项';
  }

  @override
  String get historyDeleteSelected => '删除所选记录';

  @override
  String get historyNoMatch => '没有匹配的内容。';

  @override
  String get timeJustNow => '刚刚';

  @override
  String timeToday(String time) {
    return '今天 $time';
  }

  @override
  String timeYesterday(String time) {
    return '昨天 $time';
  }

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsScanning => '扫描';

  @override
  String get settingsHaptics => '扫描时振动';

  @override
  String get settingsAutoTorch => '光线不足时提示闪光灯';

  @override
  String get settingsHistory => '记录';

  @override
  String get settingsPrivacy => '隐私';

  @override
  String get settingsAppearance => '外观';

  @override
  String get settingsAppearanceSystem => '跟随系统';

  @override
  String get settingsAppearanceLight => '浅色';

  @override
  String get settingsAppearanceDark => '深色';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '系统语言';

  @override
  String get settingsLegal => '法律条款';

  @override
  String get privacyTitle => '隐私';

  @override
  String get eulaTitle => '最终用户许可协议';

  @override
  String get consentTitle => '开始之前';

  @override
  String get consentBody => 'Ryovx Scan 使用摄像头读取条码，所有内容都保存在本机。请先阅读许可条款并同意，然后继续。';

  @override
  String get consentReadDone => '已阅读许可协议';

  @override
  String get consentAgree => '我已阅读并同意最终用户许可协议';

  @override
  String get consentContinue => '继续';

  @override
  String get consentHint => '滚动到许可协议末尾即可继续。';

  @override
  String get privacyIntro => 'Ryovx Scan 使用手机摄像头读取码，读取的内容留在本机。';

  @override
  String get privacyPermission => '只申请一个权限：相机。没有其他权限。';

  @override
  String get privacyNetwork =>
      '完全没有网络权限，无法向任何地方发送数据。你可以在 Android 设置中确认此应用没有网络访问。';

  @override
  String get privacyCamera => '摄像头画面仅用于识别码，不会被录制或保存。';

  @override
  String get privacyData => '没有广告，没有分析，没有账号，没有追踪。';

  @override
  String get privacyHistory => '扫描记录只保存在本机，可在设置中删除。';

  @override
  String get aboutTitle => '关于';

  @override
  String get aboutVersion => '版本';

  @override
  String get aboutLicence => '许可证';

  @override
  String get aboutLicenceValue => 'GNU 通用公共许可证 v3.0';

  @override
  String get aboutBody => 'Ryovx Scan 由 Ryovx 开发，只做一件事：快速而私密地读取码。';

  @override
  String get formatQr => '二维码';

  @override
  String get formatCode => '码';

  @override
  String get actionFailed => '此手机上没有可打开它的应用。';

  @override
  String get linkAddress => '地址';

  @override
  String get wifiCopyPassword => '复制密码';

  @override
  String get generateTitle => '生成码';

  @override
  String get generateContent => '内容';

  @override
  String get generateShare => '分享图片';

  @override
  String get generateInvalid => '该内容无法用此格式编码。';

  @override
  String get generateNote => '码在本机绘制，不会发送到任何地方，图片只通过系统分享菜单分享。';

  @override
  String get generateLatinOnly => '此格式只支持拉丁字符，所有语言都可以用二维码。';

  @override
  String get createQr => '二维码';

  @override
  String get createBarcode => '条形码';

  @override
  String get qrKind => '内容';

  @override
  String get qrLink => '链接';

  @override
  String get qrText => '文本';

  @override
  String get qrWifi => 'Wi-Fi 网络';

  @override
  String get qrWifiOpen => '无';

  @override
  String get qrContact => '联系人';

  @override
  String get qrEmail => '电子邮件';

  @override
  String get qrPhone => '电话号码';

  @override
  String get qrSms => '短信';

  @override
  String get qrWhatsapp => 'WhatsApp 消息';

  @override
  String get qrLocation => '位置';

  @override
  String get qrEvent => '日程';

  @override
  String get qrOtp => '一次性密码';

  @override
  String get qrCrypto => '比特币地址';

  @override
  String get qrStyle => '样式';

  @override
  String get qrStylePlain => '白底黑码';

  @override
  String get qrStyleCustom => '自定义';

  @override
  String get qrStyleShape => '模块形状';

  @override
  String get qrStyleSquare => '方形';

  @override
  String get qrStyleRounded => '圆角';

  @override
  String get qrStyleDots => '圆点';

  @override
  String get qrStyleDiamond => '菱形';

  @override
  String get qrStyleColour => '颜色';

  @override
  String get qrStyleGradient => '渐变';

  @override
  String get qrStyleLogoChoose => '选择标志';

  @override
  String get qrStyleLogoChange => '更换标志';

  @override
  String get qrStyleLogoRemove => '移除标志';

  @override
  String get qrStyleNote =>
      '白底黑码在任何手机上都能读。加标志或渐变更好看，但可能让收银台的扫码器读不出来，建议只用于自己能控制的屏幕和印刷品。';

  @override
  String get fieldFirstName => '名';

  @override
  String get fieldLastName => '姓';

  @override
  String get fieldSubject => '主题';

  @override
  String get fieldMessage => '消息';

  @override
  String get fieldLatitude => '纬度';

  @override
  String get fieldLongitude => '经度';

  @override
  String get fieldLabel => '标签';

  @override
  String get fieldTitle => '标题';

  @override
  String get fieldPlace => '地点';

  @override
  String get fieldIssuer => '签发方';

  @override
  String get fieldAccount => '账户';

  @override
  String get fieldSecret => '密钥';

  @override
  String get fieldAmount => '金额';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String eulaVersion(String version) {
    return '版本 $version';
  }
}
