import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/providers.dart';
import '../app_router.gr.dart';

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
          //print('navigating to TabsShellRoute');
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
