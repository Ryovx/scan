import 'dart:typed_data';

import 'package:barcode/barcode.dart';
import 'dart:ui' show Color;

import 'package:image/image.dart' as img;
import 'package:qr/qr.dart';

import '../features/generate/generate_type.dart';
import '../features/generate/qr/qr_style.dart';

abstract final class CodeWriter {
  static const int _quiet = 4;

  static Uint8List? qr(String content, {int size = 720, QrStyle style = const QrStyle()}) {
    final matrix = _matrix(content, style.logo != null);
    if (matrix == null) return null;
    final span = matrix.moduleCount + _quiet * 2;
    final module = (size / span).floor();
    if (module < 1) return null;
    final canvas = img.Image(width: module * span, height: module * span);
    img.fill(canvas, color: _pixel(style.background));
    final ink = _pixel(style.foreground);
    for (var row = 0; row < matrix.moduleCount; row++) {
      for (var column = 0; column < matrix.moduleCount; column++) {
        if (!matrix.isDark(row, column)) continue;
        final x = (column + _quiet) * module;
        final y = (row + _quiet) * module;
        img.fillRect(canvas, x1: x, y1: y, x2: x + module - 1, y2: y + module - 1, color: ink);
      }
    }
    return img.encodePng(canvas);
  }

  static Uint8List? barcode(String content, GenerateType type, {int width = 900}) {
    if (!type.carriesUnicode && content.codeUnits.any((unit) => unit > 127)) return null;
    try {
      final height = type.isTwoDimensional ? width : (width / 3).round();
      final elements = Barcode.fromType(type.barcodeType).make(
        content,
        width: (width - _quiet * 2).toDouble(),
        height: (height - _quiet * 2).toDouble(),
        drawText: false,
      );
      final canvas = img.Image(width: width, height: height);
      img.fill(canvas, color: img.ColorRgb8(255, 255, 255));
      for (final element in elements) {
        if (element is! BarcodeBar || !element.black) continue;
        img.fillRect(
          canvas,
          x1: _quiet + element.left.floor(),
          y1: _quiet + element.top.floor(),
          x2: _quiet + (element.left + element.width).ceil(),
          y2: _quiet + (element.top + element.height).ceil(),
          color: img.ColorRgb8(0, 0, 0),
        );
      }
      return img.encodePng(canvas);
    } on BarcodeException {
      return null;
    }
  }

  static QrImage? _matrix(String content, bool withLogo) {
    try {
      return QrImage(
        QrCode.fromData(
          data: content,
          errorCorrectLevel: withLogo ? QrErrorCorrectLevel.H : QrErrorCorrectLevel.M,
        ),
      );
    } on Exception {
      return null;
    } on ArgumentError {
      return null;
    }
  }

  static img.Color _pixel(Color colour) => img.ColorRgba8(colour.red, colour.green, colour.blue, 255);
}
