import 'dart:typed_data';

import 'package:flutter/material.dart';

enum QrShape { square, rounded, dots, diamond }

class QrStyle {
  const QrStyle({
    this.foreground = const Color(0xFF000000),
    this.gradientEnd,
    this.background = const Color(0xFFFFFFFF),
    this.shape = QrShape.square,
    this.logo,
  });

  final Color foreground;
  final Color? gradientEnd;
  final Color background;
  final QrShape shape;
  final Uint8List? logo;

  bool get isPlain =>
      gradientEnd == null &&
      logo == null &&
      shape == QrShape.square &&
      foreground == const Color(0xFF000000) &&
      background == const Color(0xFFFFFFFF);

  QrStyle copyWith({
    Color? foreground,
    Color? gradientEnd,
    bool clearGradient = false,
    Color? background,
    QrShape? shape,
    Uint8List? logo,
    bool clearLogo = false,
  }) {
    return QrStyle(
      foreground: foreground ?? this.foreground,
      gradientEnd: clearGradient ? null : gradientEnd ?? this.gradientEnd,
      background: background ?? this.background,
      shape: shape ?? this.shape,
      logo: clearLogo ? null : logo ?? this.logo,
    );
  }
}

const List<Color> qrPalette = [
  Color(0xFF000000),
  Color(0xFF087A80),
  Color(0xFF1B3A6B),
  Color(0xFF5B21B6),
  Color(0xFFB91C1C),
  Color(0xFF166534),
  Color(0xFF9A3412),
  Color(0xFF0F172A),
];
