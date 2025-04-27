import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../autocomplete.dart';

class AutoCompletePage extends ConsumerStatefulWidget {
  const AutoCompletePage({
    required this.searchCallback,
    super.key,
    this.query,
    this.hintText = 'Search...',
  });

  final Future<List<AutoCompleteItem>> Function(String query) searchCallback;
  final String hintText;
  final String? query;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AutoCompletePageState();
}

class _AutoCompletePageState extends ConsumerState<AutoCompletePage> {
  // Future<void> _searchDatabase(String query) async {
  //   // simulate with fake search for now
  //   final fakeData = ['Apple', 'Banana', 'Carrot', 'Dragonfruit', 'Elderberry'];
  //   final matches = fakeData
  //       .where((item) => item.toLowerCase().contains(query.toLowerCase()))
  //       .map((e) => AutoCompleteItem(e))
  //       .toList();

  //   setState(() {
  //     _results = matches;
  //   });
  // }

  late TextEditingController _searchController;
  List<AutoCompleteItem> _results = [];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.query);
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    _searchDatabase(_searchController.text);
  }

  Future<void> _searchDatabase(String query) async {
    final results = await widget.searchCallback(query);
    setState(() {
      _results = results;
    });
  }

  void _onItemSelected(String value) {
    Navigator.of(context).pop(value);
  }

  void _onItemAppend(String value) {
    setState(() {
      _searchController.text = value;
      _searchController.selection =
          TextSelection.collapsed(offset: value.length);
    });
    _onSearchChanged();
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: widget.hintText,
            border: InputBorder.none,
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: _searchController.clear,
                  )
                : null,
          ),
        ),
      ),
      body: ListView.separated(
        itemCount: _results.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _results[index];
          return ListTile(
            title: Text(item.value),
            trailing: IconButton(
              icon: const Icon(Icons.north_west),
              onPressed: () => _onItemAppend(item.value),
            ),
            onTap: () => _onItemSelected(item.value),
          );
        },
      ),
    );
  }
}
