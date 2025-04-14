import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';

import '../../../core/providers/providers.dart';
import '../cases.dart';

class CasesView extends ConsumerWidget {
  const CasesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final casesAsync = ref.watch(casesNotifierProvider);

    return Center(
      child: TextButton(
        onPressed: () {
          ref.watch(authServiceProvider).signOut();
        },
        child: Text(S.of(context).signOut),
      ),
    );

    //return const Center(child: Text('CasesView'));
  }
}
