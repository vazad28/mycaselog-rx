part of '../case_details_view.dart';

class CaseDetailsTemplatedDataTab extends ConsumerWidget {
  const CaseDetailsTemplatedDataTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseDetails = ref.watch(caseDetailsNotifierProvider);

    return caseDetails.maybeWhen(
      orElse: () => const Loading(),
      data: (caseModel) {
        return Builder(
          builder: (context) {
            return CustomScrollView(
              slivers: <Widget>[
                SliverOverlapInjector(
                  handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                    context,
                  ),
                ),
                // Show full-screen empty state when no data
                if (caseModel.templateID == null)
                  LoadingSliver(
                    child: Text(S.of(context).noData),
                  )

                // Or show actual templated content as a list
                else
                  SliverList(
                    key: Key(
                      '__case_details_templated_tab_${caseModel.timestamp}__',
                    ),
                    delegate: SliverChildListDelegate([
                      _CaseTemplateWidget(caseModel: caseModel),
                    ]),
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

class _CaseTemplateWidget extends ConsumerWidget {
  const _CaseTemplateWidget({required this.caseModel});

  final CaseModel caseModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateModelAsync = ref.watch(caseDetailsTemplateModelProvider);

    return AsyncValueWidget<TemplateModel?>(
      value: templateModelAsync,
      data: (templateModel) {
        if (templateModel == null) return const SizedBox.shrink();

        return Column(
          children: [
            SectionHeaderBar(
              title: S.of(context).template.titleCase,
              trailingWidgets: [
                if (templateModel.title != null) Text(templateModel.title!),
                const SizedBox(width: AppSpacing.md),
                const Icon(Icons.unfold_more),
              ],
            ),
            Divider(
              height: 0.5,
              color: context.colorScheme.surfaceContainerHighest,
            ),
            VerticalSpacer.sm,
            _TemplatedDataFieldsWidget(
              caseModel: caseModel,
              templateModel: templateModel,
            ).paddingAll(AppSpacing.xs),
          ],
        );
      },
    );
  }
}

class _TemplatedDataFieldsWidget extends ConsumerWidget {
  const _TemplatedDataFieldsWidget({
    required this.caseModel,
    required this.templateModel,
  });

  final CaseModel caseModel;
  final TemplateModel templateModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedValues =
        jsonDecode(caseModel.fieldValuesJson ?? '{}') as Map<String, dynamic>;

    return Column(
      children: templateModel.fields
          .map(
            (e) => CaseDetailsField(
              label: e.title ?? e.fieldID,
              value: (savedValues[e.slug] ?? e.defaultValue).toString(),
              //value: e.parsedDefaultValue(savedValues[e.slug]).toString(),
              suffix: e.suffixText,
            ),
          )
          .toList(),
    );
  }
}
