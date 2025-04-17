import 'package:flutter/material.dart';

class MaterialTheme {
  const MaterialTheme(this.textTheme);

  final TextTheme textTheme;

  static ColorScheme lightScheme() {
    return ColorScheme.fromSeed(
      seedColor: const Color(0xFF034383),
    );
  }

  static ColorScheme lightMediumContrastScheme() {
    return ColorScheme.fromSeed(
      seedColor: const Color(0xFF094070),
    );
  }

  static ColorScheme lightHighContrastScheme() {
    return ColorScheme.fromSeed(
      seedColor: const Color(0xff002341),
    );
  }

  static ColorScheme darkScheme() {
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: const Color(0xFFB9880E),
    );
  }

  static ColorScheme darkMediumContrastScheme() {
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: const Color(0xFFAC7C03),
    );
  }

  static ColorScheme darkHighContrastScheme() {
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: const Color(0xFF936901),
    );
  }
}
