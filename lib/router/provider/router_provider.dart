import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app_router.dart';
import '../helper/guards.dart';

part '../../generated/router/provider/router_provider.g.dart';

@Riverpod(keepAlive: true)
AppRouter mycaselogRouter(Ref ref) {
  return AppRouter(
    authGuard: AuthStateRedirectGuard(ref),
    homeGuard: HomeRouteAuthGuard(ref),
  );
}
