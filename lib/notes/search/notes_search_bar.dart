import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../search/view/search_bar_view.dart';
import '../notes.dart';
import 'notes_count_widget.dart';

class NotesSearchBar extends ConsumerStatefulWidget {
  const NotesSearchBar({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NotesSearchBarState();
}

class _NotesSearchBarState extends ConsumerState<NotesSearchBar> {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      primary: false,
      pinned: true,
      expandedHeight: kToolbarHeight,
      collapsedHeight: kToolbarHeight,
      scrolledUnderElevation: 0.5,
      titleSpacing: AppSpacing.md,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SearchBarView(
              onSearch: (searchTerm) {
                ref
                    .watch(notesNotifierProvider.notifier)
                    .searchNotes(searchTerm);
              },
              onReset: () =>
                  ref.watch(notesNotifierProvider.notifier).resetSearch(),
              hintText: 'Search notes',
              trailingWidgets: const [NotesCountWidget()],
            ),
          ), // Your search bar widget
          const SizedBox(width: AppSpacing.sm),
          const _NotesTileStyleToggle(),
        ],
      ),
    );
  }
}

class _NotesTileStyleToggle extends ConsumerWidget {
  const _NotesTileStyleToggle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final style = ref.watch(noteTileStyleProvider);
    // Toggle between grid and list style
    return IconButton(
      onPressed: () {
        ref.watch(noteTileStyleProvider.notifier).toggle(style);
      },
      icon: style == NoteTileStyleEnum.grid
          ? const Icon(Icons.list_alt_outlined)
          : const Icon(Icons.grid_view),
    );
  }
}
