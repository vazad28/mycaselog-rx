import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

part '../../generated/stats/provider/stats_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class StatsNotifier extends _$StatsNotifier {
  @override
  AsyncState<CaseModel> build() {
    return const AsyncStateInit<CaseModel>();
  }
}
