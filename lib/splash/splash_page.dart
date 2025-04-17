import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';

@RoutePage()
class SplashPage extends ConsumerWidget {
  const SplashPage({this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = Theme.of(context);
    return SizedBox.expand(
      child: Material(
        type: MaterialType.card,
        color: currentTheme.colorScheme.surface,
        child: Center(
          child: Text(
            S.of(context).appTitle.toUpperCase(),
            style: currentTheme.textTheme.titleMedium?.copyWith(
              color: currentTheme.colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );

    // return Scaffold(
    //   body: Stack(
    //     children: [
    //       const Center(child: AppLogo()),
    //       if (message != null)
    //         Positioned(
    //           bottom: AppSpacing.xlg,
    //           left: 0,
    //           right: 0,
    //           child: Text(message!, textAlign: TextAlign.center),
    //         ),
    //     ],
    //   ),
    // );
  }
}
