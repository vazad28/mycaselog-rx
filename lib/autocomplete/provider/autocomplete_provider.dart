import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

part '../../generated/autocomplete/provider/autocomplete_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
class AutoCompleteItem {
  final String value;
  final dynamic extraData; // Optional if needed

  AutoCompleteItem(this.value, {this.extraData});
}

@riverpod
class AutocompleteNotifier extends _$AutocompleteNotifier {
  @override
  StateOf<AutoCompleteItem> build() {
    return const StateOf<AutoCompleteItem>.init();
  }
}
