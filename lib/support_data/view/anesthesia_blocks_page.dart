import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../provider/support_data_provider.dart';

@RoutePage()
class AnesthesiaBlocksPage extends ConsumerWidget {
  const AnesthesiaBlocksPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final anesthesiaBlocks = ref.watch(
      supportDataNotifierProvider.select(
        (e) => e.anesthesiaBlocks,
      ), // Adjust selector based on your provider
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Anesthesia Blocks')),
      body: ListView.separated(
        padding: const EdgeInsetsGeometry.all(AppSpacing.md),
        itemCount: anesthesiaBlocks.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final block = anesthesiaBlocks[index];
          return MaterialCardTile(
            title: block,
            onTap: () => _openBlockEditor(ref, block),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _openBlockEditor(ref, null); // Assuming a zero constructor exists
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _openBlockEditor(
    WidgetRef ref,
    String? block,
  ) async {
    final page = MultiInputDialog(
      title: 'Add Anesthesia Block',
      dialogModels: [
        InputDialogModel(
          label: 'Anesthesia Block', // Assuming such props exist
          value: block,
        ),
      ],
    );

    final res = await AppVars.rootContext.showInputDialog<String?>(
      title: 'Add Anesthesia Block',
      value: block,
      label: 'Anesthesia Block',
    );

    ref
        .read(supportDataNotifierProvider.notifier)
        .updateAnesthesiaBlock(block, res);
  }
}
