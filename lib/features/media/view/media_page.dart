import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../media.dart';

@RoutePage()
class MediaPage extends ConsumerWidget {
  const MediaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(mediaNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('MediaScreen')),
      body: const MediaView(),
    );
  }
}
