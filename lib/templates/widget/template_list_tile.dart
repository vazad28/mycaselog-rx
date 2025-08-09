import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/failure/app_failures.dart';
import '../../router/router.dart';
import '../provider/templates_provider.dart';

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
        Icon(
          Icons.event,
          size: 14,
          color: context.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 4),
        Text(
          'Created: ${templateModel.createdAt?.formatYMMMD()}',
          style: Theme.of(context).textTheme.labelSmall,
        ),
        const SizedBox(width: 16),
        Icon(
          Icons.update,
          size: 14,
          color: context.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 4),
        Text(
          'Updated: ${templateModel.timestamp.formatYMMMD()}',
          style: Theme.of(context).textTheme.labelSmall,
        ),
        const Spacer(),
        Text(
          'ver ${templateModel.versionID}',
          style: context.textTheme.labelSmall,
        ),
      ],
    );

    final child = MaterialCardTile(
      title: templateModel.title ?? S.of(context).noData,
      subtitle: templateModel.desc ?? '',
      footer: footer,
      onTap: () {
        AddTemplateRoute(templateModel.id).push<void>(context);
      },
      onLongPress: () {
        final actions = [
          BottomSheetAction<TemplateListAction>(
            title: 'Disable Template'.hardcoded,
            subtitle: 'Enable disable template'.hardcoded,
            icon: Icons.event_available,
            isActive: templateModel.removed == 1,
            value: TemplateListAction.deactivate,
          ),
          BottomSheetAction<TemplateListAction>(
            title: '${templateModel.shared ? "Un-share" : "Share"} Template'
                .hardcoded,
            subtitle: 'Share or un-share template',
            icon: Icons.share_rounded,
            isActive: templateModel.shared,
            value: TemplateListAction.share,
          ),
        ];
        AppVars.rootContext
            .openBottomActionSheet<TemplateListAction>(
          actionSheet: BottomActionSheet<TemplateListAction>(
            actions: actions,
            title: S.of(context).selectAction,
          ),
        )
            .then((res) {
          if (res == TemplateListAction.deactivate) {
            ref
                .read(templatesNotifierProvider.notifier)
                .changeTemplateStatus(templateModel: templateModel, status: 0);
          } else if (res == TemplateListAction.share) {
            ref
                .read(templatesNotifierProvider.notifier)
                .changeTemplateShareStatus(templateModel);
          } else {
            throw UnknownAppActionFailure();
          }
        });
      },
    );
    return MaterialCard.outlined(
      padding: EdgeInsets.zero,
      child: child,
    );
  }
}
