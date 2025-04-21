import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/providers/providers.dart';

class CasesView extends ConsumerWidget {
  const CasesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final casesAsync = ref.watch(casesNotifierProvider);

    // child: TextButton(
    //   onPressed: () {
    //     ref.watch(authServiceProvider).signOut();
    //   },
    //   child: Text(S.of(context).signOut),
    // ),
    // );
    return Container();
  }
}
