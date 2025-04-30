import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_vars.dart';
import '../../add_case.dart';
import '../forms/templated_data_form.dart';

class TemplateDataTabView extends StatelessWidget {
  const TemplateDataTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _SelectTemplateBar(),
        Divider(
          height: 0.5,
          color: context.colorScheme.primaryContainer,
        ),
        VerticalSpacer.sm,
        const TemplatedDataForm(),
      ],
    );
  }
}

class _SelectTemplateBar extends ConsumerWidget {
  const _SelectTemplateBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateModel = ref.watch(currentCaseTemplateProvider);

    final child = SectionHeaderBar(
      title: 'Template',
      trailingWidgets: [
        if (templateModel?.title != null) Text(templateModel!.title!),
        const SizedBox(width: AppSpacing.md),
        const Icon(Icons.unfold_more)
      ],
    );

    return GestureDetector(
      child: child,
      onTap: () => _openTemplateSelectionSheet(ref, context, templateModel),
    );
  }

  void _openTemplateSelectionSheet(
    WidgetRef ref,
    BuildContext context,
    TemplateModel? templateModel,
  ) {
    final templates = ref.read(addCaseTemplatesListProvider(templateModel));
    AppVars.rootContext
        .showDraggableBottomActionSheet<TemplateModel?>(
      title: S.of(context).template.titleCase.pluralize(),
      actions: templates,
    )
        .then((templateModel) {
      ref
          .watch(currentCaseTemplateProvider.notifier)
          .onTemplateChange(templateModel);
    });
  }
}

// class SelectTemplateBar extends ConsumerWidget {
//   const SelectTemplateBar({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currCaseTemplate = ref.watch(currentCaseTemplateProvider);

//     final Widget child = InkWell(
//         onTap: () {
//           /// on Open select template
//           AppVars.rootContext.showDraggableBottomActionSheet(actions: []);
//           // openDraggableBottomSheet<TemplateModel?>(
//           //   builder: (_) => SelectTemplateBottomSheet(currCaseTemplate),
//           //   offset: 0.8,
//           // );
//         },
//         child: SectionHeaderBar(
//           title: S.of(context).template.titleCase,
//           trailingWidgets: [
//             Text(
//               (currCaseTemplate?.title ?? S.of(context).select).sentenceCase,
//               style: context.textTheme.titleMedium,
//             ),
//             const SizedBox(width: 8),
//             const Icon(Icons.unfold_more),
//           ],
//         ));

//     return child;
//   }
// }
