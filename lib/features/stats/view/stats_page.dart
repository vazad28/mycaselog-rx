import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/exceptions/exception_handler_mixin.dart';
import '../stats.dart';

@RoutePage()
class StatsPage extends ConsumerWidget with ExceptionHandlingMixin {
  const StatsPage({super.key});

  static Page<void> page() => const MaterialPage<void>(child: StatsPage());

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(statsNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('StatsScreen')),
      body: const StatsView(),
    );
  }
}
