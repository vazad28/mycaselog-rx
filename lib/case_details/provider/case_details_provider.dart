import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/failure/app_failure.dart';
import '../../core/failure/logger.dart';
import '../../core/providers/providers.dart';

part '../../generated/case_details/provider/case_details_provider.g.dart';
part './case_details_mixins.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
final caseIdProvider = StateProvider.autoDispose<String?>((ref) => null);

@riverpod
class CaseDetailsNotifier extends _$CaseDetailsNotifier {
  @override
  AsyncValue<CaseModel> build() {
    ref.listen<String?>(caseIdProvider, (_, next) {
      if (next != null) seed(next);
    });

    return const AsyncValue.loading();
  }

  void seed(String caseID) {
    final caseModel = ref.watch(dbProvider).casesCollection.getSingle(caseID);

    if (caseModel == null) {
      state = AsyncValue.error('No case', StackTrace.current);
    } else {
      state = AsyncValue.data(caseModel);
    }
  }
}

@riverpod
AsyncValue<TemplateModel?> caseDetailsTemplateModel(
  Ref ref,
) {
  final caseModelAsync = ref.watch(caseDetailsNotifierProvider);

  final caseModel = caseModelAsync.value;
  if (caseModel == null) return const AsyncLoading();
  if (caseModel.templateID == null) return const AsyncValue.data(null);

  final templateModel = ref
      .watch(dbProvider)
      .templatesCollection
      .getSingle(caseModel.templateID!);

  if (templateModel == null) {
    return AsyncError('Missing template for ID', StackTrace.current);
  }

  return AsyncValue.data(templateModel);
}
