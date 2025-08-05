import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:logger_client/logger_client.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/widgets/button_async.dart';
import '../../auth_flow.dart';
import '../../provider/auth_form_group_provider.dart';
import '../../provider/signin_provider.dart';
import 'forgot_password_view.dart';

class SignInView extends ConsumerWidget with SignInMixin {
  const SignInView({required this.onSwitchToSignUp, super.key});

  final void Function() onSwitchToSignUp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthViewScaffold(
      title: 'Sign In',
      subtitle: 'Access your account to continue',
      error: null, // Add error widget if needed
      form: const _SignInForm(),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: onSwitchToSignUp,
            child: const Text("Don't have an account? Sign Up"),
          ),
          TextButton(
            onPressed: () {
              context.openAnimationModal<void>(const ForgotPasswordView());
            },
            child: const Text('Forgot password?'),
          ),
          TextButton(
            onPressed: () {
              ref.watch(authFlowNotifierProvider.notifier).setSocialSignIn();
            },
            child: const Text('User Social sign in options'),
          ),
        ],
      ),
    );
  }
}

class _SignInForm extends ConsumerWidget with LoggerMixin, SignInMixin {
  const _SignInForm();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(authFormGroupProvider);

    return ReactiveForm(
      formGroup: form,
      child: Column(
        spacing: AppSpacing.md,
        children: [
          ReactiveTextField<String>(
            formControlName: AuthFormProps.email.name,
            decoration:
                AuthFormProps.email.inputDecor(context, showSuffix: true),
            readOnly: true,
          ),
          ReactiveTextField<String>(
            formControlName: AuthFormProps.password.name,
            decoration:
                AuthFormProps.password.inputDecor(context, showSuffix: true),
            readOnly: true,
          ),
          AsyncActionButton(
            id: '__auth_flow_sign_in_button__',
            onPressed: () async => signInWithEmailPassword(ref),
            builder: (context, onTap, isLoading) {
              logger.info('is loading $isLoading');
              return ElevatedButton.icon(
                icon: isLoading ? const Spinner() : const Icon(Icons.login),
                onPressed: onTap,
                label: Text(isLoading ? '...' : S.of(context).signIn),
              );
            },
          ),
        ],
      ),
    );
  }
}
