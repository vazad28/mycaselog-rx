import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_vars.dart';
import '../../../core/widgets/async_widgets.dart';
import '../../../templates/provider/templates_provider.dart';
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

class _SelectTemplateBar extends ConsumerWidget {
  const _SelectTemplateBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateModel = ref.watch(currentCaseTemplateProvider);

    print(templateModel?.templateID);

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
    final templatesAsync = ref.watch(templatesGroupedProvider());

    final templates = templatesAsync.when(
      data: (templates) => templates,
      loading: () {
        return <TemplateModel>[];
      },
      error: (err, stack) {
        return <TemplateModel>[];
      },
    );

    if (templates.isEmpty) return;

    final actions = templates
        .map(
          (e) => BottomSheetTileModel<TemplateModel>(
            title: e.title ?? 'No title'.hardcoded,
            subtitle: e.desc,
            value: e,
            isActive: templateModel?.templateID == e.templateID,
          ),
        )
        .toList();

    final selectedTemplate = await AppVars.rootContext
        .showDraggableBottomActionSheet<TemplateModel?>(
      title: S.of(context).template.titleCase.pluralize(),
      actions: actions,
    );

    ref
        .read(currentCaseTemplateProvider.notifier)
        .onTemplateChange(selectedTemplate);
  }
}
