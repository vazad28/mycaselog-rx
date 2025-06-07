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
  final RealmResults<T>? Function(String) onSearch;
  final Widget? trailingWidget;
  final String? hintText;

  @override
  ConsumerState<SearchView<T>> createState() => _SearchViewState<T>();
}

class _SearchViewState<T> extends ConsumerState<SearchView<T>> {
  late final SearchViewController<T> controller;

  @override
  void initState() {
    super.initState();
    controller = SearchViewController<T>(
      ref: ref,
      onSearch: widget.onSearch,
    );
    SchedulerBinding.instance
        .addPostFrameCallback((_) => controller.loadHistory());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      searchController: controller.searchController,
      textInputAction: TextInputAction.search,
      keyboardType: TextInputType.visiblePassword,
      viewHintText: widget.hintText,
      viewLeading: BackButton(
        onPressed: () {
          Navigator.of(context).pop();
          controller.searchController.clear();
          controller.focusNode.unfocus();
        },
      ),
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
                leading: const Icon(Icons.search),
                hintText: widget.hintText,
                trailing: [widget.trailingWidget ?? const SizedBox.shrink()],
                //const [
                // if (T == CaseModel)
                //   const CasesCountWidget()
                // else
                //   const MediaCountWidget(),
                //],
                )
            : IconButton(
                icon: const Icon(Icons.search),
                onPressed: searchController.openView,
              );
      },
      viewOnSubmitted: (value) => controller.onSelect(value.trim()),
      viewBuilder: (children) => controller.buildView(children),
      suggestionsBuilder: (context, _) => controller.buildSuggestions(context),
    );
  }
}
