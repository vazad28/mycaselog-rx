import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../support_data/support_data.dart';
import '../../support_data/view/anesthesia_blocks_page.dart';

mixin AddCaseMixin {
  List<AssistantModel> assistants(WidgetRef ref) =>
      ref.watch(supportDataNotifierProvider.select((e) => e.assistants));

  List<String> anesthesiaBlocks(WidgetRef ref) =>
      ref.watch(supportDataNotifierProvider.select((e) => e.anesthesiaBlocks));

  //surgeryLocations
  List<SurgeryLocationModel> surgeryLocations(WidgetRef ref) =>
      ref.watch(supportDataNotifierProvider.select((e) => e.surgeryLocations));
}
