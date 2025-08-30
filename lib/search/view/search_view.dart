import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../domain/search_delegate.dart';

enum SearchBarStyle { icon, bar }

class SearchView<T> extends ConsumerStatefulWidget {
  const SearchView({
    required this.searchDelegate,
    this.anchorStyle = SearchBarStyle.bar,
    this.hintText = 'Search...',
    this.onSelected,
    super.key,
  });

  final CustomSearchDelegate<T> searchDelegate;
  final String hintText;
  final void Function(T)? onSelected;
  final SearchBarStyle? anchorStyle;

  @override
  ConsumerState<SearchView<T>> createState() => _SearchViewState<T>();
}

class _SearchViewState<T> extends ConsumerState<SearchView<T>> {
  late SearchController _searchController;
  late FocusNode _focusNode;

  SearchController get searchController => _searchController;
  FocusNode get focusNode => _focusNode;

  Timer? _debounce;
  //List<String> _history = [];

  @override
  void initState() {
    super.initState();
    _searchController = SearchController();
    _focusNode = FocusScopeNode();

    // if the search bar lose focus add the text to search history
    // _focusNode.addListener(() {
    //   if (!_focusNode.hasFocus && _searchController.text.length > 1) {
    //     _updateHistory();
    //   }
    // });
  }

  // void _updateHistory() {
  //   final query = _searchController.text;
  //   if (query.isEmpty) return;
  //   if (!_history.contains(query)) {
  //     _history.insert(0, query);
  //     if (_history.length > 25) _history.removeLast();
  //   }
  // }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
    _focusNode.dispose();
    _debounce?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    // The main build method no longer watches the controller.
    // This part of the widget will not rebuild when history changes.
    return SearchAnchor(
      searchController: _searchController,
      viewHintText: widget.hintText,
      viewLeading: BackButton(
        onPressed: () {
          Navigator.of(context).pop();
          _searchController.clear();
          _focusNode.unfocus();
        },
      ),
      viewOnOpen: () {
        // _history = widget.searchDelegate.getSearchHistory(ref, null);
      },
      viewOnClose: () {
        widget.searchDelegate.setSearchHistory(ref, _searchController.text);
      },
      viewTrailing: [
        if (_searchController.text.isEmpty)
          const SizedBox.shrink()
        else
          IconButton(onPressed: () {}, icon: const Icon(Icons.close)),
      ],
      builder: (context, controller) {
        return SearchBar(
          controller: controller,
          focusNode: _focusNode,
          elevation: const WidgetStatePropertyAll(0),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16),
          ),
          onTap: () => searchController.openView(),
          onChanged: (query) {
            if (_debounce?.isActive ?? false) _debounce!.cancel();
            _debounce = Timer(const Duration(milliseconds: 200), () {
              widget.searchDelegate.search(ref, _searchController.text);
            });

            if (!searchController.isOpen) {
              searchController.openView();
            }
          },
          leading: const Icon(Icons.search),
          hintText: widget.hintText,
          //trailing: [widget.trailingWidget ?? const SizedBox.shrink()],
        );
      },
      // viewBuilder:(suggestions) {
      //   List
      // },
      suggestionsBuilder: (context, controller) {
        final suggestions = widget.searchDelegate
            .getSearchSuggestions(ref, controller.text)
            .take(3);

        final results = widget.searchDelegate.search(ref, controller.text);

        final widgets = <Widget>[];

        // Suggestions section
        if (suggestions.isNotEmpty) {
          widgets.add(
            widget.searchDelegate.buildSuggestions(
              context,
              suggestions,
              onTap: (suggestion) {
                controller.text = suggestion;
                _focusNode.unfocus();
              },
            ),
          );
        }

        // Results section
        if (controller.text.isNotEmpty) {
          widgets
            ..add(const Divider())
            ..add(const TitleWidget(title: 'Results').paddingAll(8))
            ..addAll(widget.searchDelegate.buildResults(results));
        }

        return widgets;
      },
    );
  }
}
