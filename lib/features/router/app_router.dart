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

part './router_observer.dart';
part 'app_router.gr.dart';
part 'routers/cases_router.dart';
part 'routers/media_router.dart';
part 'routers/settings_router.dart';

const String replaceInRouteName = 'Page|Screen,Route';

// Provide AppRouter with guard dependency injected from Riverpod
final appRouterProvider = Provider<AppRouter>((ref) {
  return AppRouter(
    globalGuard: AuthStateRedirectGuard(ref),
    homeGuard: HomeRouteAuthGuard(ref),
  );
});

@AutoRouterConfig(replaceInRouteName: replaceInRouteName)
class AppRouter extends RootStackRouter {
  AppRouter({required this.globalGuard, required this.homeGuard});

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
      children: [casesRoute, mediaRoute, settingsRoute],
    ),
  ];
}

class AuthStateRedirectGuard extends AutoRouteGuard {
  AuthStateRedirectGuard(this.ref);
  final Ref ref;
  bool _navigating = false;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(authFlowProvider);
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
      case AuthFlowState.authenticated:
        if (currentRoute != TabsShellRoute.name) {
          navigateTo(const TabsShellRoute());
        } else {
          resolver.next();
        }

      case AuthFlowState.unboarded:
        if (currentRoute != OnboardingRoute.name) {
          navigateTo(const OnboardingRoute());
        } else {
          resolver.next();
        }

      case AuthFlowState.unauthenticated:
        if (currentRoute != SigninRoute.name) {
          navigateTo(const SigninRoute());
        } else {
          resolver.next();
        }
    }
  }
}

class HomeRouteAuthGuard extends AutoRouteGuard {
  final Ref ref;

  HomeRouteAuthGuard(this.ref);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(authFlowProvider);

    if (authState == AuthFlowState.authenticated) {
      resolver.next();
    } else {
      router.replaceAll([const SigninRoute()]);
    }
  }
}
