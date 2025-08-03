import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SharedTemplatesPage extends ConsumerStatefulWidget {
  const SharedTemplatesPage({super.key, required String speciality});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SharedTemplatesPageState();
}

class _SharedTemplatesPageState extends ConsumerState<SharedTemplatesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shared Templates'),
      ),
      body: Center(
        child: Text('No shared templates available.'),
      ),
    );
  }
}
