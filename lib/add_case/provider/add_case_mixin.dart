import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../support_data/support_data.dart';
import 'add_case_provider.dart';

mixin AddCaseMixin {
  List<ActivableCaseField> watchActiveFieldsList(WidgetRef ref) {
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

  FormGroup patientDataForm(WidgetRef ref) =>
      ref.read(patientDataFormGroupProvider);

  FormGroup basicDataForm(WidgetRef ref) =>
      ref.read(basicDataFormGroupProvider);

  FormGroup templatedDataForm(WidgetRef ref) =>
      ref.read(templatedDataFormGroupProvider);

  List<AssistantModel> assistants(WidgetRef ref) =>
      ref.watch(supportDataNotifierProvider.select((e) => e.assistants));

  List<String> anesthesiaBlocks(WidgetRef ref) =>
      ref.watch(supportDataNotifierProvider.select((e) => e.anesthesiaBlocks));

  //surgeryLocations
  List<SurgeryLocationModel> surgeryLocations(WidgetRef ref) =>
      ref.watch(supportDataNotifierProvider.select((e) => e.surgeryLocations));
}
