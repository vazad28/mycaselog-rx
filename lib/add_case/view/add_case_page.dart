import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_mixins.dart';
import '../../core/failure/app_failures.dart';
import '../../core/widgets/async_widgets.dart';
import '../add_case.dart';
import 'tabs/basic_data_tab_view.dart';
import 'tabs/template_data_tab_view.dart';

class AddCasePage extends ConsumerStatefulWidget {
  const AddCasePage({
    required this.caseID,
    this.tabIndex = 0,
    this.toDuplicate = false,
    super.key,
  });

  final String caseID;
  final int tabIndex;
  final bool toDuplicate;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddCasePageState();
}

class _AddCasePageState extends ConsumerState<AddCasePage>
    with SingleTickerProviderStateMixin, AddCaseMixin, AppMixins {
  late TabController _tabController;

  FormGroup get _patientDataForm => patientDataForm(ref);
  FormGroup get _basicDataForm => basicDataForm(ref);
  FormGroup get _templatedDataForm => templatedDataForm(ref);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    /// Seed the case provider
    SchedulerBinding.instance.addPostFrameCallback((_) {
      hideBottomNavbar(ref);
      Future<void>.delayed(const Duration(milliseconds: 300)).then((value) {
        if (widget.tabIndex > 0) _tabController.animateTo(widget.tabIndex);
      });

      ref
          .watch(addCaseSeederProvider.notifier)
          .seed(widget.caseID, toDuplicate: widget.toDuplicate);
    });
  }

  bool get isAnyFormDirty => [
        _patientDataForm,
        _basicDataForm,
        _templatedDataForm,
      ].any((form) => form.dirty);

  /// Validate the form data
  bool get _validateForms {
    if (_patientDataForm.invalid || _basicDataForm.invalid) {
      _patientDataForm.markAllAsTouched();
      _basicDataForm.markAllAsTouched();
      _tabController.animateTo(0);
      return false;
    }

    if (_templatedDataForm.invalid) {
      _templatedDataForm.markAllAsTouched();
      _tabController.animateTo(1);
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: const Text('Add Case'),
        leading: const BackButton(),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Basic Data'),
              Tab(text: 'Templated Data'),
            ],
          ),
        ),
        actions: [
          FormSaveButton(
            onPressed: () async {
              if (!_validateForms) return;
              try {
                await ref.watch(addCaseNotifierProvider.notifier).submit();
                if (context.mounted) context.pop(true);
              } on Exception catch (e, st) {
                e.toAppFailure(stackTrace: st).showSnackBar();
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        top: false, //critical
        child: AsyncValueWidget(
          value: ref.watch(addCaseSeederProvider),
          data: (_) => TabBarView(
            controller: _tabController,
            children: const [
              KeepAliveWrapper(
                key: Key('__basic_case_data_add_case_tab__'),
                child: BasicDataTabView(),
              ),
              KeepAliveWrapper(
                key: Key('__template_case_data_add_case_tab__'),
                child: TemplateDataTabView(),
              ),
            ],
          ),
        ),
      ),
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        showBottomNavbar(ref);
        if (didPop) return;

        if (!isAnyFormDirty) {
          if (context.mounted) Navigator.of(context).pop(result);
          return;
        }

        final shouldPop = await context.showUnsavedChangesDialog();
        if (shouldPop && context.mounted) Navigator.of(context).pop(result);
      },
      child: scaffold,
    );
  }
}

// class _SubmitButton extends ConsumerWidget {
//   const _SubmitButton();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final submitState = ref.watch(formSubmitProvider(() async {
//       ref.watch(addCaseNotifierProvider.notifier)
//     }))
//       ..when(
//         data: (_) => const Text('Success!'),
//         loading: () => const CircularProgressIndicator(),
//         error: (e, _) => Text('Error: $e'),
//       );
//   }
// }
