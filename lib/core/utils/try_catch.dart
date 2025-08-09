import 'package:utils_package/utils_package.dart';

import '../failure/app_failures.dart';

Future<Result<T>> tryResult<T>(
  Future<T> Function() op, {
  String? fallbackMessage,
}) async {
  try {
    final result = await op();
    return Success(result);
  } on Exception catch (e, st) {
    return FailureResult(e.toAppFailure(stackTrace: st));
  }
}
