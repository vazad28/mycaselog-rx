part of '../tabs/templated_data_tab_view.dart';

class TemplatedDataForm extends ConsumerStatefulWidget {
  const TemplatedDataForm({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TemplatedDataFormState();
}

class _TemplatedDataFormState extends ConsumerState<TemplatedDataForm>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final templateModel = ref.watch(currentCaseTemplateProvider);

    if (templateModel == null) return Loading.textOnly(S.of(context).noData);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: DynamicTemplateForm(
        rootContext: AppVars.rootContext,
        formKey: ref.watch(addCaseNotifierProvider.notifier).templatedFormKey,
        template: templateModel,
        //initialValues: {}
        //ref.watch(addCaseSeederProvider.notifier).initialValues,
      ),
    );
  }
}
