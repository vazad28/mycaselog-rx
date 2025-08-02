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
  StateOf<SignIn> build() {
    return const StateOf<SignIn>.init();
  }

  Future<void> signinWithGoogle() async {
    state = const StateOf<SignIn>.loading();
    try {
      await ref.watch(authServiceProvider).signInWithGoogle();
    } on AuthFailure catch (e, st) {
      state = StateOf<SignIn>.failure(e);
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
