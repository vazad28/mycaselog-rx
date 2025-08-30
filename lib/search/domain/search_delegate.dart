// A generic delegate to handle rendering suggestions and results
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realm/realm.dart';

abstract class CustomSearchDelegate<T> {
  const CustomSearchDelegate();

  String get storageKey => '${T}_search_history';

  TextEditingController get searchController;

  RealmResults<T>? search(WidgetRef ref, String searchTerm);
  void search1(WidgetRef ref, String searchTerm);
  void resetSearch(WidgetRef ref);

  List<String> getSearchHistory(WidgetRef ref);

  void setSearchHistory(WidgetRef ref, String? query);

  List<String> getSearchSuggestions(WidgetRef ref, String? searchTerm);

  Widget buildSuggestions(
    BuildContext context,
    Iterable<String> suggestions, {
    required void Function(String) onTap,
  });

  Iterable<Widget> buildResults(RealmResults<T>? results);

  void close() {}
}
