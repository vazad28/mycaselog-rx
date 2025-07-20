import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../support_data/provider/support_data_provider.dart';

class AnesthesiaBlockSelector extends ConsumerStatefulWidget {
  const AnesthesiaBlockSelector({this.selectedValue, super.key});

  final List<String>? selectedValue;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AnesthesiaBlockSelectorState();
}

class _AnesthesiaBlockSelectorState
    extends ConsumerState<AnesthesiaBlockSelector> {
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
                  title: e,
                  value: e,
                ),
              )
              .toList(),
      isMultiSelect: true,
      footerTitle: S.of(context).anesthesiaBlocks.titleCase,
      footerTrailing: IconButton(
        icon: const Icon(Icons.add),
        onPressed: () async {
          final newModel = await ref
              .watch(anesthesiaBlockEditorProvider)
              .show(context, ref, null);

          if (newModel == null) return;
          if (getAllModels().contains(newModel)) return;

          addNewModel(newModel);
        },
      ),
    );
  }

  List<String> getAllModels() {
    return ref.read(
          supportDataNotifierProvider.select((e) => e.anesthesiaBlocks),
        ) ??
        [];
  }

  void createOptions(List<String> models) {
    final newOptions = models
        .map(
          (e) => RadioSelectOption(
            title: e.titleCase,
            value: e,
          ),
        )
        .toList();

    setState(() {
      options = newOptions;
    });
  }

  void addNewModel(String newModel) {
    final newAllModels = getAllModels()..add(newModel);
    createOptions(newAllModels);
  }
}
