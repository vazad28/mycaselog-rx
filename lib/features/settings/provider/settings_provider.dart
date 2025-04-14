import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';
import '../../../core/exceptions/exception_handler_mixin.dart';

part '../../../generated/features/settings/provider/settings_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class SettingsNotifier extends _$SettingsNotifier with ExceptionHandlingMixin {
  @override
  StateOf<SettingsModel> build() {
    return const StateOf<SettingsModel>.init();
  }
}
