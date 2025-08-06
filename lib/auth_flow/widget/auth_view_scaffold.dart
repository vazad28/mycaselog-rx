// views/components/auth_scaffold.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/failure/app_failure_extension.dart';
import '../provider/signin_provider.dart';

class AuthViewScaffold extends ConsumerWidget {
  const AuthViewScaffold({
    required this.title,
    required this.subtitle,
    required this.form,
    super.key,
    this.footer,
  });

  final String title;
  final String subtitle;
  final Widget form;
  final Widget? footer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppLogo(),
        const SizedBox(height: 32),
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center),
        const SizedBox(height: 24),
        const AuthFailureWidget(),
        form,
        const SizedBox(height: 32),
        if (footer != null) ...[
          footer!,
        ],
      ],
    );

    final boxedContent = ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxlg),
          child: content,
        ),);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(child: boxedContent),
        ),
      ),
    );
  }
}

class AuthFailureWidget extends ConsumerWidget {
  const AuthFailureWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signinState = ref.watch(signInNotifierProvider);

    if (signinState.isFailure) {
      return Text(
        signinState.failure.toAppFailure().message,
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colorScheme.error,
        ),
      ).paddingOnly(bottom: AppSpacing.md);
    } else {
      return const Text('');
    }
  }
}
