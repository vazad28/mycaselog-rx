import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/app_vars.dart';
import '../core/failure/logger.dart';
import '../core/providers/providers.dart';
import '../cases/view/cases_page.dart';
import '../media/view/media_page.dart';
import '../notes/notes.dart';
import '../onboarding/view/onboarding_page.dart';
import '../settings/view/settings_page.dart';
import '../signin/signin.dart';
import '../splash/not_found_page.dart';
import '../splash/splash_page.dart';
import '../stats/stats.dart';
import 'view/tab_shell_page.dart';

part 'app_router.gr.dart';
part 'tab_routes.dart';

const String replaceInRouteName = 'Page|Screen,Route';

@AutoRouterConfig(replaceInRouteName: replaceInRouteName)
class AppRouter extends RootStackRouter {
  AppRouter({required this.globalGuard, required this.homeGuard})
    : super(navigatorKey: AppVars.appRootNavigatorKey);

  final AuthStateRedirectGuard globalGuard;
  final HomeRouteAuthGuard homeGuard;

  @override
  List<AutoRouteGuard> get guards => [globalGuard];

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/', initial: true, page: SplashRoute.page),
    AutoRoute(path: '/onboarding', page: OnboardingRoute.page),
    AutoRoute(path: '/signin', page: SigninRoute.page),
    AutoRoute(path: '/not_found_page', page: NotFoundRoute.page),
    AutoRoute(
      path: '/home',
      guards: [homeGuard],
      page: TabsShellRoute.page,
      children: tabRoutes,
    ),
  ];
}

class AuthStateRedirectGuard extends AutoRouteGuard {
  AuthStateRedirectGuard(this.ref);
  final Ref ref;
  bool _navigating = false;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(authStateProvider);
    final currentRoute = router.current.name;

    if (_navigating) {
      resolver.next();
      return;
    }

    void navigateTo(PageRouteInfo destination) {
      _navigating = true;
      router.replaceAll([destination]).whenComplete(() {
        _navigating = false;
      });
    }

    switch (authState) {
      case AuthStatus.authenticated:
        if (currentRoute != TabsShellRoute.name) {
          navigateTo(const TabsShellRoute());
        } else {
          resolver.next();
        }

      case AuthStatus.unboarded:
        if (currentRoute != OnboardingRoute.name) {
          navigateTo(const OnboardingRoute());
        } else {
          resolver.next();
        }

      case AuthStatus.unauthenticated:
        if (currentRoute != SigninRoute.name) {
          navigateTo(const SigninRoute());
        } else {
          resolver.next();
        }
    }
  }
}

class HomeRouteAuthGuard extends AutoRouteGuard {
  HomeRouteAuthGuard(this.ref);
  final Ref ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(authStateProvider);

    if (authState == AuthStatus.authenticated) {
      resolver.next();
    } else {
      router.replaceAll([const SigninRoute()]);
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
