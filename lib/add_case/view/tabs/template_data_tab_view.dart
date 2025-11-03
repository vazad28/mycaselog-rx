import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_vars.dart';
import '../../../core/providers/providers.dart';
import '../../add_case.dart';
import '../forms/templated_data_form.dart';

/// tab view
class TemplateDataTabView extends StatelessWidget {
  const TemplateDataTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _SelectTemplateBar(),
        Divider(
          height: 0.5,
          color: context.colorScheme.surfaceContainerHighest,
        ),
        VerticalSpacer.sm,
        const Expanded(
          child: TemplatedDataForm(),
        ),
      ],
    );
  }
}

class _SelectTemplateBar extends ConsumerWidget {
  const _SelectTemplateBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch for the current selected template
    final currTemplateModel = ref.watch(currentCaseTemplateProvider);
    // Watch for the list of all latest templates
    final latestTemplatesAsync = ref.watch(latestTemplatesProvider);

    final title = currTemplateModel?.title ?? S.of(context).select;

    return GestureDetector(
      onTap: () async {
        // Handle loading state
        if (latestTemplatesAsync.isLoading) {
          // You could show a loading indicator here.
          return;
        }

        final latestTemplates = latestTemplatesAsync.value;

        if (latestTemplates?.isEmpty ?? true) {
          await context.showInfoDialog('No templates created');
          return;
        }

        final actions = latestTemplates!
            .map(
              (e) => BottomSheetAction<TemplateModel>(
                title: e.title ?? 'No title'.hardcoded,
                subtitle: e.desc,
                value: e,
                isActive: currTemplateModel?.templateID == e.templateID,
              ),
            )
            .toList();

        final pickedTemplate = await AppVars.rootContext
            .openDraggableBottomActionSheet<TemplateModel?>(
          actionSheet: BottomActionSheet<TemplateModel>(
            actions: actions,
            title: S.of(context).template.titleCase.pluralize(),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          ),
        );

        if (pickedTemplate != null) {
          await _handleTemplateSelection(
              ref, pickedTemplate, currTemplateModel,);
        }
      },
      child: SectionHeaderBar(
        title: S.of(context).template.titleCase,
        trailingWidgets: [
          Text(title),
          const SizedBox(width: AppSpacing.md),
          const Icon(Icons.unfold_more),
        ],
      ),
    );
  }

  Future<void> _handleTemplateSelection(
    WidgetRef ref,
    TemplateModel pickedTemplate,
    TemplateModel? currTemplateModel,
  ) async {
    // If the picked template is the same as the current one, do nothing.
    if (currTemplateModel != null &&
        pickedTemplate.templateID == currTemplateModel.templateID) {
      return;
    }

    // If the current template is an old version, show a warning.
    if (currTemplateModel != null &&
        pickedTemplate.versionID != currTemplateModel.versionID) {
      final latestTemplateByVersion = ref
          .read(dbProvider)
          .templatesCollection
          .getLatestTemplate(currTemplateModel.templateID);

      if (currTemplateModel.versionID != latestTemplateByVersion.versionID) {
        final res = await ref.read(dialogServiceProvider).showConfirmDialog(
            // ignore: leading_newlines_in_multiline_strings
            '''You are using an old version of ${currTemplateModel.title} template.\n 
            If you change to a different template and want to reselect this one, it will
            choose the latest version and not your current version.
            Do you want to proceed?''');

        if (!res) return;
      }
    }

    // Update the state with the new template.
    ref
        .read(currentCaseTemplateProvider.notifier)
        .onTemplateChange(pickedTemplate);

    // Mark the form as dirty after a state change.
    // Use a listener or a more direct approach instead of Future.delayed.
    // For this example, we'll call it directly.
    ref.read(templatedDataFormGroupProvider.notifier).markAsDirty();
  }
}


// /// Select template Bar widget
// class _SelectTemplateBar extends ConsumerWidget with AddCaseMixin {
//   const _SelectTemplateBar();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final templateModel = ref.watch(currentCaseTemplateProvider);

//     final child = SectionHeaderBar(
//       title: S.of(context).template.titleCase,
//       trailingWidgets: [
//         if (templateModel?.title != null) Text(templateModel!.title!),
//         const SizedBox(width: AppSpacing.md),
//         const Icon(Icons.unfold_more),
//       ],
//     );

//     return GestureDetector(
//         child: child,
//         onTap: () {
//           final latestTemplates = _getLatestTemplates(ref);
//           _openTemplateSelectionSheet(
//               ref, context, templateModel, latestTemplates);
//         });
//   }

//   Future<void> _openTemplateSelectionSheet(
//     WidgetRef ref,
//     BuildContext context,
//     TemplateModel? currTemplateModel,
//     List<TemplateModel>? latestTemplates,
//   ) async {
//     if (latestTemplates?.isEmpty ?? true) {
//       return context.showInfoDialog('No templates created');
//     }

//     final actions = latestTemplates!
//         .map(
//           (e) => BottomSheetAction<TemplateModel>(
//             title: e.title ?? 'No title'.hardcoded,
//             subtitle: e.desc,
//             value: e,
//             isActive: currTemplateModel?.templateID == e.templateID,
//           ),
//         )
//         .toList();

//     final actionSheet = BottomActionSheet<TemplateModel>(
//       actions: actions,
//       title: S.of(context).template.titleCase.pluralize(),
//       contentPadding: const EdgeInsets.symmetric(
//         horizontal: AppSpacing.sm,
//       ),
//     );

//     final pickedTemplate = await AppVars.rootContext
//         .openDraggableBottomActionSheet<TemplateModel?>(
//       actionSheet: actionSheet,
//     );

//     _onTemplateSelect(ref, pickedTemplate, currTemplateModel);
//   }

//   List<TemplateModel>? _getLatestTemplates(WidgetRef ref) {
//     final templates = ref.watch(dbProvider).templatesCollection.getAll();

//     // get latest version of a templateID
//     return templates.groupLatestBy(
//       (t) => t.templateID,
//       (r) => r.versionID,
//     );
//   }

//   Future<void> _onTemplateSelect(
//     WidgetRef ref,
//     TemplateModel? pickedTemplate,
//     TemplateModel? currTemplateModel,
//   ) async {
//     if (pickedTemplate == null) return;

//     // so picked template is different
//     if (currTemplateModel == null) {
//       ref
//           .watch(currentCaseTemplateProvider.notifier)
//           .onTemplateChange(pickedTemplate);
//     }

//     if (pickedTemplate.templateID == currTemplateModel!.templateID) return;

//     // so we are picking a new template. let us warn user if the picked template version
//     // is not the latest and we will only be able to picked latest version later
//     final latestTemplateByVersion = ref
//         .watch(dbProvider)
//         .templatesCollection
//         .getLatestTemplate(currTemplateModel.templateID);

//     if (currTemplateModel.versionID != latestTemplateByVersion.versionID) {
//       final res = await ref.watch(dialogServiceProvider).showConfirmDialog(
//           '''You are using an old version of ${currTemplateModel.title} template\n 
//         If you chnage to a different template and want to reselect this current template, it will choose the
//         latest version and not your current version of the present template.\n
//         Do you want to proceed?
//         ''');

//       if (res) {
//         ref
//             .watch(currentCaseTemplateProvider.notifier)
//             .onTemplateChange(pickedTemplate);

//         /// *** IMPORTANT ***
//         /// we wait a little for the new template to cause a rebuild of the
//         /// templatedDataFormGroupProvider and then set the new formgoup state to dirty
//         /// for the dirty checker to work in addcasepage
//         await Future<void>.delayed(Durations.short1);

//         ref.watch(templatedDataFormGroupProvider.notifier).markAsDirty();
//       }
//     }
//   }
// }
