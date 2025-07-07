import 'dart:convert';

import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';
import 'package:utils_package/utils_package.dart';

import '../../autocomplete/autocomplete.dart';
import '../../core/failure/app_failure.dart';
import '../../core/failure/logger.dart';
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

  void seed(String caseID) {
    if (caseID == 'new') {
      state = AsyncValue.data(CaseModelX.zero());
      return;
    }
    final caseModel = ref.watch(dbProvider).casesCollection.getSingle(caseID);

    if (caseModel == null) {
      state = AsyncValue.error('No case', StackTrace.current);
    } else {
      state = AsyncValue.data(caseModel);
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
  StateOf<CaseModel> build() {
    _caseModel = ref.watch(addCaseSeederProvider).requireValue;
    return const StateOf<CaseModel>.init();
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
      logger.i('Form values read');

      /// update with basic data
      final caseModelJson = {..._caseModel.toJson(), ...basicFormValues};
      logger.i('caseModelJson generated');

      final currTemplateModel = ref.read(currentCaseTemplateProvider);
      logger.i('currTemplateModel read');

      final createdModel = CaseModelX.fromJson(caseModelJson)
        ..patientModel = PatientModelX.fromJson(
          {..._caseModel.patientModel!.toJson(), ...patientFormValues},
        )
        ..versionID = currTemplateModel?.versionID
        ..templateID = currTemplateModel?.templateID
        ..fieldValuesJson = jsonEncode(templatedFormValues);

      logger.i('model for save created');

      return ref.watch(dbProvider).casesCollection.add(createdModel);
    } on Exception catch (e) {
      e.log();
      rethrow;
    }
  }
}


/// provider for surgery locations 
/// we need this separate here so we can update the view