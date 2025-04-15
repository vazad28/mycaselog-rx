import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../../core/exceptions/exceptions.dart';

part '../../../generated/features/stats/provider/stats_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class StatsNotifier extends _$StatsNotifier with ExceptionHandlingMixin {
  @override
  StateOf<CaseModel> build() {
    return const StateOf<CaseModel>.init();
  }
}
