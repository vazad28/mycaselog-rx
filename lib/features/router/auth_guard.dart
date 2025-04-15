// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/foundation.dart'; // Import for ChangeNotifier
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../core/providers/providers.dart';
// import '../router/app_router.dart';

// class AuthGuard extends ChangeNotifier implements AutoRouteGuard {
//   // Extend ChangeNotifier
//   AuthGuard(Ref ref) : _ref = ref {
//     _ref.listen(authFlowProvider, (_, next) {
//       if (kDebugMode) {
//         print('AuthGuard - authFlowProvider changed, notifying listeners.');
//       }
//       notifyListeners(); // Notify auto_route to re-evaluate
//     });
//   }

//   final Ref _ref;

//   @override
//   Future<void> onNavigation(
//     NavigationResolver resolver,
//     StackRouter router,
//   ) async {
//     final authFlowState = _ref.read(authFlowProvider);
//     final routeName = resolver.route.name;
//     final routePath = resolver.route.path;

//     debugPrint(
//       'AuthGuard - AuthFlowState: $authFlowState, Route Name: $routeName, Route Path: $routePath',
//     );

//     if (authFlowState == AuthFlowState.authenticated) {
//       final isInHome =
//           routeName == TabsShellRoute.name || routePath.startsWith('/home');
//       if (!isInHome) {
//         debugPrint('AuthGuard - Redirecting to TabsShellRoute.');
//         await resolver.redirectUntil(const TabsShellRoute(), replace: true);
//       } else {
//         debugPrint('AuthGuard - Already in /home or a child, allowing.');
//         resolver.next();
//       }
//     } else {
//       final target = switch (authFlowState) {
//         AuthFlowState.unauthenticated => const SigninRoute(),
//         AuthFlowState.unboarded => const OnboardingRoute(),
//         _ => const NotFoundRoute(),
//       };

//       if (routeName != target.routeName) {
//         debugPrint('AuthGuard - Redirecting to $target.');
//         await resolver.redirectUntil(target, replace: true);
//       } else {
//         debugPrint('AuthGuard - Already at $target, allowing.');
//         resolver.next();
//       }
//     }
//   }

//   void onDispose(Ref ref) {
//     // No need to manually dispose ChangeNotifierProvider, Riverpod handles it
//     if (kDebugMode) {
//       print('AuthGuard - disposed');
//     }
//     super.dispose();
//   }
// }
