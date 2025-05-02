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
            subtitle: (assistant.phone?.isEmpty ?? true)
                ? 'No Phone'
                : assistant.phone,
            onTap: () => ref
                .watch(assistantEditorProvider)
                .show(context, ref, assistant),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: '__assistants_page_fab_button_key__',
        onPressed: () {
          ref.watch(assistantEditorProvider).show(context, ref, null);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// Editor for surgery location
class AssistantEditor {
  const AssistantEditor();

  Future<void> show(
    BuildContext context,
    WidgetRef ref,
    AssistantModel? model, // Changed to AssistantModel
  ) async {
    final titleSuffix = model == null ? 'Add' : 'Edit';

    final assistantModel =
        model ?? AssistantModelX.zero(); // Changed to AssistantModelX.zero()

    final res =
        await AppVars.rootContext.showMultiInputModal<Map<String, dynamic>?>(
      title: '$titleSuffix Assistant', // Changed title
      dialogModels: [
        InputDialogModel(
          label:
              AssistantModelProps.name.name, // Changed to AssistantModelProps
          value: assistantModel.name,
        ),
        InputDialogModel(
          label:
              AssistantModelProps.phone.name, // Changed to AssistantModelProps
          value: assistantModel.phone,
        ),
        InputDialogModel(
          label: AssistantModelProps
              .photoUrl.name, // Changed to AssistantModelProps
          value: assistantModel.photoUrl,
        ),
      ],
    );

    if (res == null) return;

    ref.watch(supportDataNotifierProvider.notifier).updateAssistant(
          // Changed to updateAssistant
          assistantModel!
            ..name = res[AssistantModelProps.name.name]
                as String? // Changed to AssistantModelProps
            ..phone = res[AssistantModelProps.phone.name]
                as String? // Changed to AssistantModelProps
            ..photoUrl = res[AssistantModelProps.photoUrl.name]
                as String?, // Changed to AssistantModelProps
        );
  }
}
