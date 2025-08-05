// views/components/auth_scaffold.dart
import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

class AuthViewScaffold extends StatelessWidget {
  const AuthViewScaffold({
    required this.title,
    required this.subtitle,
    required this.form,
    super.key,
    this.error,
    this.footer,
  });

  final String title;
  final String subtitle;
  final Widget? error;
  final Widget form;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppLogo(),
        const SizedBox(height: 32),
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center),
        const SizedBox(height: 24),
        if (error != null) ...[
          error!,
          const SizedBox(height: 16),
        ],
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
        ));

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(child: boxedContent),
        ),
      ),
    );
  }
}
