import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/failure/app_failure_extension.dart';
import '../../core/providers/providers.dart';

part '../../generated/case_details/provider/case_details_provider.g.dart';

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

  /// delete case media
  Future<void> deleteCase() async {
    final caseModel = state.requireValue;
    try {
      /// delete media from storage
      for (final mediaModel in caseModel.medias) {
        await ref.watch(dbProvider).storageCollection.deleteMedia(mediaModel);
      }
    } on FirebaseException catch (e, st) {
      e.toAppFailure(st).log();
      throw AppFailure(
        message: 'Failed to delete media files',
        stackTrace: StackTrace.current,
      );
    } finally {
      /// delete from firestore because we need to make sure the error deleting
      /// files does not compromise this part and also we can  not reference a file
      /// if the ref object is removed from tree if we delete caseModel itself first
      await ref.watch(dbProvider).casesCollection.upsert(
            () => caseModel
              ..removed = 1
              ..timestamp = ModelUtils.getTimestamp,
          );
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
      .getTemplateWithVersion(caseModel.templateID, caseModel.versionID);

  if (templateModel == null) {
    return AsyncError('Missing template for ID', StackTrace.current);
  }

  return AsyncValue.data(templateModel);
}

@riverpod
List<TemplateFieldModel> caseDetailsTemplateFields(
  Ref ref, {
  required CaseModel caseModel,
  required TemplateModel templateModel,
}) {
  final fields = templateModel.fields.map((f) => f.toUnmanaged()).toList();

  if (fields.isEmpty) {
    return <TemplateFieldModel>[];
  }

  final savedValues =
      jsonDecode(caseModel.fieldValuesJson ?? '{}') as Map<String, dynamic>;

  for (final field in fields) {
    final value = savedValues[field.slug];
    if (value != null) {
      field.defaultValue = TemplateFieldModelX.encodeDefaultValue(
        value,
        field.fieldType,
      );
    }
  }

  return templateModel.fields.map((f) => f.toUnmanaged()).toList();
}
