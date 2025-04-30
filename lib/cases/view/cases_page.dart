import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../add_case/view/add_case_page.dart';
import '../../core/app_vars.dart';

import '../../router/app_router.gr.dart';
import '../cases.dart';

@RoutePage()
class CasesPage extends ConsumerStatefulWidget {
  const CasesPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CasesPageState();
}

class _CasesPageState extends ConsumerState<CasesPage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final notifier = ref.watch(casesNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cases'),
      ),
      body: const Center(
        child: Text('here'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: ScrollReactiveFabButton(
        _scrollController,
        key: const Key('__add_template_fab_button_key__'),
        title: 'Add Case',
        onTap: () =>
            AppVars.rootContext.openAnimationModal<void>(const AddCasePage()),
      ),
    );

    // return Scaffold(
    //     appBar: AppBar(title: const Text('CasesScreen')),
    //     body: Center(
    //         child: FormBuilderSelectionField(
    //       context: AppVars.rootContext,
    //       label: 'Choose tags',
    //       title: 'Select',
    //       options: const [
    //         'Option A',
    //         'Option B',
    //         'Option C',
    //       ],
    //       value: selectedTags,
    //       isMultiSelect: true,
    //       onChanged: (values) => setState(() => selectedTags = values),
    //       name: '',
    //     )));
  }
}
