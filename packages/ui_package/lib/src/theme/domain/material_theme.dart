import 'package:flutter/material.dart';

class MaterialTheme {
  const MaterialTheme({
    required this.textTheme,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final TextTheme textTheme;
  final Color primaryColor;
  final Color secondaryColor;

  ColorScheme lightScheme() {
    return ColorScheme.fromSeed(
      seedColor: primaryColor,
      secondary: secondaryColor,
    );
  }

  ColorScheme lightMediumContrastScheme() {
    final mediumContrastPrimary = _adjustColorBrightness(primaryColor, -0.1);
    final mediumContrastSecondary =
        _adjustColorBrightness(secondaryColor, -0.1);
    return ColorScheme.fromSeed(
      seedColor: mediumContrastPrimary,
      secondary: mediumContrastSecondary,
    );
  }

  ColorScheme lightHighContrastScheme() {
    final highContrastPrimary = _adjustColorBrightness(primaryColor, -0.2);
    final highContrastSecondary = _adjustColorBrightness(secondaryColor, -0.2);
    return ColorScheme.fromSeed(
      seedColor: highContrastPrimary,
      secondary: highContrastSecondary,
    );
  }

  ColorScheme darkScheme() {
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: primaryColor,
      secondary: secondaryColor,
    );
  }

  ColorScheme darkMediumContrastScheme() {
    final mediumContrastPrimary = _adjustColorBrightness(primaryColor, 0.1);
    final mediumContrastSecondary = _adjustColorBrightness(secondaryColor, 0.1);
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: mediumContrastPrimary,
      secondary: mediumContrastSecondary,
    );
  }

  ColorScheme darkHighContrastScheme() {
    final highContrastPrimary = _adjustColorBrightness(primaryColor, 0.2);
    final highContrastSecondary = _adjustColorBrightness(secondaryColor, 0.2);
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: highContrastPrimary,
      secondary: highContrastSecondary,
    );
  }

  // Helper function to adjust color brightness
  static Color _adjustColorBrightness(Color color, double factor) {
    final hsl = HSLColor.fromColor(color);
    final newLightness = (hsl.lightness + factor).clamp(0.0, 1.0);
    return hsl.withLightness(newLightness).toColor();
  }
}
