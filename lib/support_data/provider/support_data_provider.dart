import 'package:data_package/data_package.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';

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

  void updateAssistant(AssistantModel assistant) {
    try {
      print("do something here with assistant");
      ref.read(dbProvider).supportDataCollection.upsert(() {
        state.assistants.crud(assistant,
            getId: (e) => e.assistantID, action: CrudAction.upsert);
        return state;
      });
      //_update(state..assistants = RealmList<AssistantModel>(assistants));
    } on Exception catch (e) {
      e.showFailureDialog();
    }
  }
}
