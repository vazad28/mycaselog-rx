import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/widgets/form_builder_selection_field.dart';
import '../cases.dart';

@RoutePage()
class CasesPage extends ConsumerStatefulWidget {
  const CasesPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CasesPageState();
}

class _CasesPageState extends ConsumerState<CasesPage> {
  List<String> selectedTags = [];

  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(casesNotifierProvider.notifier);

    return Scaffold(
        appBar: AppBar(title: const Text('CasesScreen')),
        body: Center(
            child: SelectionField(
          label: "Choose tags",
          footerTitle: 'Select',
          //footerAction: TextButton(onPressed: () {}, child: Text('Something')),
          options: [
            'Option A',
            'Option B',
            'Option C',
          ],
          value: selectedTags,
          isMultiSelect: true,
          onChanged: (values) => setState(() => selectedTags = values),
          context: AppVars.rootContext,
        )));
  }
}
