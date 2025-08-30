// // import 'package:data_package/data_package.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:l10n_package/l10n_package.dart';
// // import 'package:realm/realm.dart';
// // import 'package:ui_package/ui_package.dart';
// // import 'package:utils_package/utils_package.dart';

// // import '../../core/providers/providers.dart';
// // import '../widget/case_search_tile.dart';
// // import '../widget/media_search_tile.dart';
// // import '../widget/note_search_tile.dart';

// // The controller now extends Notifier
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../core/providers/providers.dart';

// class SearchViewController<T> {
//   SearchViewController({
//     required this.ref,
//   })  : _searchController = SearchController(),
//         _focusNode = FocusScopeNode();

//   final WidgetRef ref;

//   final SearchController _searchController;
//   final FocusNode _focusNode;

//   SearchController get searchController => _searchController;
//   FocusNode get focusNode => _focusNode;

//   String get _storageKey => '${T}_search_history';

//   List<String> get getSearchHistory =>
//       ref.read(localStorageProvider).sharedPrefs.getStringList(_storageKey) ??
//       [];

//   void addSearchHistory(String query) {
//     if (!state.contains(query)) {
//       final updatedHistory = [query, ...state];
//       if (updatedHistory.length > 25) {
//         updatedHistory.removeLast();
//       }
//       ref
//           .read(localStorageProvider)
//           .sharedPrefs
//           .setStringList(_storageKey, updatedHistory);
//       state = updatedHistory; // Update the state
//     }
//   }

//   void dispose() {
//     searchController.dispose();
//     focusNode.dispose();
//   }
// }

// // class SearchViewController<T> {
// //   SearchViewController({
// //     required this.ref,
// //     required this.onSearch,
// //   });

// //   final WidgetRef ref;
// //   final void Function(String) onSearch;

// //   final searchController = SearchController();
// //   final focusNode = FocusScopeNode();

// //   List<String> _history = [];

// //   void dispose() {
// //     searchController.dispose();
// //   }

// //   void loadHistory() {
// //     _history = ref.read(localStorageProvider).getCaseMediaRecentSearches();
// //   }

// //   void _updateHistory(String query) {
// //     if (!_history.contains(query)) {
// //       _history.insert(0, query);
// //       if (_history.length > 25) _history.removeLast();
// //       ref.read(localStorageProvider).setCaseMediaRecentSearches(_history);
// //     }
// //   }

// //   Future<void> _onSubmit(BuildContext context, String query) async {
// //     try {
// //       _updateHistory(query);
// //       searchController.text = query;
// //       onSearch(query);
// //       // context.mounted
// //       //     ? Navigator.of(context).pop()
// //       //     : debugPrint('Context is not mounted, cannot pop');
// //       focusNode.unfocus();
// //     } on Exception catch (err) {
// //       ref.read(dialogServiceProvider).showSnackBar('Error handling selection');
// //       debugPrint(err.toString());
// //     }
// //   }

// //   Iterable<Widget> buildSuggestions(BuildContext context) {
// //     final input = searchController.text.trim();
// //     final filtered = input.isNotEmpty
// //         ? _history.where((q) => q.toLowerCase().contains(input.toLowerCase()))
// //         : _history;

// //     if (filtered.isEmpty) {
// //       return [const Center(child: Text('No search history'))];
// //     }

// //     return filtered.map(
// //       (suggestion) => ListTile(
// //         dense: true,
// //         leading: const Icon(
// //           Icons.search,
// //           size: 16,
// //         ),
// //         title: Text(suggestion),
// //         trailing: IconButton(
// //           icon: const Icon(
// //             Icons.call_missed,
// //             size: 16,
// //           ),
// //           onPressed: () {
// //             searchController.text = suggestion;
// //             searchController.selection =
// //                 TextSelection.collapsed(offset: suggestion.length);
// //             focusNode.requestFocus();
// //           },
// //         ),
// //         contentPadding: const EdgeInsets.only(left: 12),
// //         onTap: () => _onSubmit(context, suggestion),
// //       ),
// //     );
// //   }

// //   Iterable<Widget> buildResults(
// //       BuildContext context, RealmResults<T>? results) {
// //     if (results == null) return [TitleWidget(title: S.of(context).noData)];

// //     if (T == CaseModel) {
// //       return (results as RealmResults<CaseModel>).map(CaseSearchTile.new);
// //     } else if (T == MediaModel) {
// //       return (results as RealmResults<MediaModel>).map(MediaSearchTile.new);
// //     } else if (T == NoteModel) {
// //       return (results as RealmResults<NoteModel>).map(NoteSearchTile.new);
// //     } else {
// //       throw AppFailure(message: S.of(context).unknownRequest);
// //     }
// //   }
// // }
