import 'package:utils_package/utils_package.dart';

import '../failure/app_failures.dart';

mixin ProviderMixin {
  Future<void> guardedFuture(
    Future action, {
    void Function(AppFailure e)? onAppFailure,
  }) async {
    try {
      await action;
    } on AppFailure catch (e) {
      onAppFailure?.call(e);
    } on Exception catch (e, st) {
      e.toAppFailure(stackTrace: st).log();
    }
  }
}
