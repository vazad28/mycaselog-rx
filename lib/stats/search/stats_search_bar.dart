import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/widgets/expandable_actions.dart';
import '../../search/view/search_bar_view.dart';
import '../stats.dart';
import 'stats_cases_count_widget.dart';

part 'stats_search_phrase_list.dart';

class StatsSearchBar extends ConsumerWidget implements PreferredSizeWidget {
  const StatsSearchBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orientation = MediaQuery.of(context).orientation;

    return orientation == Orientation.landscape
        ? AppBar(
            elevation: 0,
            toolbarHeight: 0,
            surfaceTintColor: context.colorScheme.surfaceTint,
          )
        : AppBar(
            backgroundColor: context.colorScheme.surfaceTint,
            titleSpacing: AppSpacing.md,
            toolbarHeight: kToolbarHeight + AppSpacing.md,
            elevation: 0,
            title: const _StatsSearchBar(),
          );
  }
}

class _StatsSearchBar extends ConsumerStatefulWidget {
  const _StatsSearchBar({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      __StatsSearchBarState();
}

class __StatsSearchBarState extends ConsumerState<_StatsSearchBar> {
  // final _controller = ExpandableActionsController();

  // late ExpandableActions _expandableActions;

  @override
  void initState() {
    super.initState();
    //_buildExpandableActions();
  }

  @override
  void dispose() {
    super.dispose();
  }

  // void _buildExpandableActions() {
  //   _expandableActions = ExpandableActions(
  //     controller: _controller,
  //     actions: [
  //       /// Case tile style toggle action
  //       ExpandableActionItem(
  //         iconBuilder: (context) => Consumer(
  //           builder: (context, ref, _) {
  //             final style = ref.watch(caseTileStyleProvider);
  //             final icons = [
  //               Icons.list_alt_outlined,
  //               Icons.format_list_bulleted,
  //               Icons.storage,
  //             ];
  //             return Icon(icons[style]);
  //           },
  //         ),
  //         onTap: () {
  //           final notifier = ref.read(caseTileStyleProvider.notifier);
  //           final current = ref.read(caseTileStyleProvider);
  //           final next = current == 2 ? 0 : current + 1;
  //           notifier.update(next);
  //         },
  //         tooltip: 'Toggle view',
  //       ),

  //       /// Case Tile Border Style Toggle
  //       ExpandableActionItem(
  //         iconBuilder: (context) => Consumer(
  //           builder: (context, ref, _) {
  //             final style = ref.watch(caseTileBorderStyleProvider);
  //             final icons = [
  //               Icons.border_all,
  //               Icons.border_bottom,
  //               Icons.border_clear,
  //             ];
  //             return Icon(icons[style]);
  //           },
  //         ),
  //         onTap: () {
  //           final notifier = ref.read(caseTileBorderStyleProvider.notifier);
  //           final current = ref.read(caseTileBorderStyleProvider);
  //           final next = current == 2 ? 0 : current + 1;
  //           notifier.update(next);
  //         },
  //         tooltip: 'Toggle border style',
  //       ),
  //     ],
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SearchBarView(
            onSearch: (searchTerm) {
              ref
                  .watch(statsSearchNotifierProvider.notifier)
                  .updateSearchTerm(searchTerm);
            },
            onReset: () =>
                ref.watch(statsSearchNotifierProvider.notifier).resetSearch(),
            hintText: 'Search stats',
            trailingWidgets: const [StatsCasesCountWidget()],
          ),
        ), // Your search bar widget
        const SizedBox(width: 8),
      ],
    );
  }
}
