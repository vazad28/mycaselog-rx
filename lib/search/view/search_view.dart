import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../domain/search_view_controller.dart';
import '../search.dart';

enum SearchBarStyle { icon, bar }

class SearchView<T> extends ConsumerStatefulWidget {
  const SearchView({
    required this.anchorStyle,
    required this.onSearch,
    required this.controller,
    this.hintText = 'search',
    this.trailingWidget,
    super.key,
  });

  final SearchBarStyle anchorStyle;
  final List<Widget>? Function(String?) onSearch;
  final SearchViewController<T> controller;
  final Widget? trailingWidget;
  final String? hintText;

  @override
  ConsumerState<SearchView<T>> createState() => _SearchViewState<T>();
}

class _SearchViewState<T> extends ConsumerState<SearchView<T>> {
  List<String> _history = [];

  @override
  void initState() {
    super.initState();
    // Initialize the controller and load search history after the first frame
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _history = widget.controller.getSearchHistory;
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _updateSearchHistory(String query) {
    if (!_history.contains(query)) {
      _history.insert(0, query);
      if (_history.length > 25) _history.removeLast();
      widget.controller.setSearchHistory(_history);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      searchController: widget.controller.searchController,
      viewHintText: widget.hintText,
      viewLeading: BackButton(
        onPressed: () {
          Navigator.of(context).pop();
          widget.controller.searchController.clear();
          widget.controller.focusNode.unfocus();
        },
      ),
      builder: (context, searchController) {
        return SearchBar(
          controller: searchController,
          focusNode: widget.controller.focusNode,
          elevation: const WidgetStatePropertyAll(0),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16),
          ),
          onTap: searchController.openView,
          onChanged: (query) {
            widget.onSearch(query); // search as you type
            if (!searchController.isOpen) {
              searchController.openView();
            }
          },
          leading: const Icon(Icons.search),
          hintText: widget.hintText,
          trailing: [widget.trailingWidget ?? const SizedBox.shrink()],
        );
      },
      suggestionsBuilder: (context, _) {
        final suggestions = controller.buildSuggestions(context);

        final results = widget.onSearch(
          controller.searchController.text,
        );

        final widgets = <Widget>[];

        // Suggestions section
        if (suggestions.isNotEmpty) {
          widgets
            ..add(const TitleWidget(title: 'Suggestions').paddingAll(8))
            ..addAll(suggestions.take(3));
        }

        // Results section
        if (controller.searchController.text.isNotEmpty) {
          widgets
            ..add(const Divider())
            ..add(const TitleWidget(title: 'Results').paddingAll(8))
            ..addAll(controller.buildResults(context, results));
        }

        return widgets;
      },
    );
  }
}
