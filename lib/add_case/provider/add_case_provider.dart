import 'dart:convert';

import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';
import 'package:utils_package/utils_package.dart';

import '../../autocomplete/autocomplete.dart';
import '../../core/enums/app_enums.dart';
import '../../core/failure/app_failures.dart';
import '../../core/providers/providers.dart';
import '../../support_data/provider/support_data_provider.dart';

part '../../generated/add_case/provider/add_case_provider.g.dart';
part './form_group_providers.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
@riverpod
class AddCaseSeeder extends _$AddCaseSeeder {
  @override
  AsyncValue<CaseModel> build() {
    return const AsyncValue.loading();
  }

  void seed(String caseID, {required bool toDuplicate}) {
    if (caseID == 'new') {
      state = AsyncValue.data(CaseModelX.zero());
      return;
    }
    final caseModel = ref.watch(dbProvider).casesCollection.getSingle(caseID);

    if (caseModel == null) {
      state = AsyncValue.error('No case', StackTrace.current);
      return;
    }

    if (!toDuplicate) {
      state = AsyncValue.data(caseModel);
    } else {
      /// If to duplicate, we create a new CaseModel with the same data
      final newCaseID = ModelUtils.uniqueID;
      final newTimestamp = ModelUtils.getTimestamp;

      final oldCaseJson = caseModel.toJson();
      oldCaseJson['id'] = newCaseID;
      oldCaseJson['createdAt'] = newTimestamp;
      oldCaseJson['timestamp'] = newTimestamp;
      oldCaseJson
        ..remove('medias') // remove medias to avoid copying them
        ..remove('notes') // remove medias to avoid copying them
        ..remove('linkedCaseModel'); // remove backlinks to avoid copying them

      final newCaseModel = CaseModelX.fromJson(oldCaseJson);
      state = AsyncValue.data(newCaseModel);
    }
  }
}

@riverpod
class CurrentCaseTemplate extends _$CurrentCaseTemplate {
  @override
  TemplateModel? build() {
    final caseModel = ref.watch(addCaseSeederProvider).requireValue;

    if (caseModel.templateID == null) return null;

    return ref
        .read(dbProvider)
        .templatesCollection
        .getTemplateWithVersion(caseModel.templateID, caseModel.versionID);
  }

  void onTemplateChange(TemplateModel? templateModel) {
    if (templateModel != null) state = templateModel;
  }
}

// A provider to fetch and cache the latest templates.
@riverpod
FutureOr<List<TemplateModel>> latestTemplates(Ref ref) {
  final templates = ref.watch(dbProvider).templatesCollection.getAll();
  return templates.groupLatestBy((t) => t.templateID, (r) => r.versionID);
}

@riverpod
List<ActivableCaseField> addCaseActiveFields(Ref ref) {
  return ref.watch(
    supportDataNotifierProvider.select((supportData) {
      if (supportData.activeBasicFields.isEmpty) {
        return ActivableCaseField.values;
      }

      return supportData.activeBasicFields
          .map((name) => ActivableCaseField.values.byName(name))
          .nonNulls
          .toList();
    }),
  );
}

@riverpod
class AddCaseNotifier extends _$AddCaseNotifier {
  late final CaseModel _caseModel;

  @override
  AsyncState<CaseModel> build() {
    _caseModel = ref.watch(addCaseSeederProvider).requireValue;
    return const AsyncStateInit<CaseModel>();
  }

  CaseModel get caseModel => _caseModel;

  Future<List<AutoCompleteItem>> autoCompleteData(
    String? query,
    String dataFieldName,
  ) {
    return ref
        .watch(dbProvider)
        .casesCollection
        .getAutoCompleteData(query, dataFieldName)
        .then((data) => data.map(AutoCompleteItem.new).toList());
  }

  Future<void> submit() {
    try {
      final basicFormValues = ref.read(basicDataFormGroupProvider).value;
      final patientFormValues = ref.read(patientDataFormGroupProvider).value;
      final templatedFormValues =
          ref.read(templatedDataFormGroupProvider).value;

      /// update with basic data
      final caseModelJson = {..._caseModel.toJson(), ...basicFormValues};
      //logger.i('caseModelJson generated');

      final currTemplateModel = ref.read(currentCaseTemplateProvider);
      //logger.i('currTemplateModel read');

      final createdModel = CaseModelX.fromJson(caseModelJson)
        ..patientModel = PatientModelX.fromJson(
          {..._caseModel.patientModel!.toJson(), ...patientFormValues},
        )
        ..versionID = currTemplateModel?.versionID
        ..templateID = currTemplateModel?.templateID
        ..timestamp = ModelUtils.getTimestamp
        ..fieldValuesJson = jsonEncode(templatedFormValues);

      //logger.i('model for save created');

      return ref.watch(dbProvider).casesCollection.add(createdModel);
    } on Exception catch (e, st) {
      e.toAppFailure(stackTrace: st).log();
      rethrow;
    }
  }
}
