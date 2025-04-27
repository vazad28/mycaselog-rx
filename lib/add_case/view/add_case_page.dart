import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/providers/providers.dart';
import '../../core/utils/functions.dart';
import '../../core/widgets/async_widgets.dart';
import '../add_case.dart';
import 'tabs/basic_data_tab_view.dart';
import 'tabs/templated_data_tab_view.dart';

@RoutePage()
class AddCasePage extends ConsumerStatefulWidget {
  const AddCasePage({
    @PathParam('caseID') this.caseID = 'new',
    @PathParam('tabIndex') this.tabIndex = 0,
    super.key,
  });

  final String caseID;
  final int tabIndex;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddCasePageState();
}

class _AddCasePageState extends ConsumerState<AddCasePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    /// Seed the case provider
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future<void>.delayed(const Duration(milliseconds: 300)).then((value) {
        if (widget.tabIndex > 0) _tabController.animateTo(widget.tabIndex);
      });

      ref.watch(addCaseSeederProvider.notifier).seed(widget.caseID);
    });
  }

  Future<bool> _onWillPop() async {
    if (_hasChanges) {
      final shouldLeave = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Discard Changes?'),
          content: const Text(
              'You have unsaved changes. Are you sure you want to leave?'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel')),
            TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Discard')),
          ],
        ),
      );
      return shouldLeave ?? false;
    }
    return true;
  }

  void _saveForms() {
    final patientFormKey =
        ref.watch(addCaseNotifierProvider.notifier).patientFormKey;
    final basicFormKey =
        ref.watch(addCaseNotifierProvider.notifier).basicFormKey;
    final templatedFormKey =
        ref.watch(addCaseNotifierProvider.notifier).templatedFormKey;

    final patientValid =
        patientFormKey.currentState?.saveAndValidate() ?? false;
    final basicValid = basicFormKey.currentState?.saveAndValidate() ?? false;
    final templatedValid =
        templatedFormKey.currentState?.saveAndValidate() ?? false;

    if (!basicValid || !patientValid) {
      _tabController.animateTo(0);
      return;
    }

    if (!templatedValid) {
      _tabController.animateTo(1);
      return;
    }

    ref.watch(addCaseNotifierProvider.notifier).submit();

    setState(() {
      _hasChanges = false;
    });

    Navigator.pop(context); // or show success
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop || !_hasChanges) return;
        final shouldPop = await onUnsavedFormPagePop(context);
        if (shouldPop && context.mounted) Navigator.of(context).pop(result);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Add Case'),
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
          actions: [FormSaveButton(onPressed: _saveForms)],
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
      ),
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
