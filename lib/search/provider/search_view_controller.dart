import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/providers.dart';

class SearchViewController<T> {
  SearchViewController({
    required this.ref,
    required this.onSearch,
  });

  final WidgetRef ref;
  final void Function(String) onSearch;

  final searchController = SearchController();
  final focusNode = FocusScopeNode();

  List<String> _history = [];

  void dispose() {
    searchController.dispose();
  }

  void loadHistory() {
    _history = ref.read(localStorageProvider).getCaseMediaRecentSearches();
  }

  void _updateHistory(String query) {
    if (!_history.contains(query)) {
      _history.insert(0, query);
      if (_history.length > 25) _history.removeLast();
      ref.read(localStorageProvider).setCaseMediaRecentSearches(_history);
    }
  }

  Future<void> _onSubmit(BuildContext context, String query) async {
    try {
      _updateHistory(query);
      searchController.text = query;
      onSearch(query);
      context.mounted
          ? Navigator.of(context).pop()
          : debugPrint('Context is not mounted, cannot pop');
      focusNode.unfocus();
    } on Exception catch (err) {
      ref.read(dialogServiceProvider).showSnackBar('Error handling selection');
      debugPrint(err.toString());
    }
  }

  Iterable<Widget> buildSuggestions(BuildContext context) {
    final input = searchController.text.trim();
    final filtered = input.isNotEmpty
        ? _history.where((q) => q.toLowerCase().contains(input.toLowerCase()))
        : _history;

    if (filtered.isEmpty) {
      return [const Center(child: Text('No search history'))];
    }

    return filtered.map(
      (suggestion) => ListTile(
        dense: true,
        leading: const Icon(Icons.history),
        title: Text(suggestion),
        trailing: IconButton(
          icon: const Icon(Icons.call_missed),
          onPressed: () {
            searchController.text = suggestion;
            searchController.selection =
                TextSelection.collapsed(offset: suggestion.length);
            focusNode.requestFocus();
          },
        ),

        onTap: () => _onSubmit(context, suggestion),
        // searchController.text = suggestion;
        // widget.onSearch(s.toString());
      ),
      //  ListTile(
      //   dense: true,
      //   leading: const Icon(Icons.history),
      //   title: Text(suggestion),
      //   trailing: IconButton(
      //     icon: const Icon(Icons.call_missed),
      //     onPressed: () {
      //       searchController.text = suggestion;
      //       searchController.selection =
      //           TextSelection.collapsed(offset: suggestion.length);
      //       focusNode.requestFocus();
      //     },
      //   ),
      //   onTap: () => onSubmit(context, suggestion),
    );
  }
}
