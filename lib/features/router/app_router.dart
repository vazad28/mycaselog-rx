import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/exceptions/logger.dart';
import '../../core/providers/providers.dart';
import '../cases/view/cases_page.dart';
import '../media/view/media_page.dart';
import '../onboarding/view/onboarding_page.dart';
import '../settings/view/settings_page.dart';
import '../signin/signin.dart';
import '../splash/not_found_page.dart';
import '../splash/splash_page.dart';
import 'view/tab_shell_page.dart';

part 'app_router.gr.dart';
part 'routers/cases_router.dart';
part 'routers/media_router.dart';
part 'routers/settings_router.dart';

const String replaceInRouteName = 'Page|Screen,Route';

@AutoRouterConfig(replaceInRouteName: replaceInRouteName)
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  final List<AutoRoute> routes = [
    AutoRoute(
      path: '/',
      page: TabsShellRoute.page,
      initial: true,
      children: [
        casesRoute, // Imported from cases_routes.dart
        mediaRoute, // Imported from media_routes.dart
        settingsRoute, // Imported from settings_routes.dart
      ],
    ),
  ];
}

class AuthRouter extends RootStackRouter {
  AuthRouter({required this.authGuard});

  final AuthGuard authGuard;

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> routes = [
    AutoRoute(path: '/', initial: true, page: SplashRoute.page),
    AutoRoute(path: '/onboarding', page: OnboardingRoute.page),
    AutoRoute(path: '/signin', page: SigninRoute.page),
    AutoRoute(path: '/not_found_page', page: NotFoundRoute.page),
  ];

  @override
  List<AutoRouteGuard> get guards => [authGuard];
}

class AuthGuard implements AutoRouteGuard {
  AuthGuard(Ref ref) : _ref = ref;

  final Ref _ref;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    final authFlowState = _ref.read(authFlowProvider);

    if (authFlowState == AuthFlowState.authenticated) {
      resolver.next(); // allow navigation
    } else {
      resolver.next(false); // stop current resolution

      final target = switch (authFlowState) {
        AuthFlowState.unauthenticated => const SigninRoute(),
        AuthFlowState.unboarded => const OnboardingRoute(),
        _ => const NotFoundRoute(),
      };

      if (resolver.route.name != target.routeName) {
        await resolver.redirectUntil(target, replace: true);
      }
    }
  }
}

class AppRouterObserver extends AutoRouterObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    logger.i('New route pushed: ${route.settings.name}');
  }

  // only override to observer tab routes
  @override
  void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
    logger.i('Tab route visited: ${route.name}');
  }

  @override
  void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
    logger.i('Tab route re-visited: ${route.name}');
  }
}
