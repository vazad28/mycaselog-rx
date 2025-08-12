import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part '../../generated/autocomplete/provider/autocomplete_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
// The AutoCompleteItem class remains unchanged and is already well-designed.
class AutoCompleteItem {
  AutoCompleteItem(this.value, {this.extraData});
  final String value;
  final dynamic extraData;
}

final searchTextProvider = StateProvider.autoDispose<String>((_) => '');

// 1. Refactor AutocompleteNotifier to use the optimized approach.
@riverpod
class AutoCompleteNotifier extends _$AutoCompleteNotifier {
  late final Future<List<AutoCompleteItem>> Function(String) _searchCallback;

  //    This allows the notifier to hold multiple search results.
  @override
  AsyncValue<List<AutoCompleteItem>> build(
    Future<List<AutoCompleteItem>> Function(String) searchCallback,
  ) {
    // Store the callback for later
    _searchCallback = searchCallback;

    // Initial state is empty results
    return const AsyncValue.data([]);
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      state = const AsyncValue.data([]);
      return;
    }

    state = const AsyncValue.loading();
    try {
      final results = await _searchCallback(query);
      state = AsyncValue.data(results);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
