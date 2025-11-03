import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/enums/app_enums.dart';
import '../provider/support_data_provider.dart';

class AnesthesiaBlocksPage extends ConsumerWidget {
  const AnesthesiaBlocksPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var anesthesiaBlocks = ref
        .watch(
          supportDataNotifierProvider.select(
            (e) => e.anesthesiaBlocks,
          ), // Adjust selector based on your provider
        )
        .toList()
      ..sort();

    if (anesthesiaBlocks.isEmpty) {
      anesthesiaBlocks = AnesthesiaBlock.values.namesTitleCase;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Anesthesia Blocks')),
      body: ListView.separated(
        padding: const EdgeInsets.only(left: AppSpacing.sm),
        itemCount: anesthesiaBlocks.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 1, indent: AppSpacing.md),
        itemBuilder: (context, index) {
          final block = anesthesiaBlocks[index];
          return ListTile(
            dense: false,
            title: Text(block),
            onTap: () => ref
                .watch(anesthesiaBlockEditorProvider)
                .show(context, ref, block),
          ).withDismissible(
            context,
            key: ValueKey(block),
            onDismissed: () {
              ref
                  .read(supportDataNotifierProvider.notifier)
                  .updateAnesthesiaBlock(
                    block,
                    null,
                  );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: '__anesthesia_blocks_page_fab_button_key__',
        onPressed: () {
          ref.watch(anesthesiaBlockEditorProvider).show(context, ref, null);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AnesthesiaBlockEditor {
  const AnesthesiaBlockEditor();

  Future<String?> show(
    BuildContext context,
    WidgetRef ref,
    String? block,
  ) async {
    final titlePrefix = block == null ? 'Add' : 'Edit';
    final res = await AppVars.rootContext.showInputDialog<String?>(
      title: '$titlePrefix Anesthesia Block',
      value: block,
      label: 'Anesthesia Block',
    );

    if (res == null) return null;

    ref.read(supportDataNotifierProvider.notifier).updateAnesthesiaBlock(
          block,
          res,
        );
    return res;
  }
}
