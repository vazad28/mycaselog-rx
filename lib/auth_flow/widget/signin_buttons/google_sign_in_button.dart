part of 'sign_in_buttons.dart';

class GoogleSignInButton extends ConsumerWidget {
  const GoogleSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final signInStatus = ref.watch(signInNotifierProvider);

    return FilledButton(
      key: const Key('loginForm_googleLogin_appButton'),
      onPressed: () => signInStatus.isLoading
          ? null
          : ref
              .watch(signInNotifierProvider.notifier)
              .onSignInGoogleSubmitted(),
      style: FilledButton.styleFrom(
        backgroundColor: Colors.white,
        padding: const EdgeInsets.all(AppSpacing.lg),
        side: BorderSide(color: theme.colorScheme.onSurface),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (signInStatus.isLoading)
            const Spinner(color: Colors.black)
          else
            Assets.icons.google.svg(),
          const SizedBox(width: AppSpacing.lg),
          Assets.images.continueWithGoogle.svg(),
        ],
      ),
    );
  }
}
