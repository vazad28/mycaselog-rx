import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_vars.dart';
import '../../../core/providers/providers.dart';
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

class _SelectTemplateBar extends ConsumerWidget with AddCaseMixin {
  const _SelectTemplateBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateModel = ref.watch(currentCaseTemplateProvider);

    final child = SectionHeaderBar(
      title: S.of(context).template.titleCase,
      trailingWidgets: [
        if (templateModel?.title != null) Text(templateModel!.title!),
        const SizedBox(width: AppSpacing.md),
        const Icon(Icons.unfold_more),
      ],
    );

    return GestureDetector(
      child: child,
      onTap: () => _openTemplateSelectionSheet(ref, context, templateModel),
    );
  }

  Future<void> _openTemplateSelectionSheet(
    WidgetRef ref,
    BuildContext context,
    TemplateModel? templateModel,
  ) async {
    final templates = ref.watch(dbProvider).templatesCollection.getAll();

    final groupedTemplates = templates.groupLatestBy(
      (t) => t.templateID,
      (r) => r.versionID,
    );

    if (groupedTemplates.isEmpty) {
      return context.showInfoDialog('No templates created');
    }

    final actions = groupedTemplates
        .map(
          (e) => BottomSheetAction<TemplateModel>(
            title: e.title ?? 'No title'.hardcoded,
            subtitle: e.desc,
            value: e,
            isActive: templateModel?.templateID == e.templateID,
          ),
        )
        .toList();

    final selectedTemplate = await AppVars.rootContext
        .openDraggableBottomActionSheet<TemplateModel?>(
      actionSheet: BottomActionSheet<TemplateModel>(
        actions: actions,
        title: S.of(context).template.titleCase.pluralize(),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
        ),
      ),
    );

    if (selectedTemplate?.templateID == templateModel?.templateID) return;

    ref
        .watch(currentCaseTemplateProvider.notifier)
        .onTemplateChange(selectedTemplate);

    /// *** IMPORTANT ***
    /// we wait a little for the new template to cause a rebuild of the
    /// templatedDataFormGroupProvider and then set the new formgoup state to dirty
    /// for the dirty checker to work in addcasepage
    await Future<void>.delayed(Durations.short1).then((_) {
      ref.watch(templatedDataFormGroupProvider.notifier).markAsDirty();
    });
  }
}
