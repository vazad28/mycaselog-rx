import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/providers/providers.dart';
import '../../signin.dart';
import 'email_auth_flow_routes.dart';

part './pages/email_register_page.dart';
part './pages/email_signin_page.dart';
part './pages/forgot_password_page.dart';
part './pages/verify_email_page.dart';

class EmailAuthFlowPage extends ConsumerWidget {
  const EmailAuthFlowPage({super.key});

  //static Page<void> page() => const MaterialPage<void>(child: EmailAuthFlowPage());

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final providers = [EmailAuthProvider()];
    final user = ref.read(authUserProvider);

    return TapOutsideUnfocus(
      child: MaterialApp(
        theme: ref.watch(currentThemeProvider(context)),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        initialRoute: user.isEmailVerified
            ? SigninRoutes.blankPage
            : SigninRoutes.verifyEmail,
        routes: {
          SigninRoutes.emailSignIn: (context) {
            return EmailSigninPage(providers: providers);
          },
          SigninRoutes.emailSignUp: (context) {
            return EmailRegisterPage(providers: providers);
          },
          SigninRoutes.verifyEmail: (context) {
            return VerifyEmailPage(
              firebaseAuthInstance: ref.read(firebaseAuthInstanceProvider),
            );
          },
          SigninRoutes.forgotPassword: (context) {
            return ForgotPasswordPage(providers: providers);
          },
          SigninRoutes.blankPage: (_) {
            return const Material(
              child: Center(child: Text('...')),
            );
          },
        },
      ),
    );
  }
}
