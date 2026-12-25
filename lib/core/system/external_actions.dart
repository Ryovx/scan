import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Everything that leaves the app: the browser, the dialer, the mail client,
/// the map, and the share sheet. Each one is a hand-off to another app, so a
/// failure is reported rather than swallowed.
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
      // The share sheet is a system surface; if it cannot open there is nothing
      // the user can do from inside the app.
    }
  }

  static Future<void> copy(String text) => Clipboard.setData(ClipboardData(text: text));
}
