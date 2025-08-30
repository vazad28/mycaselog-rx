import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../stats.dart';

class StatsCasesCountWidget extends ConsumerWidget {
  const StatsCasesCountWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(statsCasesNotifierProvider);
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: Text(
        data?.length.toString() ?? '0',
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
