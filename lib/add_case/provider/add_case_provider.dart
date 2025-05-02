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
import '../../core/providers/providers.dart';
import '../../support_data/provider/support_data_provider.dart';
import 'add_case_mixin.dart';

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
        .watch(dbProvider)
        .templatesCollection
        .getSingle(caseModel.templateID!);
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

// Riverpod provider for the list of BottomSheetTileModel<TemplateModel>
@riverpod
List<BottomSheetTileModel<TemplateModel>> addCaseTemplatesList(
    Ref ref, TemplateModel? templateModel) {
  final results = ref.watch(dbProvider).templatesCollection.getAll();
  return results
      .map(
        (e) => BottomSheetTileModel<TemplateModel>(
            title: e.title ?? 'No title'.hardcoded,
            subtitle: e.desc,
            value: e,
            isActive: templateModel?.templateID == e.templateID),
      )
      .toList();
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
      print('Form values read');

      /// update with basic data
      final caseModelJson = {..._caseModel.toJson(), ...basicFormValues};
      print('caseModelJson generated');

      final currTemplateModel = ref.read(currentCaseTemplateProvider);
      print('currTemplateModel read');

      final createdModel = CaseModelX.fromJson(
        {..._caseModel.patientModel!.toJson(), ...caseModelJson},
      )
        ..patientModel = PatientModelX.fromJson(patientFormValues)
        ..versionID = currTemplateModel?.versionID
        ..templateID = currTemplateModel?.templateID;
      //..fieldValuesJson = jsonEncode(templatedFormValues);

      print('model for save created');

      return ref.watch(dbProvider).casesCollection.add(createdModel);
    } on Exception catch (e) {
      e.log();
      rethrow;
    }
  }
}
