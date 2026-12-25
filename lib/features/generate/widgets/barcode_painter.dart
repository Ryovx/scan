import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';

class BarcodePainter extends CustomPainter {
  const BarcodePainter(this.elements, this.designSize, this.ink);

  final List<BarcodeElement> elements;
  final Size designSize;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    if (designSize.isEmpty) return;
    canvas.save();
    canvas.scale(size.width / designSize.width, size.height / designSize.height);
    final paint = Paint()..color = ink;
    for (final element in elements) {
      if (element is! BarcodeBar || !element.black) continue;
      canvas.drawRect(Rect.fromLTRB(element.left, element.top, element.right, element.bottom), paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(BarcodePainter oldDelegate) =>
      oldDelegate.elements != elements || oldDelegate.ink != ink || oldDelegate.designSize != designSize;
}
