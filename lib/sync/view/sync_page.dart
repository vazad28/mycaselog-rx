import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_mixins.dart';
import '../sync.dart';

@RoutePage()
class SyncPage extends ConsumerStatefulWidget {
  const SyncPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SyncPageState();
}

class _SyncPageState extends ConsumerState<SyncPage> with AppMixins {
  @override
  Widget build(BuildContext context) {
    final widget = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        Container(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          alignment: AlignmentDirectional.bottomCenter,
          child: Text(
            'Sync Data',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ),
        const Expanded(
          flex: 3,
          child: Center(
            child: SyncView(),
          ),
        ),
        Container(
          padding: const EdgeInsets.only(top: AppSpacing.xlg),
          alignment: AlignmentDirectional.topCenter,
          child: FabButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icons.close,
          ),
        ),
        const Spacer(),
      ],
    );

    return PopScope(
      canPop: false,
      child: Material(
        child: widget.paddingSymmetric(vertical: 8, horizontal: 16),
      ),
    );
  }
}
