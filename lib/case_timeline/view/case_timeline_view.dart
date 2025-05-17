import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../case_timeline.dart';

class CaseTimelineView extends ConsumerWidget {
  const CaseTimelineView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Center(child: Text('CaseTimelineView'));
  }
}
