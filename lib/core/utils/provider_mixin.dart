import '../failure/app_failure.dart';

mixin ProviderMixin {
  Future<void> callAsyncFunction(
    Future<void> Function() action, {
    void Function(AppFailure e)? onAppFailure,
  }) async {
    try {
      await action();
    } on AppFailure catch (e) {
      onAppFailure?.call(e);
    } on Exception catch (e, st) {
      e.log(stackTrace: st);
    }
  }
}
