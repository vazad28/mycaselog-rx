import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../../core/exceptions/exception_handler_mixin.dart';

part '../../../generated/features/cases/provider/cases_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class CasesNotifier extends _$CasesNotifier with ExceptionHandlingMixin {
  @override
  StateOf<CaseModel> build() {
    return const StateOf<CaseModel>.init();
  }
}
