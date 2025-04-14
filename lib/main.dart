import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/exceptions/logger.dart';
import 'core/providers/providers.dart';
import 'features/main/bootstrap.dart';
import 'features/main/mycaselog_app.dart';
import 'features/main/mycaselog_auth_app.dart';
import 'firebase_options.dart';

void main() {
  runZonedGuarded(
    () async {
      // ignore: unused_local_variable
      final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

      LoggerInitializer.setupLogger();

      // * Initialize Firebase
      final app = await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      final firebaseAuthInstance = FirebaseAuth.instanceFor(app: app);

      /// Specifies the style to use for overlays like status bar
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
      );

      final providerContainer = await bootstrap(firebaseAuthInstance);

      runApp(
        UncontrolledProviderScope(
          container: providerContainer,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: AppStartupWidget(
              onAuthenticated: (context) => const MycaselogApp(),
              needsAuthentication: (context) => const MycaselogAuthApp(),
            ),
          ),
        ),
      );
    },
    (error, st) {
      logger.e(error.toString());
    },
  );
}

/// Widget class to manage asynchronous app initialization
class AppStartupWidget extends ConsumerWidget {
  const AppStartupWidget({
    required this.onAuthenticated,
    required this.needsAuthentication,
    super.key,
  });

  final WidgetBuilder onAuthenticated;
  final WidgetBuilder needsAuthentication;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authUserState = ref.watch(authFlowProvider);

    return authUserState == AuthFlowState.authenticated
        ? onAuthenticated(context)
        : needsAuthentication(context);
  }
}
