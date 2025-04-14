import 'dart:io' as io;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl_standalone.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/providers/providers.dart';

///
/// Bootstrap function
/// A function to abstract away the creation of async code for main
/// It returns the provider container
///
Future<ProviderContainer> bootstrap(FirebaseAuth firebaseAuthInstance) async {
  /// Register error handlers. For more info, see:
  // await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);
  _registerErrorHandlers(); // Register error handler earliest possible

  /// Find the system locale and set it as the default for internationalization operations
  await findSystemLocale();

  /// get the app directory
  final appDir = await getApplicationDocumentsDirectory();

  /// In debug mode we print the cache dir for local file access
  if (kDebugMode) {
    final cacheDir = await io.Directory(appDir.path).create(recursive: true);
    debugPrint(cacheDir.path);
  }

  /// create an instance of shared preferences
  final sharedPreferences = await SharedPreferences.getInstance();

  final container = ProviderContainer(
    // only for Flutter, dart apps require listening to container to get changes as
    // ProviderObserver plugs into the widget lifecycle.
    overrides: [
      firebaseAuthInstanceProvider.overrideWithValue(firebaseAuthInstance),
      sharedPrefsProvider.overrideWithValue(sharedPreferences),
      appDirPathProvider.overrideWithValue(appDir.path),
    ],
    //observers: [_Logger()],
  );

  /// call read on these providers to self initialize them for app use
  return container;
}

void _registerErrorHandlers() {
  // * Show some error UI if any uncaught exception happens
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    debugPrint(details.toString());
    if (kReleaseMode) {
      // Consider logging to a service like Sentry or Firebase Crashlytics
      // FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    }
  };
  // * Handle errors from the underlying platform/OS
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    debugPrint('Platform error: $error\nStack trace: $stack');
    return true;
  };
  // * Show some error UI when any widget in the app fails to build
  ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
    return CustomError(errorDetails: errorDetails);
  };
}

/// Error page for FlutterError
class CustomError extends StatelessWidget {
  const CustomError({required this.errorDetails, super.key, this.page});

  final FlutterErrorDetails errorDetails;
  final Widget? page;

  @override
  Widget build(BuildContext context) {
    // Consider providing a more user-friendly message in release mode
    final errorMessage =
        kDebugMode
            ? "Something went wrong.\nStack trace: ${errorDetails.stack?.toString() ?? '(no stack trace stored in error)'}"
            : 'Oops! Something went wrong. Please try again later.';

    return Material(
      child: Center(
        child: Card(
          color: Colors.redAccent, // Using a slightly less harsh red
          margin: const EdgeInsets.all(16), // Add some margin
          child: Padding(
            padding: const EdgeInsets.all(16), // Increased padding
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, color: Colors.white, size: 48),
                const SizedBox(height: 16),
                Text(
                  errorMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                if (kDebugMode && errorDetails.stack != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Debug Info: ${errorDetails.exception}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ),
                // Optional: Add a retry button if appropriate
                // if (page != null)
                //   Padding(
                //     padding: const EdgeInsets.only(top: 16.0),
                //     child: ElevatedButton(
                //       onPressed: () {
                //         // Implement retry logic, e.g., Navigator.pushReplacement(...)
                //       },
                //       child: const Text('Retry'),
                //     ),
                //   ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
