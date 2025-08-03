import 'package:flutter/material.dart';

class MaterialTheme {
  const MaterialTheme(this.textTheme);

  final TextTheme textTheme;

  static ColorScheme lightScheme() {
    return ColorScheme.fromSeed(
      seedColor: const Color(0xFF034383),
      contrastLevel: -0.8,
    );
  }

  static ColorScheme lightMediumContrastScheme() {
    return ColorScheme.fromSeed(
      seedColor: const Color(0xFF094070),
      contrastLevel: 0,
    );
  }

  static ColorScheme lightHighContrastScheme() {
    return ColorScheme.fromSeed(
      seedColor: const Color(0xff002341),
      contrastLevel: 1,
    );
  }

  static ColorScheme darkScheme() {
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: const Color(0xFFB9880E),
      contrastLevel: -0.8,
    );
  }

  static ColorScheme darkMediumContrastScheme() {
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: const Color.fromARGB(255, 189, 138, 10),
      contrastLevel: 0,
    );
  }

  static ColorScheme darkHighContrastScheme() {
    return ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: const Color.fromARGB(255, 92, 66, 0),
      contrastLevel: 1,
    );
  }

  List<ExtendedColor> get extendedColors => [];
}

class ExtendedColor {
  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });

  final Color seed;
  final Color value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}

// class MaterialTheme {
//   const MaterialTheme({
//     required this.textTheme,
//     required this.primaryColor,
//     required this.secondaryColor,
//   });

//   final TextTheme textTheme;
//   final Color primaryColor;
//   final Color secondaryColor;

//   ColorScheme lightScheme() {
//     return ColorScheme.fromSeed(
//       seedColor: primaryColor,
//       secondary: secondaryColor,
//     );
//   }

//   ColorScheme lightMediumContrastScheme() {
//     final mediumContrastPrimary = _adjustColorBrightness(primaryColor, -0.1);
//     final mediumContrastSecondary =
//         _adjustColorBrightness(secondaryColor, -0.1);
//     return ColorScheme.fromSeed(
//       seedColor: mediumContrastPrimary,
//       secondary: mediumContrastSecondary,
//     );
//   }

//   ColorScheme lightHighContrastScheme() {
//     final highContrastPrimary = _adjustColorBrightness(primaryColor, -0.2);
//     final highContrastSecondary = _adjustColorBrightness(secondaryColor, -0.2);
//     return ColorScheme.fromSeed(
//       seedColor: highContrastPrimary,
//       secondary: highContrastSecondary,
//     );
//   }

//   ColorScheme darkScheme() {
//     return ColorScheme.fromSeed(
//       brightness: Brightness.dark,
//       seedColor: primaryColor,
//       secondary: secondaryColor,
//     );
//   }

//   ColorScheme darkMediumContrastScheme() {
//     final mediumContrastPrimary = _adjustColorBrightness(primaryColor, 0.1);
//     final mediumContrastSecondary = _adjustColorBrightness(secondaryColor, 0.1);
//     return ColorScheme.fromSeed(
//       brightness: Brightness.dark,
//       seedColor: mediumContrastPrimary,
//       secondary: mediumContrastSecondary,
//     );
//   }

//   ColorScheme darkHighContrastScheme() {
//     final highContrastPrimary = _adjustColorBrightness(primaryColor, 0.2);
//     final highContrastSecondary = _adjustColorBrightness(secondaryColor, 0.2);
//     return ColorScheme.fromSeed(
//       brightness: Brightness.dark,
//       seedColor: highContrastPrimary,
//       secondary: highContrastSecondary,
//     );
//   }

//   // Helper function to adjust color brightness
//   static Color _adjustColorBrightness(Color color, double factor) {
//     final hsl = HSLColor.fromColor(color);
//     final newLightness = (hsl.lightness + factor).clamp(0.0, 1.0);
//     return hsl.withLightness(newLightness).toColor();
//   }
// }
