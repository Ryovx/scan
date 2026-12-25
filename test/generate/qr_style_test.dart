import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr/qr.dart';
import 'package:ryovx_scan/features/generate/qr/qr_artwork.dart';
import 'package:ryovx_scan/features/generate/qr/qr_style.dart';
import 'package:zxing_lib/common.dart';
import 'package:zxing_lib/zxing.dart';

const payload = 'https://ryovx.cc.cd/scan?id=42';

Future<ui.Image> render(QrStyle style, {ui.Image? logo, int size = 800}) async {
  final image = qrImageFor(payload, withLogo: logo != null)!;
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  QrPainter(image: image, style: style, logo: logo).paint(canvas, Size(size.toDouble(), size.toDouble()));
  return recorder.endRecording().toImage(size, size);
}

Future<String?> decodeAt(QrStyle style, {ui.Image? logo}) async {
  for (final size in const [600, 800, 1000, 1200]) {
    final decoded = await decode(await render(style, logo: logo, size: size));
    if (decoded != null) return decoded;
  }
  return null;
}

Future<String?> decode(ui.Image image) async {
  final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
  if (data == null) return null;
  final rgba = data.buffer.asUint8List();
  final argb = List<int>.filled(rgba.length ~/ 4, 0);
  for (var i = 0; i < argb.length; i++) {
    argb[i] = (0xFF << 24) | (rgba[i * 4] << 16) | (rgba[i * 4 + 1] << 8) | rgba[i * 4 + 2];
  }
  final source = RGBLuminanceSource(image.width, image.height, argb);
  final bitmap = BinaryBitmap(HybridBinarizer(source));
  final hints = DecodeHint(possibleFormats: [BarcodeFormat.qrCode], tryHarder: true);
  try {
    return MultiFormatReader().decode(bitmap, hints).text;
  } catch (_) {
    return null;
  }
}

Future<ui.Image> fakeLogo() async {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  canvas.drawCircle(const Offset(60, 60), 52, ui.Paint()..color = const Color(0xFF087A80));
  canvas.drawRect(const Rect.fromLTWH(30, 46, 60, 28), ui.Paint()..color = const Color(0xFFFFFFFF));
  return recorder.endRecording().toImage(120, 120);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final shape in QrShape.values) {
    test('a ${shape.name} code still decodes', () async {
      final decoded = await decodeAt(QrStyle(shape: shape));
      expect(decoded, payload);
    });
  }

  test('a coloured code still decodes', () async {
    final decoded = await decodeAt(const QrStyle(foreground: Color(0xFF087A80)));
    expect(decoded, payload);
  });

  test('a gradient code still decodes', () async {
    final decoded = await decodeAt(const QrStyle(foreground: Color(0xFF087A80), gradientEnd: Color(0xFF1B3A6B)));
    expect(decoded, payload);
  });

  test('a code with a logo in the middle still decodes', () async {
    final logo = await fakeLogo();
    final decoded = await decodeAt(const QrStyle(shape: QrShape.rounded), logo: logo);
    expect(decoded, payload);
  });

  test('the matrix grows with the correction level a logo needs', () {
    final plain = qrImageFor(payload, withLogo: false)!;
    final withLogo = qrImageFor(payload, withLogo: true)!;
    expect(plain.errorCorrectLevel, QrErrorCorrectLevel.M);
    expect(withLogo.errorCorrectLevel, QrErrorCorrectLevel.H);
  });

  test('content too long for a code is refused rather than drawn', () {
    expect(qrImageFor('x' * 4000, withLogo: false), isNull);
  });
}
