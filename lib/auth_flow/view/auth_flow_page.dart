import 'package:flow_builder/flow_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../onboarding/view/onboarding_page.dart';
import '../../router/utils/route_animations.dart';
import '../../splash/splash_page.dart';
import '../provider/auth_flow_provider.dart';
import 'email_sign_in_page.dart';
import 'email_signin_views/verify_email_view.dart';
import 'social_signin_page.dart';

class AuthFlowPage extends ConsumerWidget {
  const AuthFlowPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authFlowState = ref.watch(authFlowNotifierProvider);

    print(authFlowState);

    return FlowBuilder<AuthFlowState>(
      state: authFlowState,
      onGeneratePages: onGenerateAuthPages,
    );
  }
}

List<Page> onGenerateAuthPages(AuthFlowState state, List<Page> pages) {
  return switch (state) {
    AuthFlowStateInitial() => [
        SharedAxisTransitionPage(
          key: const ValueKey('__AuthFlowPage_InitialPage_route_key__'),
          child: const SplashPage(),
        ),
      ],
    AuthFlowStateEmailSignIn() => [
        FadeThroughTransitionPage(
          key: const ValueKey('__AuthFlowPage_EmailSignInPage_route_key__'),
          child: const EmailSignInPage(),
        ),
      ],
    AuthFlowStateVerifyEmail() => [
        SharedAxisTransitionPage(
          key: const ValueKey('__AuthFlowPage_VerifyEmailPage_route_key__'),
          child: const VerifyEmailView(),
        ),
      ],
    AuthFlowStateOnboarding() => [
        SharedAxisTransitionPage(
          key: const ValueKey('__AuthFlowPage_OnboardingPage_route_key__'),
          child: const OnboardingPage(),
        ),
      ],
    AuthFlowStateSocialSignIn() => [
        FadeThroughTransitionPage(
          key: const ValueKey('__AuthFlowPage_SocialSignInPage_route_key__'),
          child: const SocialSigninPage(),
        ),
      ],
  };
}
