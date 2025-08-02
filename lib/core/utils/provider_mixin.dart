import '../failure/app_failure.dart';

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
