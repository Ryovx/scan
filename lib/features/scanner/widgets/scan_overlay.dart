import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The frame a person lines a code up inside: dimmed surround, four corner
/// marks, and a slow travelling line. Everything here is painted once; only
/// the line animates, inside its own repaint boundary.
class ScanOverlay extends StatelessWidget {
  const ScanOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = math.min(constraints.maxWidth, constraints.maxHeight) * 0.66;
        final rect = Rect.fromCenter(
          center: Offset(constraints.maxWidth / 2, constraints.maxHeight / 2 - constraints.maxHeight * 0.04),
          width: side,
          height: side,
        );
        return Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: _SurroundPainter(rect)),
            ),
            Positioned.fromRect(
              rect: rect,
              child: const RepaintBoundary(child: _ScanningLine()),
            ),
            Positioned.fromRect(
              rect: rect.inflate(1),
              child: CustomPaint(painter: _CornersPainter(accent)),
            ),
          ],
        );
      },
    );
  }
}

class _ScanningLine extends StatefulWidget {
  const _ScanningLine();

  @override
  State<_ScanningLine> createState() => _ScanningLineState();
}

class _ScanningLineState extends State<_ScanningLine> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: const EdgeInsets.all(18),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => Align(
          alignment: Alignment(0, _controller.value * 2 - 1),
          child: child,
        ),
        child: Container(
          height: 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [accent.withValues(alpha: 0), accent.withValues(alpha: 0.9), accent.withValues(alpha: 0)],
            ),
            boxShadow: [BoxShadow(color: accent.withValues(alpha: 0.35), blurRadius: 12, spreadRadius: 1)],
          ),
        ),
      ),
    );
  }
}

class _SurroundPainter extends CustomPainter {
  const _SurroundPainter(this.window);

  final Rect window;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0x66000000);
    final rounded = RRect.fromRectAndRadius(window, const Radius.circular(28));
    final path = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addRRect(rounded),
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_SurroundPainter oldDelegate) => oldDelegate.window != window;
}

class _CornersPainter extends CustomPainter {
  const _CornersPainter(this.colour);

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = colour
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final arm = size.shortestSide * 0.17;
    const radius = 24.0;
    final left = 0.0;
    final top = 0.0;
    final right = size.width;
    final bottom = size.height;

    final path = Path()
      ..moveTo(left, top + arm)
      ..lineTo(left, top + radius)
      ..quadraticBezierTo(left, top, left + radius, top)
      ..lineTo(left + arm, top)
      ..moveTo(right - arm, top)
      ..lineTo(right - radius, top)
      ..quadraticBezierTo(right, top, right, top + radius)
      ..lineTo(right, top + arm)
      ..moveTo(right, bottom - arm)
      ..lineTo(right, bottom - radius)
      ..quadraticBezierTo(right, bottom, right - radius, bottom)
      ..lineTo(right - arm, bottom)
      ..moveTo(left + arm, bottom)
      ..lineTo(left + radius, bottom)
      ..quadraticBezierTo(left, bottom, left, bottom - radius)
      ..lineTo(left, bottom - arm);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CornersPainter oldDelegate) => oldDelegate.colour != colour;
}
