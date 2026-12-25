import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const MethodChannel externalChannel = MethodChannel('com.ryovx.scan/external');

class ExternalSession {
  static final ValueNotifier<bool> scanning = ValueNotifier(false);
  static String? _requestId;

  static void attach() {
    externalChannel.setMethodCallHandler((call) async {
      if (call.method != 'scan') return null;
      final arguments = Map<String, Object?>.from(call.arguments as Map);
      _requestId = arguments['requestId'] as String?;
      scanning.value = true;
      return null;
    });
  }

  static Future<void> complete(String text, String format) async {
    final requestId = _requestId;
    _requestId = null;
    scanning.value = false;
    await externalChannel.invokeMethod<void>('complete', {
      'requestId': requestId,
      'text': text,
      'format': format,
    });
  }

  static Future<void> cancel() async {
    final requestId = _requestId;
    _requestId = null;
    scanning.value = false;
    await externalChannel.invokeMethod<void>('complete', {'requestId': requestId, 'cancelled': true});
  }
}
