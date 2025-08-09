// views/sign_in_view.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:logger_client/logger_client.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/failure/app_failures.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/button_async.dart';
import '../../auth_flow.dart';
import '../../provider/auth_form_group_provider.dart';
import '../../provider/signin_provider.dart';
import '../../widget/signin_fields.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScaffold(
      title: 'Forgot Password',
      subtitle: 'Access your account to continue',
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

class _ForgotPasswordForm extends ConsumerWidget with LoggerMixin {
  const _ForgotPasswordForm();

  Future<void> _onSubmit(WidgetRef ref, FormGroup form) async {
    try {
      if (form.valid) {
        final email = form.control(AuthFormProp.email.name).value.toString();
        await ref
            .watch(signInNotifierProvider.notifier)
            .onForgotPasswordSubmitted(email);

        await ref
            .watch(dialogServiceProvider)
            .showInfoDialog('Email to reset password sent');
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
    final form = buildAuthFormGroup(ref, [AuthFormProp.email]);

    return ReactiveForm(
      formGroup: form,
      child: Column(
        spacing: AppSpacing.md,
        children: [
          EmailField(controlName: AuthFormProp.email.name),
          AsyncActionButton(
            id: '__auth_flow_forgot_password_button__',
            onPressed: () async => _onSubmit(ref, form),
            builder: (context, onTap, isLoading) {
              logger.info('is loading $isLoading');
              return ElevatedButton.icon(
                icon: isLoading ? const Spinner() : const Icon(Icons.done),
                onPressed: onTap,
                label: Text(isLoading ? '...' : S.of(context).submit),
              );
            },
          ),
        ],
      ),
    );
  }
}
