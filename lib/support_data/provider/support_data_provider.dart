import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';
import '../view/anesthesia_blocks_page.dart';
import '../view/assistants_page.dart';
import '../view/surgery_locations_page.dart';

part '../../generated/support_data/provider/support_data_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class SupportDataNotifier extends _$SupportDataNotifier {
  @override
  SupportDataModel build() {
    final sub = ref
        .watch(dbProvider)
        .supportDataCollection
        .getAll()
        .changes
        .listen((data) {
      if (data.results.isNotEmpty) state = data.results.last.toUnmanaged();
    });

    ref.onDispose(sub.cancel);

    return SupportDataModelX.zero(ref.read(authUserProvider).id);
  }

  Future<void> _update(SupportDataModel supportDataModel) async {
    try {
      await ref.watch(dbProvider).supportDataCollection.upsert(
            () => supportDataModel..timestamp = ModelUtils.getTimestamp,
          );
    } on Exception catch (e) {
      e.showFailureSnackBar();
    }
  }

  void updateAssistant(AssistantModel assistant, {CrudAction? crudAction}) {
    try {
      ref.read(dbProvider).supportDataCollection.upsert(() {
        state.assistants.crud(
          assistant,
          getId: (e) => e.assistantID,
          action: crudAction ?? CrudAction.upsert,
        );
        return state;
      });
    } on Exception catch (e) {
      e.showFailureDialog();
    }
  }

  void updateSurgeryLocation(SurgeryLocationModel surgeryLocationModel,
      {CrudAction? crudAction = CrudAction.upsert,}) {
    try {
      ref.read(dbProvider).supportDataCollection.upsert(() {
        state.surgeryLocations.crud(
          surgeryLocationModel,
          getId: (e) => e.locationID,
          action: crudAction ?? CrudAction.upsert,
        );
        return state;
      });
    } on Exception catch (e) {
      e.showFailureDialog();
    }
  }

  void updateAnesthesiaBlock(String? oldValue, String? newValue) {
    try {
      ref.read(dbProvider).supportDataCollection.upsert(() {
        state.anesthesiaBlocks
            .crudSimple(oldValue: oldValue, newValue: newValue);
        return state;
      });
    } on Exception catch (e) {
      e.showFailureDialog();
    }
  }

  void updateActiveFields(List<String> activeFields) {
    try {
      ref.read(dbProvider).supportDataCollection.upsert(() {
        state.activeBasicFields.clear();
        state.activeBasicFields.addAll(activeFields);
        return state;
      });
    } on Exception catch (e) {
      e.showFailureDialog();
    }
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Support Data Editor Providers
/// ////////////////////////////////////////////////////////////////////
@riverpod
SurgeryLocationEditor surgeryLocationEditor(Ref ref) {
  return const SurgeryLocationEditor();
}

@riverpod
AssistantEditor assistantEditor(Ref ref) {
  return const AssistantEditor();
}

@riverpod
AnesthesiaBlockEditor anesthesiaBlockEditor(Ref ref) {
  return const AnesthesiaBlockEditor();
}
