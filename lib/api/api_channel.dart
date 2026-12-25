import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../features/generate/qr/qr_style.dart';
import 'api_result.dart';
import 'scan_api.dart';

const MethodChannel scanApiChannel = MethodChannel('com.ryovx.scan/api');

@pragma('vm:entry-point')
void apiEntry() {
  WidgetsFlutterBinding.ensureInitialized();
  attachScanApi();
  scanApiChannel.invokeMethod<void>('ready');
}

void attachScanApi() => scanApiChannel.setMethodCallHandler(_handle);

Future<Object?> _handle(MethodCall call) async {
  switch (call.method) {
    case 'decodeImage':
      final bytes = call.arguments is Map ? (call.arguments as Map)['bytes'] as Uint8List? : null;
      if (bytes == null) return [_describe(const ApiResult.failure(ApiStatus.badRequest, 'no image bytes'))];
      return ScanApi.decodeImage(bytes).map(_describe).toList();
    case 'generate':
      final arguments = Map<String, Object?>.from(call.arguments as Map);
      final style = QrStyle(
        foreground: Color((arguments['foreground'] as int?) ?? 0xFF000000),
        background: Color((arguments['background'] as int?) ?? 0xFFFFFFFF),
        shape: _shape(arguments['shape'] as String?),
      );
      final result = ScanApi.generate(
        content: (arguments['content'] as String?) ?? '',
        type: (arguments['type'] as String?) ?? 'qr',
        style: style,
      );
      return _describe(result);
    default:
      throw MissingPluginException('no such call ${call.method}');
  }
}

Map<String, Object?> _describe(ApiResult result) => {
      'status': result.status.code,
      'text': result.text,
      'format': result.format,
      'png': result.png,
      'message': result.message,
    };

QrShape _shape(String? name) =>
    QrShape.values.firstWhere((shape) => shape.name == name, orElse: () => QrShape.square);
