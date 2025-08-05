part of 'sign_in_buttons.dart';

class EmailSignInButton extends ConsumerWidget with SignInMixin {
  const EmailSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    final buttonColor = theme.colorScheme.onSurface.withAlpha(200);
    return TextButton(
      key: const Key('loginForm_emailLogin_appButton'),
      style: TextButton.styleFrom(
        foregroundColor: buttonColor,
        padding: const EdgeInsets.all(AppSpacing.lg),
      ),
      onPressed: () =>
          ref.watch(authFlowNotifierProvider.notifier).setEmailSignIn(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.emailOutline.svg(
            colorFilter: ColorFilter.mode(buttonColor, BlendMode.srcIn),
          ),
          const SizedBox(width: AppSpacing.lg),
          Text(S.of(context).continueWithEmail),
        ],
      ),
    );
  }
}
