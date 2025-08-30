import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/widgets/expandable_actions.dart';
import '../../search/search.dart';
import '../provider/cases_provider.dart';
import 'cases_count_widget.dart';

class CasesSearchBar extends ConsumerStatefulWidget {
  const CasesSearchBar({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CasesSearchBarState();
}

class _CasesSearchBarState extends ConsumerState<CasesSearchBar> {
  final _controller = ExpandableActionsController();

  late ExpandableActions _expandableActions;

  @override
  void initState() {
    super.initState();
    _buildExpandableActions();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _buildExpandableActions() {
    _expandableActions = ExpandableActions(
      controller: _controller,
      actions: [
        /// Case tile style toggle action
        ExpandableActionItem(
          iconBuilder: (context) => Consumer(
            builder: (context, ref, _) {
              final style = ref.watch(caseTileStyleProvider);
              final icons = [
                Icons.list_alt_outlined,
                Icons.format_list_bulleted,
                Icons.storage,
              ];
              return Icon(icons[style]);
            },
          ),
          onTap: () {
            final notifier = ref.read(caseTileStyleProvider.notifier);
            final current = ref.read(caseTileStyleProvider);
            final next = current == 2 ? 0 : current + 1;
            notifier.update(next);
          },
          tooltip: 'Toggle view',
        ),

        /// Case Tile Border Style Toggle
        ExpandableActionItem(
          iconBuilder: (context) => Consumer(
            builder: (context, ref, _) {
              final style = ref.watch(caseTileBorderStyleProvider);
              final icons = [
                Icons.border_all,
                Icons.border_bottom,
                Icons.border_clear,
              ];
              return Icon(icons[style]);
            },
          ),
          onTap: () {
            final notifier = ref.read(caseTileBorderStyleProvider.notifier);
            final current = ref.read(caseTileBorderStyleProvider);
            final next = current == 2 ? 0 : current + 1;
            notifier.update(next);
          },
          tooltip: 'Toggle border style',
        ),
      ],
    );
  }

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
                    .watch(casesNotifierProvider.notifier)
                    .searchCases(searchTerm);
              },
              onReset: () =>
                  ref.watch(casesNotifierProvider.notifier).resetSearch(),
              hintText: 'Search cases',
              trailingWidgets: const [CasesCountWidget()],
            ),
          ), // Your search bar widget
          const SizedBox(width: 8),
          _expandableActions,
        ],
      ),
    );
  }
}
