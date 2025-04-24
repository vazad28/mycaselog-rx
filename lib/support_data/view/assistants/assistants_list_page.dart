import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../provider/support_data_provider.dart';

part './assistant_add_page.dart';

@RoutePage()
class AssistantsListPage extends ConsumerWidget {
  const AssistantsListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assistants =
        ref.watch(supportDataNotifierProvider.select((e) => e.assistants));

    return Scaffold(
      appBar: AppBar(title: const Text('Assistants')),
      body: ListView.separated(
        itemCount: assistants.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final assistant = assistants[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: assistant.photoUrl != null
                  ? NetworkImage(assistant.photoUrl!)
                  : null,
              child:
                  assistant.photoUrl == null ? const Icon(Icons.person) : null,
            ),
            title: Text(assistant.name ?? 'No Name'),
            subtitle: Text(assistant.phone ?? ''),
            trailing: PopupMenuButton(
              onSelected: (value) {
                if (value == 'edit') {
                  // showDialog(
                  //   context: context,
                  //   builder: (_) => AssistantDialog(assistant: assistant),
                  // );
                } else if (value == 'delete') {
                  assistants.remove(assistant);
                  //ref.read(supportDataNotifierProvider.notifier).updateAssistant(assistant);
                }
              },
              itemBuilder: (_) => [
                const PopupMenuItem(value: 'edit', child: Text('Edit')),
                const PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final assistantName = await context.showInputDialog<String?>(
            title: 'Add assistant',
          );

          if (assistantName?.isNotEmpty ?? false) {
            // assistants.add(
            //     AssistantModelX.zero().toUnmanaged()..name = assistantName);
            ref
                .read(supportDataNotifierProvider.notifier)
                .updateAssistant(AssistantModelX.zero()..name = assistantName);
          }
          // final assistantModel = await showDialog<AssistantModel?>(
          //   context: context,
          //   builder: (_) => const AddAssistantPage(),
          // );
          // if (assistantModel != null) {
          //   if (assistants?.isEmpty ?? true) {
          //     return assistants!.add(assistantModel);
          //   }

          //   final index = assistants!
          //       .indexWhere((e) => e.assistantID == assistantModel.assistantID);
          //   if (index != -1) assistants[index] = assistantModel;
          // }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
