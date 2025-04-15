import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/exceptions/exception_handler_mixin.dart';
import '../stats.dart';

class StatsView extends ConsumerWidget with ExceptionHandlingMixin {
  const StatsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(statsNotifierProvider);

    return const Center(child: Text('StatsView'));
  }
}
