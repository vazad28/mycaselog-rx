import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchBarView extends ConsumerStatefulWidget {
  const SearchBarView({
    required this.onSearch,
    required this.onReset,
    this.trailingWidgets,
    this.hintText = 'Search...',
    super.key,
  });

  final void Function(String) onSearch;
  final VoidCallback onReset;
  final List<Widget>? trailingWidgets;
  final String hintText;

  @override
  ConsumerState<SearchBarView> createState() => _SearchBarViewState();
}

class _SearchBarViewState extends ConsumerState<SearchBarView> {
  late SearchController _searchController;
  late FocusNode _focusNode;

  SearchController get searchController => _searchController;
  FocusNode get focusNode => _focusNode;

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _searchController = SearchController();
    _focusNode = FocusScopeNode();
  }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
    _focusNode.dispose();
    _debounce?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      controller: _searchController,
      focusNode: _focusNode,
      elevation: const WidgetStatePropertyAll(0),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 16),
      ),
      onChanged: (query) {
        if (_debounce?.isActive ?? false) _debounce!.cancel();
        _debounce = Timer(const Duration(milliseconds: 100), () {
          widget.onSearch(_searchController.text);
        });
      },
      leading: const Icon(Icons.search),
      hintText: widget.hintText,
      trailing: [
        if (widget.trailingWidgets != null) ...widget.trailingWidgets!,
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _searchController,
          builder: (context, value, child) {
            if (value.text.isNotEmpty) {
              return InkWell(
                child: const Icon(Icons.clear),
                onTap: () {
                  _searchController.clear();
                  // Hide the keyboard after clearing the text
                  FocusScope.of(context).unfocus();
                  widget.onReset();
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
