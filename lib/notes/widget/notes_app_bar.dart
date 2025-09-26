import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

class NotesAppBar extends StatelessWidget {
  const NotesAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar.medium(
      titleSpacing: 4,
      elevation: 0,
      pinned: false,
      surfaceTintColor: context.colorScheme.surface,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsetsDirectional.only(start: 24, bottom: 16),
        title: Row(
          children: [
            Expanded(
              child: Text(
                'Notes',
                textAlign: TextAlign.left,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(letterSpacing: -1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class NotesAppBar extends StatelessWidget {
//   const NotesAppBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//     return SliverAppBar.medium(
//       titleSpacing: 4,
//       elevation: 0,
//       floating: true,
//       pinned: false,
//       snap: true,
//       surfaceTintColor: colorScheme.surface,
//       flexibleSpace: const FlexibleSpaceBar(
//         centerTitle: false,
//         titlePadding: EdgeInsetsDirectional.only(start: 24, bottom: 16),
//         title: Row(
//           children: [
//             Expanded(
//               child: NotesCountWidget(),
//             ),
//           ],
//         ),
//       ),
//       actions: const [
//         SearchAnchor(
//           anchorStyle: NotesSearchBarStyle.icon,
//           builder: (BuildContext context, SearchController controller) {},
//           suggestionsBuilder:
//               (BuildContext context, SearchController controller) {},
//         ),
//         NoteTileStyleToggle(),
//         SizedBox(width: AppSpacing.sm),
//       ],
//     );
//   }
// }
