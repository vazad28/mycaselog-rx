import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../ui_package.dart';

class AppTheme {
  AppTheme(
    BuildContext context,
    AppThemeConfig appThemeConfig,
  )   : themeContrast = appThemeConfig.themeContrast,
        textTheme = GoogleFonts.getTextTheme(appThemeConfig.fontName),
        _materialTheme = MaterialTheme(
          textTheme: GoogleFonts.getTextTheme(appThemeConfig.fontName),
          primaryColor: appThemeConfig.seedColor,
          secondaryColor: appThemeConfig.secondaryColor,
        );

  final TextTheme textTheme;
  final ThemeContrast themeContrast;
  final MaterialTheme _materialTheme; // Instance of MaterialTheme

  ThemeData lightTheme() {
    return switch (themeContrast) {
      ThemeContrast.standard => theme(_materialTheme.lightScheme()),
      ThemeContrast.medium => theme(_materialTheme.lightMediumContrastScheme()),
      ThemeContrast.high => theme(_materialTheme.lightHighContrastScheme()),
    };
  }

  ThemeData darkTheme() {
    return switch (themeContrast) {
      ThemeContrast.standard => theme(_materialTheme.darkScheme()),
      ThemeContrast.medium => theme(_materialTheme.darkMediumContrastScheme()),
      ThemeContrast.high => theme(_materialTheme.darkHighContrastScheme()),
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
          dividerTheme: DividerThemeData(
            color: colorScheme.onSurface.withAlpha(50),
            thickness: 0.5,
            //space: 1.0,
          ),
          snackBarTheme: SnackBarThemeData(
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppSpacing.lg)),
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: colorScheme.inverseSurface,
            actionTextColor: colorScheme.primary,
          ),
          radioTheme: RadioThemeData(
            fillColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.selected)) {
                return colorScheme.primary; // Selected color
              }
              return colorScheme.surfaceContainerHigh;
            }),
            overlayColor:
                WidgetStateProperty.all(Colors.transparent), // No ripple
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          checkboxTheme: CheckboxThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            fillColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.selected)) {
                return colorScheme.primary; // Customize selected color
              }
              return colorScheme.surfaceContainerHigh;
            }),
            checkColor:
                WidgetStateProperty.all(Colors.transparent), // Hides checkmark
            overlayColor: WidgetStateProperty.all(
                Colors.transparent), // No ripple if desired
            side: const BorderSide(
                color: Colors.grey), // Border color for unchecked state
          ),
          switchTheme: SwitchThemeData(
            thumbColor: WidgetStateProperty.resolveWith(
              (state) => state.contains(WidgetState.selected)
                  ? colorScheme.primary
                  : null,
            ),
            trackColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
                  ? colorScheme.primary.withAlpha(0x80)
                  : null,
            ),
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
            hintStyle: TextStyle(
              color: colorScheme.onSurface.withAlpha(50),
              overflow: TextOverflow.clip,
            ),
            // helperStyle: TextStyle(
            //     color: colorScheme.onSurface.withAlpha(50),
            //     overflow: TextOverflow.fade),
          ),
          dialogTheme: DialogThemeData(
            backgroundColor: Colors.white, // Or a similar light color
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(16.0), // Rounded corners like the image
            ),
            titleTextStyle: TextStyle(
              color: colorScheme.onSurface, // Use appropriate text color
              fontSize: 20.0,
              fontWeight: FontWeight.w600,
            ),
            contentTextStyle: TextStyle(
              color: colorScheme
                  .onSurfaceVariant, // Use a slightly lighter text color
              fontSize: 16.0,
            ),
            actionsPadding:
                const EdgeInsets.all(16.0), // Padding around the action buttons
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor:
                  colorScheme.onSurface, // Default text color for buttons
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(8.0), // Slightly rounded buttons
              ),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  colorScheme.primary, // Active button background color
              foregroundColor:
                  colorScheme.onPrimary, // Active button text color
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(8.0), // Slightly rounded buttons
              ),
            ),
          ),
          bottomSheetTheme: BottomSheetThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
          ));
}
