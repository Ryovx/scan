import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

abstract final class ExternalActions {
  static Future<bool> open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on PlatformException {
      return false;
    }
  }

  static Future<void> share(String text) async {
    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } on PlatformException {
      return;
    }
  }

  static Future<void> copy(String text) => Clipboard.setData(ClipboardData(text: text));
}
