import 'package:flutter/services.dart';

/// The three things Android has to do that Flutter cannot: open the app's
/// settings, open the Wi-Fi screen, and hand back a picture from the system
/// photo picker.
final class SystemBridge {
  const SystemBridge();

  static const MethodChannel _channel = MethodChannel('com.ryovx.scan/system');

  Future<bool> openAppSettings() => _invoke('openAppSettings');

  Future<bool> openWifiSettings() => _invoke('openWifiSettings');

  /// The system photo picker needs no storage permission. The picked image is
  /// copied into the app cache and its path returned; null means the user
  /// cancelled.
  Future<String?> pickImage() async {
    try {
      return await _channel.invokeMethod<String>('pickImage');
    } on PlatformException {
      return null;
    }
    on MissingPluginException {
      return null;
    }
  }

  Future<bool> _invoke(String method) async {
    try {
      await _channel.invokeMethod<void>(method);
      return true;
    } on PlatformException {
      return false;
    }
    on MissingPluginException {
      return false;
    }
  }
}
