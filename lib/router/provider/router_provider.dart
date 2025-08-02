import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app_router.dart';
import '../helper/guards.dart';

part '../../generated/router/provider/router_provider.g.dart';

/// Important to keep alive else a new instance of the observer is creared
/// and the didPop will not be called on route aware pages
@Riverpod(keepAlive: true)
AutoRouteObserver autoRoutesObserver(Ref ref) {
  return AutoRouteObserver();
}

@Riverpod(keepAlive: true)
AppRouter mycaselogRouter(Ref ref) {
  return AppRouter(
    authGuard: AuthStateRedirectGuard(ref),
    homeGuard: HomeRouteAuthGuard(ref),
  );
}
