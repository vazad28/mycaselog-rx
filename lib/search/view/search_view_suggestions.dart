import 'package:flutter/material.dart';

class SuggestionsView extends StatelessWidget {
  const SuggestionsView(
    this.history, {
    required this.onDelete,
    required this.controller,
    required this.focusNode,
    required this.onSelect,
    super.key,
  });

  final List<String> history;
  final void Function(int index) onDelete;
  final SearchController controller;
  final FocusScopeNode focusNode;
  final void Function(String) onSelect;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: history.length,
      itemBuilder: (context, index) {
        final suggestion = history[index];
        return ListTile(
          dense: true,
          leading: const Icon(Icons.history),
          title: Text(suggestion),
          trailing: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => onDelete(index),
          ),
          onTap: () => onSelect(suggestion),
        );
      },
    );
  }
}
