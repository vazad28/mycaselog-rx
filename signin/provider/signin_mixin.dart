part of './signin_provider.dart';

mixin SignInMixin {
  SignInState signInState(WidgetRef ref) => ref.watch(signInNotifierProvider);

  void signInWithApple(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInAppleSubmitted());

  void signInWithGoogle(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInGoogleSubmitted());

  void signInWithFacebook(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInFacebookSubmitted());

  void signInWithWithEmail(WidgetRef ref) => ref
      .watch(signInNotifierProvider.notifier)
      .on(const SignInWithEmailSubmitted());
}
