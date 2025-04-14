// exception_mixin.dart

import 'package:flutter/material.dart';

import 'app_exception.dart';
import 'exception_handler.dart';

mixin ExceptionHandlingMixin {
  // Convert any Exception to AppException
  AppException toAppException(Exception e, [StackTrace? stackTrace]) {
    return e.toAppException(stackTrace);
  }

  // Show dialog based on the Exception
  void showExceptionDialog(
    BuildContext context,
    Exception e, {
    StackTrace? stackTrace,
  }) {
    e.showExceptionDialog(context, stackTrace: stackTrace);
  }

  // Show snackbar based on the Exception
  void showExceptionSnackBar(
    BuildContext context,
    Exception e, {
    StackTrace? stackTrace,
  }) {
    e.showExceptionSnackBar(context, stackTrace: stackTrace);
  }

  // Log the exception (you could add more logic here for logging)
  void logException(Exception e) {
    e.logException();
  }
}
