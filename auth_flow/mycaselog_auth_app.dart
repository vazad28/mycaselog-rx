import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../core/providers/providers.dart';
import '../splash/splash_page.dart';
import 'provider/auth_flow_routes.dart';
import 'view/signin_views.dart';

class MycaselogAuthApp extends ConsumerWidget {
  const MycaselogAuthApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final providers = [EmailAuthProvider()];
    final user = ref.read(authUserProvider);

    final authApp = MaterialApp(
      theme: ref.watch(currentThemeProvider(context)),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      initialRoute: user.isAnonymous
          ? AuthFlowRoutes.socialSignIn
          : user.isEmailVerified
              ? AuthFlowRoutes.blankPage
              : AuthFlowRoutes.verifyEmail,
      routes: {
        AuthFlowRoutes.splash: (context) {
          return const SplashPage();
        },
        AuthFlowRoutes.socialSignIn: (context) {
          return const SocialSigninPage();
        },
        AuthFlowRoutes.emailSignIn: (context) {
          return EmailSigninPage(providers: providers);
        },
        AuthFlowRoutes.emailSignUp: (context) {
          return EmailRegisterPage(providers: providers);
        },
        AuthFlowRoutes.verifyEmail: (context) {
          return VerifyEmailPage(
            firebaseAuthInstance: ref.read(firebaseAuthInstanceProvider),
          );
        },
        AuthFlowRoutes.forgotPassword: (context) {
          return ForgotPasswordPage(providers: providers);
        },
        AuthFlowRoutes.blankPage: (_) {
          return const Material(
            child: Center(child: Text('...')),
          );
        },
      },
    );

    return PopScope(
      onPopInvokedWithResult: (bool didPop, result) => {},
      child: TapOutsideUnfocus(child: authApp),
    );
  }
}
