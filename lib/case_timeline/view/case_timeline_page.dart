import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../case_timeline.dart';

class CaseTimelinePage extends ConsumerWidget {

  const CaseTimelinePage({required this.caseID, super.key});
  final String caseID;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(caseTimelineNotifierProvider(caseID).notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CaseTimelineScreen'),
      ),
      body: const CaseTimelineView(),
    );
  }
}
