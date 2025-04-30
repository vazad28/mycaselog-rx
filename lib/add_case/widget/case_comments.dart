import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CaseComments extends ConsumerStatefulWidget {
  const CaseComments({super.key, String? comments});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CaseCommentsState();
}

class _CaseCommentsState extends ConsumerState<CaseComments> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
