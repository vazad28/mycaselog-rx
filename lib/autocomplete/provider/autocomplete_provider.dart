import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

part '../../generated/autocomplete/provider/autocomplete_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
class AutoCompleteItem {
  // Optional if needed

  AutoCompleteItem(this.value, {this.extraData});
  final String value;
  final dynamic extraData;
}

@riverpod
class AutocompleteNotifier extends _$AutocompleteNotifier {
  @override
  AsyncState<AutoCompleteItem> build() {
    return const AsyncStateInit<AutoCompleteItem>();
  }
}
