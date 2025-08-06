// lib/core/failure/app_failure.dart

import 'package:auth_package/auth_package.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';
import 'package:utils_package/utils_package.dart';

import '../app_vars.dart';

part './app_failure_mapper.dart';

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
