import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:qr/qr.dart';

import 'qr_style.dart';

class QrArtwork extends StatelessWidget {
  const QrArtwork({super.key, required this.image, required this.style, this.logo});

  final QrImage image;
  final QrStyle style;
  final ui.Image? logo;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: ColoredBox(
        color: style.background,
        child: CustomPaint(painter: QrPainter(image: image, style: style, logo: logo), size: Size.infinite),
      ),
    );
  }
}

class QrPainter extends CustomPainter {
  const QrPainter({required this.image, required this.style, this.logo, this.quietModules = 2});

  final QrImage image;
  final QrStyle style;
  final ui.Image? logo;
  final int quietModules;

  static const double _logoShare = 0.22;

  @override
  void paint(Canvas canvas, Size size) {
    final span = image.moduleCount + quietModules * 2;
    final module = (size.shortestSide / span).floorToDouble().clamp(1.0, double.infinity);
    final grid = module * span;
    final origin = Offset((size.width - grid) / 2, (size.height - grid) / 2);
    final offset = module * quietModules;

    canvas.drawRect(Offset.zero & size, Paint()..color = style.background);

    final paint = Paint()..isAntiAlias = style.shape != QrShape.square;
    final end = style.gradientEnd;
    if (end != null) {
      paint.shader = ui.Gradient.linear(
        Offset.zero,
        Offset(size.width, size.height),
        [style.foreground, end],
      );
    } else {
      paint.color = style.foreground;
    }

    final hasLogo = logo != null;
    final centre = Offset(origin.dx + grid / 2, origin.dy + grid / 2);
    final logoRadius = hasLogo ? size.width * _logoShare / 2 : 0.0;

    for (var row = 0; row < image.moduleCount; row++) {
      for (var column = 0; column < image.moduleCount; column++) {
        if (!image.isDark(row, column)) continue;
        final left = origin.dx + offset + column * module;
        final top = origin.dy + offset + row * module;
        final cell = Rect.fromLTWH(left, top, module, module);
        if (hasLogo && _touchesLogo(cell, centre, logoRadius)) continue;
        if (_inFinder(row, column)) {
          canvas.drawRect(cell, paint);
        } else {
          _drawModule(canvas, paint, cell, module);
        }
      }
    }

    if (hasLogo) {
      _drawLogo(canvas, size, centre, logoRadius);
    }
  }

  bool _inFinder(int row, int column) {
    final last = image.moduleCount - 1;
    final top = row <= 6;
    final bottom = row >= last - 6;
    final left = column <= 6;
    final right = column >= last - 6;
    return (top && left) || (top && right) || (bottom && left);
  }

  bool _touchesLogo(Rect cell, Offset centre, double radius) {
    final nearestX = cell.left.clamp(centre.dx - radius, centre.dx + radius);
    final nearestY = cell.top.clamp(centre.dy - radius, centre.dy + radius);
    return math.pow(nearestX - centre.dx, 2) + math.pow(nearestY - centre.dy, 2) < radius * radius;
  }

  void _drawModule(Canvas canvas, Paint paint, Rect cell, double module) {
    switch (style.shape) {
      case QrShape.square:
        canvas.drawRect(cell, paint);
      case QrShape.rounded:
        canvas.drawRRect(RRect.fromRectAndRadius(cell, Radius.circular(module * 0.32)), paint);
      case QrShape.dots:
        canvas.drawCircle(cell.center, module * 0.5, paint);
      case QrShape.diamond:
        final path = Path()
          ..moveTo(cell.center.dx, cell.top)
          ..lineTo(cell.right, cell.center.dy)
          ..lineTo(cell.center.dx, cell.bottom)
          ..lineTo(cell.left, cell.center.dy)
          ..close();
        canvas.drawPath(path, paint);
    }
  }

  void _drawLogo(Canvas canvas, Size size, Offset centre, double radius) {
    final plate = Rect.fromCircle(center: centre, radius: radius * 1.12);
    canvas.drawRRect(
      RRect.fromRectAndRadius(plate, Radius.circular(radius * 0.4)),
      Paint()..color = style.background,
    );
    final picture = logo;
    if (picture == null) return;
    final side = radius * 2;
    final target = Rect.fromCenter(center: centre, width: side, height: side);
    final source = Rect.fromLTWH(0, 0, picture.width.toDouble(), picture.height.toDouble());
    canvas.drawImageRect(picture, source, target, Paint()..filterQuality = FilterQuality.high);
  }

  @override
  bool shouldRepaint(QrPainter oldDelegate) =>
      oldDelegate.image != image || oldDelegate.style != style || oldDelegate.logo != logo;
}

QrImage? qrImageFor(String payload, {required bool withLogo}) {
  try {
    final code = QrCode.fromData(
      data: payload,
      errorCorrectLevel: withLogo ? QrErrorCorrectLevel.H : QrErrorCorrectLevel.M,
    );
    return QrImage(code);
  } on Exception {
    return null;
  } on ArgumentError {
    return null;
  }
}

Future<ui.Image?> decodeLogo(Uint8List bytes) async {
  try {
    final codec = await ui.instantiateImageCodec(bytes, targetWidth: 320);
    final frame = await codec.getNextFrame();
    return frame.image;
  } on Exception {
    return null;
  }
}
