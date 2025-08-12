import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/widgets/expandable_actions.dart';
import '../../search/view/search_view.dart';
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
            child: SearchView<CaseModel>(
              anchorStyle: SearchBarStyle.bar,
              hintText: 'Search cases',
              onSearch: (searchTerm) {
                if (searchTerm == null || searchTerm.isEmpty) {
                  ref.watch(casesNotifierProvider.notifier).resetSearch();
                  return null;
                }
                return ref
                    .watch(casesNotifierProvider.notifier)
                    .searchCases(searchTerm);
              },
              trailingWidget: const CasesCountWidget(),
            ),
          ), // Your search bar widget
          const SizedBox(width: 8),
          _expandableActions,
        ],
      ),
    );
  }
}

// class _CaseTileStyleToggle extends ConsumerWidget {
//   const _CaseTileStyleToggle();

//   static const _tileDisplayIcons = [
//     Icon(Icons.list_alt_outlined),
//     Icon(Icons.format_list_bulleted),
//     Icon(Icons.storage),
//   ];

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final caseTileStyle = ref.watch(caseTileStyleProvider);

//     return IconButton(
//       onPressed: () {
//         final toggledStyle = caseTileStyle == 2 ? 0 : caseTileStyle + 1;
//         ref.watch(caseTileStyleProvider.notifier).update(toggledStyle);
//       },
//       icon: _tileDisplayIcons[caseTileStyle],
//     );
//   }
// }

// class _CaseTileBorderStyleToggle extends ConsumerWidget {
//   const _CaseTileBorderStyleToggle();

//   static const _tileDisplayIcons = [
//     Icon(Icons.border_all),
//     Icon(Icons.border_bottom),
//     Icon(Icons.border_clear),
//   ];

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final caseTileBorderStyle = ref.watch(caseTileBorderStyleProvider);

//     return IconButton(
//       onPressed: () {
//         final toggledStyle =
//             caseTileBorderStyle == 2 ? 0 : caseTileBorderStyle + 1;
//         ref.watch(caseTileBorderStyleProvider.notifier).update(toggledStyle);
//       },
//       icon: _tileDisplayIcons[caseTileBorderStyle],
//     );
//   }
// }
