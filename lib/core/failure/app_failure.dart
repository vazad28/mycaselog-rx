// lib/core/failure/app_failure.dart

import 'package:auth_package/auth_package.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

import '../app_vars.dart';

part './failure_mapper.dart';

class AppFailure implements Exception {
  const AppFailure({
    required this.message,
    this.code = 'No Code',
    this.stackTrace,
  });

  final String message;
  final String? code;
  final StackTrace? stackTrace;

  void showFailureSnackBar({String? customMessage}) {
    ScaffoldMessenger.of(AppVars.rootContext)
        .showSnackBar(SnackBar(content: Text(customMessage ?? message)));
  }

  void log() {
    debugPrint('❌ [$code] $message');
    if (stackTrace != null) debugPrint(stackTrace.toString());
  }

  void showFailureDialog() {
    AppVars.rootContext.showInfoDialog(message, 'Error: $code');
  }

  @override
  String toString() => '[$code]: $message';
}
