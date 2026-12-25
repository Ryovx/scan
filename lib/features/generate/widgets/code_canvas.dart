import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';

import 'barcode_painter.dart';

class CodeCanvas extends StatelessWidget {
  const CodeCanvas({
    super.key,
    required this.elements,
    required this.designSize,
    required this.twoDimensional,
  });

  final List<BarcodeElement> elements;
  final Size designSize;
  final bool twoDimensional;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: designSize.width / designSize.height,
      child: ColoredBox(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: CustomPaint(
            painter: BarcodePainter(elements, designSize, Colors.black),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }
}
