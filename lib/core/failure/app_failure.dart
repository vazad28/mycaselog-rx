// lib/core/failure/app_failure.dart

import 'dart:developer' as console;

import 'package:auth_package/auth_package.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';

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

  void showFailureSnackBar({BuildContext? context}) {
    ScaffoldMessenger.of(
      context ?? AppVars.rootContext,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void log() {
    debugPrint('❌ [$code] $message');
    if (stackTrace != null) console.log(stackTrace.toString());
  }

  void showFailureDialog({BuildContext? context}) {
    showDialog<void>(
      context: context ?? AppVars.rootContext,
      builder:
          (context) => AlertDialog(
            title: Text('Error: $code'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  @override
  String toString() => '[$code]: $message';
}
