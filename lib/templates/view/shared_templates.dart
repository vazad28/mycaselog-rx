import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SharedTemplatesPage extends ConsumerStatefulWidget {
  const SharedTemplatesPage({required this.speciality, super.key});

  final String speciality;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SharedTemplatesPageState();
}

class _SharedTemplatesPageState extends ConsumerState<SharedTemplatesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Templates'),
      ),
      body: const Center(
        child: Text('No shared templates available.'),
      ),
    );
  }
}
