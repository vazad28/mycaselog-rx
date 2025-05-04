import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realm/realm.dart';

import '../../core/providers/providers.dart';
import '../view/search_view_results.dart';
import '../view/search_view_suggestions.dart';

class SearchViewController<T> {
  SearchViewController({
    required this.ref,
    required this.onSearch,
  });

  final WidgetRef ref;
  final RealmResults<T>? Function(String) onSearch;

  final searchController = SearchController();
  final focusNode = FocusScopeNode();

  List<String> _history = [];
  RealmResults<T>? _results;
  bool _showResults = false;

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

  Future<void> onSelect(String query) async {
    try {
      _updateHistory(query);
      _results = onSearch(query);
      _showResults = true;
      searchController.text = query;
    } on Exception catch (err) {
      ref.read(dialogServiceProvider).showSnackBar('Error handling selection');
      debugPrint(err.toString());
    }
  }

  Widget buildView(Iterable<Widget> children) {
    return PageTransitionSwitcher(
      reverse: !_showResults,
      transitionBuilder: (child, animation, secondaryAnimation) =>
          SharedAxisTransition(
        animation: animation,
        secondaryAnimation: secondaryAnimation,
        transitionType: SharedAxisTransitionType.horizontal,
        child: child,
      ),
      child: _showResults
          ? ResultsView<T>(_results)
          : SuggestionsView(
              _history,
              onDelete: (index) {
                _history.removeAt(index);
                ref
                    .watch(localStorageProvider)
                    .setCaseMediaRecentSearches(_history);
              },
              controller: searchController,
              focusNode: focusNode,
              onSelect: onSelect,
            ),
    );
  }

  Iterable<Widget> buildSuggestions(BuildContext context) {
    final input = searchController.text.trim();
    final filtered = input.isNotEmpty
        ? _history.where((q) => q.toLowerCase().contains(input.toLowerCase()))
        : _history;

    if (_showResults && _results != null) {
      return buildResultTiles<T>(_results!);
    }

    if (filtered.isEmpty) {
      return [const Center(child: Text('No search history'))];
    }

    return filtered.map((suggestion) => ListTile(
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
          onTap: () => onSelect(suggestion),
        ),);
  }
}
