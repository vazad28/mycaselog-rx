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

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScaffold(
      title: 'Forgot Password',
      subtitle: 'Access your account to continue',
      error: null, // Add error widget if needed
      form: const _ForgotPasswordForm(),
      footer: TextButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: Text(S.of(context).cancel),
      ),
    );
  }
}

class _ForgotPasswordForm extends ConsumerWidget with LoggerMixin, SignInMixin {
  const _ForgotPasswordForm();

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
          AsyncActionButton(
            id: '__auth_flow_forgot_password_button__',
            onPressed: () async => forgotPassword(ref),
            builder: (context, onTap, isLoading) {
              logger.info('is loading $isLoading');
              return ElevatedButton.icon(
                icon: isLoading ? const Spinner() : const Icon(Icons.done),
                onPressed: onTap,
                label: Text(isLoading ? '...' : S.of(context).submit),
              );
            },
          )
        ],
      ),
    );
  }
}
