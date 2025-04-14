import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../cases.dart';

@RoutePage()
class CasesPage extends ConsumerWidget {
  const CasesPage({super.key});

  //static const page = CasesPage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(casesNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('CasesScreen')),
      body: const CasesView(),
    );
  }
}
