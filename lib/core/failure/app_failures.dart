import 'package:auth_package/auth_package.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';
import 'package:utils_package/utils_package.dart';

import '../app_vars.dart';

part './app_failure_extension.dart';
part './app_failure_mapper.dart';

class UnknownAppFailure extends AppFailure {
  UnknownAppFailure({String? message, StackTrace? stacktrace})
      : super(
          message: message ?? S.current.unknownAppActionFailure,
          stackTrace: stacktrace,
        );
}

class UnknownAppActionFailure extends AppFailure {
  UnknownAppActionFailure({String? message, StackTrace? stacktrace})
      : super(
          message: message ?? S.current.unknownAppFailure,
          stackTrace: stacktrace,
        );
}
