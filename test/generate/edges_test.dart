import 'dart:ui' as ui;

import 'package:barcode/barcode.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zxing_lib/common.dart';
import 'package:zxing_lib/zxing.dart';

Future<String?> roundTrip(BarcodeType type, String data, BarcodeFormat format, {int size = 800}) async {
  final bc = Barcode.fromType(type);
  const quiet = 48;
  final height = size;
  final elements = bc.make(data, width: (size - quiet * 2).toDouble(), height: (height - quiet * 2).toDouble());
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  canvas.drawRect(ui.Rect.fromLTWH(0, 0, size.toDouble(), height.toDouble()), ui.Paint()..color = const ui.Color(0xFFFFFFFF));
  canvas.translate(quiet.toDouble(), quiet.toDouble());
  final paint = ui.Paint()..color = const ui.Color(0xFF000000);
  for (final e in elements) {
    if (e is! BarcodeBar || !e.black) continue;
    canvas.drawRect(ui.Rect.fromLTRB(e.left.floorToDouble(), e.top.floorToDouble(), (e.left + e.width).ceilToDouble(), (e.top + e.height).ceilToDouble()), paint);
  }
  final image = await recorder.endRecording().toImage(size, height);
  final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!.buffer.asUint8List();
  final argb = List<int>.filled(bytes.length ~/ 4, 0);
  for (var i = 0; i < argb.length; i++) {
    argb[i] = (0xFF << 24) | (bytes[i * 4] << 16) | (bytes[i * 4 + 1] << 8) | bytes[i * 4 + 2];
  }
  try {
    return MultiFormatReader()
        .decode(
          BinaryBitmap(HybridBinarizer(RGBLuminanceSource(size, height, argb))),
          DecodeHint(possibleFormats: [format], pureBarcode: true, tryHarder: true),
        )
        .text;
  } catch (_) {
    return null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final cases = <String, List<Object>>{
    'arabic text': ['مرحبا بكم في ريوڤكس', BarcodeType.QrCode, BarcodeFormat.qrCode],
    'url with parameters': ['https://ryovx.cc.cd/scan?id=42&lang=ar&ref=qr', BarcodeType.QrCode, BarcodeFormat.qrCode],
    'long url': ['https://example.com/${'segment/' * 20}end', BarcodeType.QrCode, BarcodeFormat.qrCode],
    'long digits in code128': ['1234567890123456789012345', BarcodeType.Code128, BarcodeFormat.code128],
    'japanese': ['リョーヴクス・スキャン', BarcodeType.QrCode, BarcodeFormat.qrCode],
    'chinese': ['瑞欧维克斯扫描', BarcodeType.QrCode, BarcodeFormat.qrCode],
    'wifi payload': ['WIFI:S:Ryovx Studio;T:WPA;P:cairo2026;;', BarcodeType.QrCode, BarcodeFormat.qrCode],
    'vcard payload': ['BEGIN:VCARD\nFN:AbdulRahman\nTEL:+201202796489\nEND:VCARD', BarcodeType.QrCode, BarcodeFormat.qrCode],
  };

  for (final entry in cases.entries) {
    test('${entry.key} survives the round trip', () async {
      final data = entry.value[0] as String;
      final decoded = await roundTrip(entry.value[1] as BarcodeType, data, entry.value[2] as BarcodeFormat);
      // ignore: avoid_print
      print('${entry.key}: ${decoded == data ? "ok" : decoded ?? "FAILED"}');
      expect(decoded, equals(data));
    });
  }

  test('an empty payload is not offered as a code', () async {
    expect(Barcode.fromType(BarcodeType.QrCode).isValid(''), isFalse);
  });
}
