import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'email_signin_views/sign_in_view.dart';
import 'email_signin_views/sign_up_view.dart';

enum AuthPageType { signIn, signUp }

class EmailSignInPage extends ConsumerStatefulWidget {
  const EmailSignInPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EmailSignInPageState();
}

class _EmailSignInPageState extends ConsumerState<EmailSignInPage> {
  AuthPageType _page = AuthPageType.signIn;

  void _switchPage(AuthPageType page) {
    if (_page != page) {
      setState(() => _page = page);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageTransitionSwitcher(
        duration: const Duration(milliseconds: 400),
        reverse: _page == AuthPageType.signIn,
        transitionBuilder: (
          Widget child,
          Animation<double> primaryAnimation,
          Animation<double> secondaryAnimation,
        ) {
          return SharedAxisTransition(
            animation: primaryAnimation,
            secondaryAnimation: secondaryAnimation,
            transitionType: SharedAxisTransitionType.horizontal, // or vertical
            child: child,
          );
        },
        child: _page == AuthPageType.signIn
            ? SignInView(
                key: const ValueKey('__EmailSignInPage-sign-in__'),
                onSwitchToSignUp: () => _switchPage(AuthPageType.signUp),
              )
            : SignUpView(
                key: const ValueKey('__EmailSignInPage-sign-up__'),
                onSwitchToSignIn: () => _switchPage(AuthPageType.signIn),
              ),
      ),
    );
  }
}
