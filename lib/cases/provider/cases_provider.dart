import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';

part '../../generated/cases/provider/cases_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class CasesNotifier extends _$CasesNotifier {
  @override
  StateOf<CaseModel> build() {
    return const StateOf<CaseModel>.init();
  }

  TemplateModel? getTemplate() {
    try {
      return ref.read(dbProvider).templatesCollection.getAll().first;
    } on FirestoreFailure catch (e, st) {
      e.showFailureSnackBar(stackTrace: st);
    }
  }

  Future<void> addCase(CaseModel caseModel) async {
    try {
      await ref.read(dbProvider).casesCollection.add(caseModel);
    } on FirestoreFailure catch (e, st) {
      e.showFailureSnackBar(stackTrace: st);
    }
  }
}
