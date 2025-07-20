import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../support_data/provider/support_data_provider.dart';

class AssistantSelector extends ConsumerStatefulWidget {
  const AssistantSelector({this.selectedValue, super.key});

  final List<String>? selectedValue;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AssistantSelectorState();
}

class _AssistantSelectorState extends ConsumerState<AssistantSelector> {
  List<RadioSelectOption> options = [];

  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      final allModels = getAllModels();
      createOptions(allModels);
    });
  }

  @override
  Widget build(BuildContext context) {
    return RadioSelectModal(
      key: ValueKey(options),
      options: options,
      selectedOption: widget.selectedValue == null
          ? []
          : widget.selectedValue!
              .map(
                (e) => RadioSelectOption(
                  title: e.titleCase,
                  value: e,
                ),
              )
              .toList(),
      isMultiSelect: true,
      footerTitle: S.of(context).assistant.titleCase,
      footerTrailing: IconButton(
        icon: const Icon(Icons.person_add_alt_1_rounded),
        onPressed: () async {
          final newModel =
              await ref.watch(assistantEditorProvider).show(context, ref, null);

          if (newModel == null) return;
          if (getAllModels().contains(newModel)) return;

          addNewModel(newModel);
        },
      ),
    );
  }

  List<AssistantModel> getAllModels() {
    return ref.read(
          supportDataNotifierProvider.select((e) => e.assistants),
        ) ??
        [];
  }

  void createOptions(List<AssistantModel> assistants) {
    final newOptions = assistants
        .map(
          (e) => RadioSelectOption(
            title: e.name?.titleCase ?? S.of(context).noData,
            value: e.name ?? S.of(context).noData,
          ),
        )
        .toList();

    setState(() {
      options = newOptions;
    });
  }

  void addNewModel(AssistantModel newModel) {
    final newAllModels = getAllModels()..add(newModel);
    createOptions(newAllModels);
  }
}
