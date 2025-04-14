part of 'providers.dart';

abstract class SharedPrefsKeys {
  static const hasOnboarded = 'hasOnboarded';
}

/// SharedPreferences provider
@Riverpod(keepAlive: true)
SharedPreferences sharedPrefs(Ref ref) {
  throw UnimplementedError();
}
