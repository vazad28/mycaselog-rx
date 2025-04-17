// Enum for theme contrast levels
import 'package:flutter/material.dart';

enum ThemeContrast { standard, medium, high }

class AppThemeConfig {
  final Color seedColor;
  final Color secondaryColor;
  final String fontName; // Stores Google Fonts font name (e.g., 'Roboto')
  final ThemeContrast themeContrast;
  final ThemeMode themeMode;

  AppThemeConfig({
    required this.seedColor,
    required this.secondaryColor,
    this.fontName = 'Roboto',
    this.themeContrast = ThemeContrast.standard,
    this.themeMode = ThemeMode.system,
  });

  // Create a copy of AppThemeConfig with updated properties
  AppThemeConfig copyWith({
    Color? seedColor,
    Color? secondaryColor,
    String? fontName,
    ThemeContrast? themeContrast,
    ThemeMode? themeMode,
  }) {
    return AppThemeConfig(
      seedColor: seedColor ?? this.seedColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      fontName: fontName ?? this.fontName,
      themeContrast: themeContrast ?? this.themeContrast,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  // Convert AppThemeConfig to JSON
  Map<String, dynamic> toJson() {
    return {
      'seedColor': seedColor.toARGB32(),
      'secondaryColor': secondaryColor.toARGB32(),
      'fontName': fontName,
      'themeContrast': themeContrast.toString(),
      'themeMode': themeMode.toString(),
    };
  }

  // Create AppThemeConfig from JSON
  factory AppThemeConfig.fromJson(Map<String, dynamic> json) {
    return AppThemeConfig(
      seedColor: Color(json['seedColor'] as int),
      secondaryColor: Color(json['secondaryColor'] as int),
      fontName: json['fontName'] as String? ?? 'Roboto',
      themeContrast: ThemeContrast.values.firstWhere(
        (e) => e.toString() == json['themeContrast'],
        orElse: () => ThemeContrast.standard,
      ),
      themeMode: ThemeMode.values.firstWhere(
        (e) => e.toString() == json['themeMode'],
        orElse: () => ThemeMode.system,
      ),
    );
  }
}
