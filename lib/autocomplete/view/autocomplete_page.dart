import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/async_widgets.dart';
import '../autocomplete.dart';
import 'autocomplete_results_view.dart';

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
  ConsumerState<AutoCompletePage> createState() => _AutoCompletePageState();
}

class _AutoCompletePageState extends ConsumerState<AutoCompletePage> {
  late final TextEditingController _controller;

  late AutoCompleteNotifier _autoCompleteNotifier;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(text: widget.query ?? '');

    // Initialize provider with query if given
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _autoCompleteNotifier = ref
          .watch(autoCompleteNotifierProvider(widget.searchCallback).notifier);

      // Manual listener instead of ref.listen
      _controller.addListener(() {
        final value = _controller.text;
        _autoCompleteNotifier.search(value);
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  InputDecoration borderlessInputDecoration = const InputDecoration(
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    errorBorder: InputBorder.none,
    disabledBorder: InputBorder.none,
    focusedErrorBorder: InputBorder.none,
    isDense: true, // optional, reduces padding
    contentPadding: EdgeInsets.zero, // optional, removes inner padding
  );

  @override
  Widget build(BuildContext context) {
    // Determine the theme's colors
    final colorScheme = Theme.of(context).colorScheme;
    final onSurfaceColor = colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
        elevation: 0, // Removes the shadow and makes it flush with the body
        titleSpacing: 0, // Removes the default spacing around the title
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: TextField(
          controller: _controller,
          autocorrect: false,
          autofocus: true,
          decoration: borderlessInputDecoration.copyWith(
            hintText: 'search...',
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: _controller.clear,
                  )
                : null,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.mic),
            onPressed: () {
              // Your voice search logic here.
            },
          ),
        ],
      ),
      body: Column(children: [
        // This is the row of filter chips, like "Labels", "From", etc.
        // SingleChildScrollView(
        //   scrollDirection: Axis.horizontal,
        //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
        //   child: Row(
        //     children: [
        //       _buildFilterChip('Labels', Icons.unfold_more),
        //       _buildFilterChip('From', Icons.unfold_more),
        //       _buildFilterChip('To', Icons.unfold_more),
        //       _buildFilterChip('Attachment', Icons.unfold_more),
        //     ],
        //   ),
        // ),
        // A divider to separate the filter chips from the content.
        const Divider(height: 1, thickness: 1),

        // The rest of the body remains unchanged
        Expanded(
          child: AsyncValueWidget(
            value:
                ref.watch(autoCompleteNotifierProvider(widget.searchCallback)),
            data: (results) {
              if (results.isEmpty) {
                if (_controller.text.isNotEmpty) {
                  return const Center(child: Text('No results found.'));
                } else {
                  return const Center(child: Text('type to search..'));
                }
              }

              return AutoCompleteResults(
                suggestions: results,
                query: _controller.text,
                onSelect: _onItemSelected,
                onAppend: _onItemAppend,
              );
            },
          ),
        ),
      ]),
    );
  }

  // // A helper function to create the filter chips.
  // Widget _buildFilterChip(String label, IconData icon) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 4.0),
  //     child: Chip(
  //       label: Text(label),
  //       // Add your chip-specific styling and on-tap logic.
  //     ),
  //   );
  // }

  void _onItemSelected(String value) {
    Navigator.of(context).pop(value);
  }

  void _onItemAppend(String value) {
    _controller.text = value;
  }
}
