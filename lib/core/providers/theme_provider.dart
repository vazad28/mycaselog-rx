part of './providers.dart';

@riverpod
class ThemeConfig extends _$ThemeConfig {
  @override
  AppThemeConfig build() {
    final sharedPrefs = ref.watch(sharedPrefsProvider);

    final themeJson = sharedPrefs.getString('currentTheme');

    // if (themeJson != null) {
    //   final themeMap = jsonDecode(themeJson) as Map<String, dynamic>;
    //   return AppThemeConfig.fromJson(themeMap);
    // }

    // Example usage configuration
    return AppThemeConfig(
      seedColor: const Color(0xFF607D8B),
      secondaryColor: const Color(0xFFCC7A29),
    );
  }

  void setThemeMode(ThemeMode mode) {
    state = state.copyWith(themeMode: mode);
    _saveThemeToSharedPreferences();
  }

  void setThemeFont(String fontName) {
    state = state.copyWith(fontName: fontName);
    _saveThemeToSharedPreferences();
  }

  void setThemeContrastModel(ThemeContrast contrast) {
    state = state.copyWith(themeContrast: contrast);
    _saveThemeToSharedPreferences();
  }

  Future<void> _saveThemeToSharedPreferences() async {
    final themeJson = jsonEncode(state.toJson());
    final sharedPrefs = ref.watch(sharedPrefsProvider);
    await sharedPrefs.setString('currentTheme', themeJson);
  }
}

@riverpod
ThemeData currentTheme(Ref ref, BuildContext context) {
  final brightness = View.of(context).platformDispatcher.platformBrightness;
  final appThemeConfig = ref.watch(themeConfigProvider);
  final theme = AppTheme(context, appThemeConfig);

  final currentTheme = switch (appThemeConfig.themeMode) {
    ThemeMode.system => brightness == Brightness.light
        ? theme.lightTheme()
        : theme.darkTheme().copyWith(
              cupertinoOverrideTheme: const CupertinoThemeData(
                textTheme: CupertinoTextThemeData(), // This is required
              ),
            ),
    ThemeMode.light => theme.lightTheme(),
    ThemeMode.dark => theme.darkTheme().copyWith(
          cupertinoOverrideTheme: const CupertinoThemeData(
            textTheme: CupertinoTextThemeData(), // This is required
          ),
        ),
  };
  return currentTheme;
}
