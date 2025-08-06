part of 'sign_in_buttons.dart';

class FacebookSignInButton extends ConsumerWidget {
  const FacebookSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signInStatus = ref.watch(signInNotifierProvider);

    return FilledButton(
      key: const Key('loginForm_facebookLogin_appButton'),
      style: FilledButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: const EdgeInsets.all(AppSpacing.lg),
      ),
      onPressed: () => signInStatus.isLoading
          ? null
          : ref
              .watch(signInNotifierProvider.notifier)
              .onSignInFacebookSubmitted(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.facebook.svg(),
          const SizedBox(width: AppSpacing.lg),
          Assets.images.continueWithFacebook.svg(),
        ],
      ),
    );
  }
}
