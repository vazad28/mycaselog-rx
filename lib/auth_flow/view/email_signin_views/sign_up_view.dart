// views/sign_in_view.dart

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

class SignUpView extends StatelessWidget {
  const SignUpView({required this.onSwitchToSignIn, super.key});

  final void Function() onSwitchToSignIn;

  @override
  Widget build(BuildContext context) {
    return AuthViewScaffold(
      title: S.of(context).signUp,
      subtitle: 'Create an account',
      error: null, // Add error widget if needed
      form: const _SignUpForm(),
      footer: TextButton(
        onPressed: onSwitchToSignIn,
        child: const Text('Have an account? Sign In'),
      ),
    );
  }
}

class _SignUpForm extends ConsumerWidget with LoggerMixin, SignInMixin {
  const _SignUpForm();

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
            id: '__auth_flow_sign_up_button__',
            onPressed: () async => signInWithEmailPassword(ref),
            builder: (context, onTap, isLoading) {
              logger.info('is loading $isLoading');
              return ElevatedButton.icon(
                icon: isLoading ? const Spinner() : const Icon(Icons.login),
                onPressed: onTap,
                label: Text(isLoading ? '...' : S.of(context).signUp),
              );
            },
          )
        ],
      ),
    );
  }
}
