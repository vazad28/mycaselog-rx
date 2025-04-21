import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../provider/templates_provider.dart';

class TemplatesBottomAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const TemplatesBottomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kMinInteractiveDimension);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SectionHeaderBar(
      //leadingIcon: Icons.view_list,
      title: 'Showing Templates',
      trailingWidgets: [
        TextButton(
          onPressed: () => ref
              .watch(showActiveTemplatesProvider.notifier)
              .update((cb) => !cb),
          child: ref.watch(showActiveTemplatesProvider)
              ? const Text('ACTIVE')
              : const Text('IN-ACTIVE'),
        ),
      ],
    );
  }
}
