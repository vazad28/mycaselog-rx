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
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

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
