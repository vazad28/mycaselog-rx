import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../templates.dart';

class TemplatesView extends ConsumerWidget {
  const TemplatesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templatesAsync = ref.watch(templatesNotifierProvider);

    return const Center(child: Text('TemplatesView'));
  }
}
