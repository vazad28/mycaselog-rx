import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger_client/logger_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/app_vars.dart';
import '../../core/providers/providers.dart';
import '../routes/routes.dart';
import '../views/page_not_found.dart';
import 'routes.dart';

part '../../generated/router/providers/app_router.g.dart';

/// A state provider holding the state for the visibility of the
/// bottom navigation bar
@Riverpod(keepAlive: true)
class MycaselogRouter extends _$MycaselogRouter with LoggerMixin {
  @override
  GoRouter build() {
    //ref.watch(authUserProvider);

    final router = GoRouter(
      navigatorKey: AppVars.appRootNavigatorKey,
      initialLocation: CasesRoute.path,
      routes: ref.read(routesProvider),
      errorPageBuilder: (context, GoRouterState state) => NoTransitionPage(
        child: PageNotFoundScreen(
          error: state.error.toString(),
        ),
      ),
      //refreshListenable: ref.watch(routerNotifierProvider),
      // redirect: (context, state) {
      //   final authStatus = ref.read(authStateProvider);

      //   if (authStatus == AuthStatus.authenticated) {
      //     if (state.matchedLocation == SigninPage.path) return CasesRoute.path;
      //     return null;
      //   }

      //   if (authStatus == AuthStatus.unboarded) return OnboardingPage.path;

      //   if (authStatus == AuthStatus.unauthenticated &&
      //       state.matchedLocation != SigninPage.path) {
      //     return SigninPage.path;
      //   }

      //   return null;
      // },
    );

    return router;
  }
}

final routerNotifierProvider = ChangeNotifierProvider<RouterNotifier>((ref) {
  return RouterNotifier(ref);
});

class RouterNotifier extends ChangeNotifier {
  RouterNotifier(this.ref) {
    ref.listen<AuthStatus>(
      authStateProvider,
      (_, __) => notifyListeners(),
    );
  }

  final Ref ref;
}
