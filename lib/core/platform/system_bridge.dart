import 'package:flutter/services.dart';

final class SystemBridge {
  const SystemBridge();

  static const MethodChannel _channel = MethodChannel('com.ryovx.scan/system');

  Future<bool> openAppSettings() => _invoke('openAppSettings');

  Future<bool> openWifiSettings() => _invoke('openWifiSettings');

  Future<void> setScreenBrightness(double? value) async {
    try {
      await _channel.invokeMethod<void>('setScreenBrightness', {'value': value ?? -1.0});
    } on PlatformException {
      return;
    } on MissingPluginException {
      return;
    }
  }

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
