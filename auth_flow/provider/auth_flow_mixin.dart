part of 'auth_flow_provider.dart';

mixin AuthFlowMixin {
  AuthFlowState signInState(WidgetRef ref) => ref.watch(authFlowProvider);

  void signInWithApple(WidgetRef ref) =>
      ref.watch(authFlowProvider.notifier).on(const AuthFlowAppleSubmitted());

  void signInWithGoogle(WidgetRef ref) =>
      ref.watch(authFlowProvider.notifier).on(const AuthFlowGoogleSubmitted());

  void signInWithFacebook(WidgetRef ref) => ref
      .watch(authFlowProvider.notifier)
      .on(const AuthFlowFacebookSubmitted());

  void signInWithWithEmail(WidgetRef ref) => ref
      .watch(authFlowProvider.notifier)
      .on(const AuthFlowWithEmailSubmitted());
}
