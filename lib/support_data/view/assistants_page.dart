import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../provider/support_data_provider.dart';

@RoutePage()
class AssistantsPage extends ConsumerWidget {
  const AssistantsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assistants =
        ref.watch(supportDataNotifierProvider.select((e) => e.assistants));

    return Scaffold(
      appBar: AppBar(title: const Text('Assistants')),
      body: ListView.separated(
        padding: const EdgeInsetsGeometry.all(AppSpacing.md),
        itemCount: assistants.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final assistant = assistants[index];
          return MaterialCardTile(
            title: assistant.name ?? 'No Name',
            subtitle: assistant.phone,
            onTap: () => _openAssistantEditor(ref, assistant),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _openAssistantEditor(ref, AssistantModelX.zero());
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _openAssistantEditor(
    WidgetRef ref,
    AssistantModel assistantModel,
  ) async {
    final res = await AppVars.rootContext
        .showMultiInputModal<Map<String, String>>(
            title: 'Add Assistants',
            dialogModels: [
          InputDialogModel(
            label: AssistantModelProps.name.name,
            value: assistantModel.name,
          ),
          InputDialogModel(
            label: AssistantModelProps.phone.name,
            value: assistantModel.phone,
          ),
          InputDialogModel(
            label: AssistantModelProps.photoUrl.name,
            value: assistantModel.photoUrl,
          ),
        ]);

    if (res == null) return;
    ref.read(supportDataNotifierProvider.notifier).updateAssistant(
          assistantModel
            ..name = res[AssistantModelProps.name.name]
            ..phone = res[AssistantModelProps.phone.name]
            ..photoUrl = res[AssistantModelProps.photoUrl.name],
        );
  }
}
