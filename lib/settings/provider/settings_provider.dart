import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

part '../../generated/settings/provider/settings_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class SettingsNotifier extends _$SettingsNotifier {
  @override
  StateOf<SettingsModel> build() {
    return const StateOf<SettingsModel>.init();
  }
}
