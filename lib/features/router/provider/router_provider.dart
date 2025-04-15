import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app_router.dart';

part '../../../generated/features/router/provider/router_provider.g.dart';

@Riverpod(keepAlive: true)
AppRouter mycaselogRouter(Ref ref) {
  return AppRouter(
    globalGuard: AuthStateRedirectGuard(ref),
    homeGuard: HomeRouteAuthGuard(ref),
  );
}
