import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../router/app_router.gr.dart';
import '../templates.dart';

class TemplateListTile extends ConsumerWidget {
  const TemplateListTile({
    required this.templateModel,
    super.key,
  });

  final TemplateModel templateModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final footer = Row(
      children: [
        Icon(Icons.event, size: 14, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(
          'Created: ${templateModel.createdAt?.formatYMMMD()}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(width: 16),
        Icon(Icons.update, size: 14, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(
          'Updated: ${templateModel.timestamp.formatYMMMD()}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );

    final child = MaterialCardTile(
      title: templateModel.title ?? S.of(context).noData,
      subtitle: templateModel.desc ?? '',
      footer: footer,
      onTap: () {
        context.router.push(
          AddTemplateRoute(existingTemplate: templateModel),
        );
      },
      onLongPress: () {
        // showModalBottomSheet<void>(
        //   context: AppVars.rootContext,
        //   isScrollControlled: true,
        //   builder: (context) => BottomTileActionSheet.list(
        //     title: S.of(context).selectAction,
        //     actions: [
        //       SheetTileAction(
        //         title: 'Disable Template'.hardcoded,
        //         subtitle: 'Enable disable template'.hardcoded,
        //         icon: Icons.event_available,
        //         isActive: templateModel.removed == 1,
        //         onTap: () => ref
        //             .read(templatesNotifierProvider.notifier)
        //             .changeTemplateStatus(
        //                 templateModel: templateModel, status: 0),
        //       ),
        //       SheetTileAction(
        //         title: '${templateModel.shared ? "Un-share" : "Share"} Template'
        //             .hardcoded,
        //         subtitle: 'Share or un-share template',
        //         icon: Icons.share_rounded,
        //         isActive: templateModel.shared,
        //         onTap: () => ref
        //             .read(templatesNotifierProvider.notifier)
        //             .changeTemplateShareStatus(templateModel),
        //       ),
        //     ],
        //   ),
        // );
      },
    );
    return MaterialCard.outlined(child: child);
  }
}
