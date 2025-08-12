import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realm/realm.dart';

import '../search.dart';

enum SearchBarStyle { icon, bar }

class SearchView<T> extends ConsumerStatefulWidget {
  const SearchView({
    required this.anchorStyle,
    required this.onSearch,
    this.hintText = 'search',
    this.trailingWidget,
    super.key,
  });

  final SearchBarStyle anchorStyle;
  final RealmResults<T>? Function(String?) onSearch;
  final Widget? trailingWidget;
  final String? hintText;

  @override
  ConsumerState<SearchView<T>> createState() => _SearchViewState<T>();
}

class _SearchViewState<T> extends ConsumerState<SearchView<T>> {
  late final SearchViewController<T> controller;

  Widget? _leadingIconWidget;
  bool _currSearchTextEmpty = true;

  @override
  void initState() {
    super.initState();
    controller = SearchViewController<T>(
      ref: ref,
      onSearch: widget.onSearch,
    );

    // Attach listener here
    controller.searchController.addListener(_searchTextListener);

    // Initialize the controller and load search history after the first frame
    SchedulerBinding.instance.addPostFrameCallback((_) {
      controller.loadHistory();
    });
  }

  @override
  void dispose() {
    controller.searchController.removeListener(_searchTextListener);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      searchController: controller.searchController,
      viewHintText: widget.hintText,
      viewLeading: BackButton(
        onPressed: () {
          Navigator.of(context).pop();
          controller.searchController.clear();
          controller.focusNode.unfocus();
        },
      ),
      builder: (context, searchController) {
        return SearchBar(
          controller: searchController,
          focusNode: controller.focusNode,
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
          leading: _leadingIconWidget ?? _createLeadingIconWidget(),
          hintText: widget.hintText,
          trailing: [widget.trailingWidget ?? const SizedBox.shrink()],
        );
      },
      suggestionsBuilder: (context, _) {
        final suggestions =
            controller.buildSuggestions(context); // e.g. history
        //viewOnSubmitted: (value) => controller.onSubmit(context, value.trim()),
        final results = widget.onSearch(
          controller.searchController.text,
        ); // live filtered results

        final widgets = <Widget>[];

        // Suggestions section
        if (suggestions.isNotEmpty) {
          widgets
            ..add(
              const Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  'Suggestions',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            )
            ..addAll(suggestions);
        }

        // Results section
        if (results?.isEmpty ?? false) {
          widgets
            ..add(
              const Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  'Results',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            )
            ..addAll(
              results!.map(
                (r) => ListTile(
                  title: Text(r.toString()),
                  onTap: () {
                    // handle tap
                  },
                ),
              ),
            );
        }

        return widgets;
      },
    );
  }

  Widget _createLeadingIconWidget() {
    const iconSize = 24.0;

    return SizedBox(
      width: 24,
      height: 48,
      child: Center(
        child: controller.searchController.text.isNotEmpty
            ? GestureDetector(
                onTap: () {
                  controller.searchController.clear();
                  controller.focusNode.unfocus();
                  widget.onSearch.call(null);
                },
                child: const Icon(Icons.close, size: iconSize),
              )
            : const Icon(Icons.search, size: iconSize),
      ),
    );
  }

  void _searchTextListener() {
    final newSearchTextEmpty = controller.searchController.text.isEmpty;

    if (_currSearchTextEmpty != newSearchTextEmpty) {
      setState(() {
        _currSearchTextEmpty = newSearchTextEmpty;
        _leadingIconWidget = _createLeadingIconWidget();
      });
    }
  }
}
