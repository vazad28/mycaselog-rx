import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../support_data/support_data.dart';
import 'add_case_provider.dart';

mixin AddCaseMixin {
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
