import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/providers.dart';

class SearchViewController<T> {
  SearchViewController({
    required this.ref,
    required this.searchController,
    required this.focusNode,
  });

  final Ref ref;
  final SearchController searchController;
  final FocusScopeNode focusNode;

  //List<String> get history;

  String get _storageKey => '${T}_search_history';

  List<String> get getSearchHistory =>
      ref.read(localStorageProvider).sharedPrefs.getStringList(_storageKey) ??
      [];

  void setSearchHistory(List<String> history) {
    ref
        .read(localStorageProvider)
        .sharedPrefs
        .setStringList(_storageKey, history);
  }

  void dispose() {
    searchController.dispose();
  }
}
