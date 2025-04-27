import 'dart:convert';

import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';
import 'package:utils_package/utils_package.dart';

import '../../autocomplete/autocomplete.dart';
import '../../core/providers/providers.dart';
import '../../support_data/provider/support_data_provider.dart';

part '../../generated/add_case/provider/add_case_provider.g.dart';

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

  final _basicFormKey = GlobalKey<FormBuilderState>();
  final _templatedFormKey = GlobalKey<FormBuilderState>();
  final _patientFormKey = GlobalKey<FormBuilderState>();

  @override
  StateOf<CaseModel> build() {
    _caseModel = ref.watch(addCaseSeederProvider).requireValue;
    return const StateOf<CaseModel>.init();
  }

  CaseModel get caseModel => _caseModel;
  GlobalKey<FormBuilderState> get basicFormKey => _basicFormKey;
  GlobalKey<FormBuilderState> get templatedFormKey => _templatedFormKey;
  GlobalKey<FormBuilderState> get patientFormKey => _patientFormKey;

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

  void submit() {
    final basicValues = basicFormKey.currentState?.value ?? {};
    final patientValues = patientFormKey.currentState?.value ?? {};
    final templatedValues = templatedFormKey.currentState?.value ?? {};

    // // TODO: Merge and Save the data properly
    // debugPrint('Basic Form Values: $basicValues');
    // debugPrint('Templated Form Values: $templatedValues');

    /// update with basic data
    final caseModelJson = {
      ...caseModel.toJson(),
      ...patientValues,
      ...basicValues,
    };

    final currentTemplate = ref.read(currentCaseTemplateProvider);

    final createdModel = CaseModelX.fromJson(caseModelJson)
      ..templateID = currentTemplate?.templateID
      ..versionID = currentTemplate?.versionID
      ..fieldValuesJson = jsonEncode(templatedValues);

    ref.read(dbProvider).casesCollection.add(createdModel);
  }
}
