// theme_extensions.dart

import 'package:flutter/material.dart';

extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
  Color get subTitleColor => theme.colorScheme.onSurfaceVariant;
}

extension TextThemeX on TextStyle? {
  TextStyle? lighter(BuildContext context, [int alpha = 150]) {
    return this?.copyWith(
      color: Theme.of(context).colorScheme.onSurface.withAlpha(alpha),
    );
  }

  TextStyle? get bold => this?.copyWith(fontWeight: FontWeight.bold);
}

extension ColorModifierX on Color {
  /// darken a color
  Color darker([double amount = .1]) {
    assert(
      amount >= 0 && amount <= 1,
      'amount has to be more than 0 and less than 1',
    );

    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));

    return hslDark.toColor();
  }

  /// lighten a color
  Color lighter([double amount = .1]) {
    assert(
      amount >= 0 && amount <= 1,
      'amount has to be more than 0 and less than 1',
    );

    final hsl = HSLColor.fromColor(this);
    final hslLight =
        hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));

    return hslLight.toColor();
  }
}
