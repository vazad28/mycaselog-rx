import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../search/view/search_view.dart';
import '../media.dart';
import 'media_count_widget.dart';

class MediaSearchBar extends ConsumerStatefulWidget {
  const MediaSearchBar({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MediaSearchBarState();
}

class _MediaSearchBarState extends ConsumerState<MediaSearchBar> {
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
            child: SearchView<MediaModel>(
              anchorStyle: SearchBarStyle.bar,
              hintText: 'Search media',
              onSearch: (searchTerm) {
                if (searchTerm == null || searchTerm.isEmpty) {
                  ref.watch(mediaNotifierProvider.notifier).resetSearch();
                  return;
                }
                ref
                    .watch(mediaNotifierProvider.notifier)
                    .searchMedia(searchTerm);
              },
              trailingWidget: const MediaCountWidget(),
            ),
          ), // Your search bar widget
          const SizedBox(width: AppSpacing.sm),
          const MediaTileStyleToggle(),
        ],
      ),
    );
  }
}

class MediaTileStyleToggle extends ConsumerWidget {
  const MediaTileStyleToggle({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final style = ref.watch(mediaGridTileStyleProvider);
    // Toggle between grid and list style
    return IconButton(
      onPressed: () {
        final toggledStyle = style == 1 ? 0 : 1;
        ref.watch(mediaGridTileStyleProvider.notifier).update(toggledStyle);
      },
      icon:
          style == 0 ? const Icon(Icons.grid_on) : const Icon(Icons.grid_view),
    );
  }
}
