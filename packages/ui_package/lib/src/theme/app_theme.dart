import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../ui_package.dart';
import 'theme.dart';

class AppTheme {
  AppTheme(
    BuildContext context,
    AppThemeConfig appThemeConfig,
  )   : themeContrast = appThemeConfig.themeContrast,
        textTheme = GoogleFonts.getTextTheme(appThemeConfig.fontName);

  final TextTheme textTheme;
  final ThemeContrast themeContrast;

  ThemeData lightTheme() {
    return switch (themeContrast) {
      ThemeContrast.standard => theme(MaterialTheme.lightScheme()),
      ThemeContrast.medium => theme(MaterialTheme.lightMediumContrastScheme()),
      ThemeContrast.high => theme(MaterialTheme.lightHighContrastScheme()),
    };
  }

  ThemeData darkTheme() {
    return switch (themeContrast) {
      ThemeContrast.standard => theme(MaterialTheme.darkScheme()),
      ThemeContrast.medium => theme(MaterialTheme.darkMediumContrastScheme()),
      ThemeContrast.high => theme(MaterialTheme.darkHighContrastScheme()),
    };
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
        useMaterial3: true,
        brightness: colorScheme.brightness,
        colorScheme: colorScheme,
        textTheme: textTheme.apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
        ),
        scaffoldBackgroundColor: colorScheme.surface,
        canvasColor: colorScheme.surface,
      ).copyWith(
        snackBarTheme: SnackBarThemeData(
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(AppSpacing.lg)),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: colorScheme.inverseSurface,
          actionTextColor: colorScheme.primary,
        ),
        inputDecorationTheme: InputDecorationTheme(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: const EdgeInsets.all(AppSpacing.lg),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: colorScheme.onSurface.withAlpha(50),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: colorScheme.onSurface.withAlpha(50),
            ),
          ),
          hintStyle: TextStyle(color: colorScheme.onSurface.withAlpha(50)),
        ),
      );
}
