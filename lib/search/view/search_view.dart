import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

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
  final void Function(String?) onSearch;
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

    // Initialize the controller and load search history after the first frame
    SchedulerBinding.instance.addPostFrameCallback((_) {
      controller.loadHistory();
    });
  }

  @override
  void dispose() {
    debugPrint('SearchView: Disposing controller and clearing search history');
    controller.dispose();
    controller.searchController.removeListener(_searchTextListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      searchController: controller.searchController,
      textInputAction: TextInputAction.search,
      keyboardType: TextInputType.visiblePassword,
      viewHintText: widget.hintText,
      // viewBackgroundColor: context.colorScheme.surfaceTint,
      // viewSurfaceTintColor: context.colorScheme.surfaceTint,
      viewLeading: BackButton(
        onPressed: () {
          Navigator.of(context).pop();
          controller.searchController.clear();
          controller.focusNode.unfocus(); // call this after popping
        },
      ),
      // viewOnOpen: () => ref.watch(bottomNavVisibilityProvider.notifier).hide(),
      // viewOnClose: () => ref.watch(bottomNavVisibilityProvider.notifier).show(),
      builder: (context, searchController) {
        return widget.anchorStyle == SearchBarStyle.bar
            ? SearchBar(
                controller: searchController,
                focusNode: controller.focusNode,
                elevation: const WidgetStatePropertyAll(0),
                padding: const WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 16),
                ),
                onTap: searchController.openView,
                leading: _leadingIconWidget ?? _createLeadingIconWidget(),
                hintText: widget.hintText,
                trailing: [widget.trailingWidget ?? const SizedBox.shrink()],
              )
            : IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.search),
                onPressed: searchController.openView,
              );
      },
      viewOnSubmitted: (value) => controller.onSubmit(context, value.trim()),
      suggestionsBuilder: (context, _) => controller.buildSuggestions(context),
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
