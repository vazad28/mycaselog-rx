import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../support_data/provider/support_data_provider.dart';

class SurgeryLocationSelector extends ConsumerStatefulWidget {
  const SurgeryLocationSelector({this.selectedValue, super.key});

  final String? selectedValue;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SurgeryLocationSelectorState();
}

class _SurgeryLocationSelectorState
    extends ConsumerState<SurgeryLocationSelector> {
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
          : [
              RadioSelectOption(
                title: widget.selectedValue?.titleCase ?? S.of(context).noData,
                value: widget.selectedValue?.titleCase ?? S.of(context).noData,
              ),
            ],
      isMultiSelect: false,
      footerTitle: S.of(context).location.titleCase,
      footerTrailing: IconButton(
        icon: const Icon(Icons.place_outlined),
        onPressed: () async {
          final newModel = await ref
              .watch(surgeryLocationEditorProvider)
              .show(context, ref, null);
          if (newModel == null) return;
          if (getAllModels().contains(newModel)) return;

          addNewModel(newModel);
        },
      ),
    );
  }

  List<SurgeryLocationModel> getAllModels() {
    return ref.read(
          supportDataNotifierProvider.select((e) => e.surgeryLocations),
        ) ??
        [];
  }

  void createOptions(List<SurgeryLocationModel> locations) {
    final newOptions = locations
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

  void addNewModel(SurgeryLocationModel newModel) {
    final newAllModels = getAllModels()..add(newModel);
    createOptions(newAllModels);
  }
}
