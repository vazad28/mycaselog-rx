import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:logger_client/logger_client.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/failure/app_failures.dart';
import '../../../core/widgets/button_async.dart';
import '../../auth_flow.dart';
import '../../provider/auth_form_group_provider.dart';
import '../../provider/signin_provider.dart';
import '../../widget/signin_fields.dart';
import 'forgot_password_view.dart';

class SignInView extends ConsumerWidget {
  const SignInView({required this.onSwitchToSignUp, super.key});

  final void Function() onSwitchToSignUp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthViewScaffold(
      title: 'Sign In',
      subtitle: 'Access your account to continue',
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
          const SizedBox(height: AppSpacing.lg),
          TextButton(
            onPressed: () {
              ref.watch(authFlowNotifierProvider.notifier).setSocialSignIn();
            },
            style: TextButton.styleFrom(
              foregroundColor: context.colorScheme.onSurface.withAlpha(150),
            ),
            child: Text(S.of(context).goBack),
          ),
        ],
      ),
    );
  }
}

class _SignInForm extends ConsumerWidget with LoggerMixin {
  const _SignInForm();

  Future<void> _onSubmit(WidgetRef ref, FormGroup form) async {
    try {
      if (form.valid) {
        final email = form.control(AuthFormProp.email.name).value.toString();
        final password =
            form.control(AuthFormProp.password.name).value.toString();
        await ref
            .watch(signInNotifierProvider.notifier)
            .onSignInWithEmailSubmitted(email: email, password: password);
      } else {
        form.markAllAsTouched();
      }
    } on Exception catch (e, st) {
      e.toAppFailure(stackTrace: st).showSnackBar();
      rethrow; // Ensure ButtonAsyncNotifier can set state to `error`
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = buildAuthFormGroup(
      ref,
      [AuthFormProp.email, AuthFormProp.password],
    );

    return ReactiveForm(
      formGroup: form,
      child: Column(
        spacing: AppSpacing.md,
        children: [
          EmailField(controlName: AuthFormProp.email.name),
          PasswordField(controlName: AuthFormProp.password.name),
          AsyncActionButton(
            id: '__auth_flow_sign_in_button__',
            onPressed: () async => _onSubmit(ref, form),
            builder: (context, onTap, isLoading) {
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
