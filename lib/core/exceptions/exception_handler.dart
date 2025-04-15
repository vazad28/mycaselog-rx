import 'dart:developer' as console;

import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:realm/realm.dart';
import 'app_exception.dart';

extension ExceptionHandling on Exception {
  AppException toAppException([StackTrace? stackTrace]) {
    return switch (this) {
      NetworkException() => AppException(
        message: 'Network error: ${toString()}',
        code: 'network_error',
        stackTrace: stackTrace,
      ),
      AuthException() => AppException(
        message: 'Auth error: ${toString()}',
        code: 'auth_error',
        stackTrace: stackTrace,
      ),
      _ => AppException(
        message: 'Unknown error: ${toString()}',
        code: 'unknown_error',
        stackTrace: stackTrace,
      ),
    };
  }

  void showExceptionDialog(BuildContext context, {StackTrace? stackTrace}) {
    final exception = toAppException(stackTrace);
    showDialog<void>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Error: ${exception.code}'),
            content: Text(exception.message),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  void showExceptionSnackBar(
    BuildContext context, {
    StackTrace? stackTrace,
    String? message,
  }) {
    final exception = toAppException(stackTrace);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message ?? exception.message)));
  }

  void logException([StackTrace? stackTrace]) {
    final exception = toAppException();
    debugPrint('❌ [${exception.code}] ${exception.message}');
    if (stackTrace != null) console.log(stackTrace.toString());
  }

  Future<void> realmLogException(Realm realm, AppException exception) async {
    realm.write(() {
      realm.add(
        ErrorLogX.zero()
          ..code = exception.code
          ..message = exception.message
          ..stackTrace = exception.stackTrace?.toString(),
      );
    });
  }
}
