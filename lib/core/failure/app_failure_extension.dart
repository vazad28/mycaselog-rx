part of './app_failures.dart';

// Extension methods for AppFailure
extension AppFailureX on AppFailure {
  void showSnackBar([String? message]) {
    ScaffoldMessenger.of(AppVars.rootContext).showSnackBar(
      SnackBar(
        content: Text(message ?? this.message),
      ),
    );
  }

  void log() {
    debugPrint('❌ [$code] $message');
    if (stackTrace != null) {
      debugPrint(stackTrace.toString());
    }
  }

  void showInfoDialog() {
    AppVars.rootContext.showInfoDialog(message, 'Error: $code');
  }
}
