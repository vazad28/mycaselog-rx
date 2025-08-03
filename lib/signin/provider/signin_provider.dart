import 'package:auth_package/auth_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';

part '../../generated/signin/provider/signin_provider.g.dart';

class SignIn {}

@riverpod
class SigninNotifier extends _$SigninNotifier {
  @override
  AsyncState<SignIn> build() {
    return const AsyncStateInit<SignIn>();
  }

  Future<void> signinWithGoogle() async {
    state = const AsyncStateLoading<SignIn>();
    try {
      await ref.watch(authServiceProvider).signInWithGoogle();
    } on AuthFailure catch (e, st) {
      state = AsyncStateFailure<SignIn>(e);
      e.toAppFailure(stackTrace: st).showSnackBar();
    }
  }

  Future<void> signinWithFacebook() {
    throw UnimplementedError();
  }

  Future<void> signinWithTwitter() {
    throw UnimplementedError();
  }
}
