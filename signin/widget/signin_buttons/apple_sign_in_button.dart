part of './sign_in_buttons.dart';

class AppleSignInButton extends ConsumerWidget with SignInMixin {
  const AppleSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signInStatus = signInState(ref);

    return FilledButton(
      key: const Key('loginForm_appleLogin_appButton'),
      style: FilledButton.styleFrom(
        backgroundColor: Colors.black,
        padding: const EdgeInsets.all(AppSpacing.lg),
      ),
      onPressed: () => signInStatus.isLoading ? null : signInWithApple(ref),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.apple.svg(),
          const SizedBox(width: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: Assets.images.continueWithApple.svg(),
          ),
        ],
      ),
    );
  }
}
