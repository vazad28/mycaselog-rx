// views/sign_in_view.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';
import '../../auth_flow.dart';
import '../../provider/signin_provider.dart';

class VerifyEmailView extends StatelessWidget {
  const VerifyEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScaffold(
      title: 'Verify Email',
      subtitle: 'click to verify your email',
      form: const _VerifyEmailForm(),
      footer: TextButton(
        onPressed: () {
          // Navigate to VerifyEmail
        },
        child: const Text("Don't have an account? Sign Up"),
      ),
    );
  }
}

class _VerifyEmailForm extends ConsumerWidget {
  const _VerifyEmailForm();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(emailVerificationControllerProvider.notifier);
    final status = ref.watch(emailVerificationControllerProvider);
    final cooldown = controller.cooldown;

    if (status == EmailVerificationStatus.verified) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Redirect to home or success screen
        ref
            .watch(dialogServiceProvider)
            .showInfoDialog('Email verification completed')
            .then<void>((_) {
          if (context.mounted) Navigator.of(context).pop();
        });
      });
    }

    return Column(
      children: [
        if (status == EmailVerificationStatus.sent)
          const Text(
            'Verification email sent. Please check your inbox.',
            style: TextStyle(color: Colors.green),
          ),
        if (status == EmailVerificationStatus.error)
          const Text(
            'Failed to send verification email.',
            style: TextStyle(color: Colors.red),
          ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: cooldown > 0 ? null : controller.sendVerificationEmail,
          child: cooldown > 0
              ? Text('Resend in $cooldown s')
              : const Text('Send Verification Email'),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: controller.refreshVerificationStatus,
          icon: const Icon(Icons.refresh),
          label: const Text("I've Verified My Email"),
        ),
      ],
    );
  }
}
