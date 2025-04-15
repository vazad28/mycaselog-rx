import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../../core/exceptions/exceptions.dart';
import '../../../core/providers/providers.dart';

part '../../../generated/features/signin/provider/signin_provider.g.dart';

class SignIn {}

@riverpod
class SigninNotifier extends _$SigninNotifier with ExceptionHandlingMixin {
  @override
  StateOf<SignIn> build() {
    return const StateOf<SignIn>.init();
  }

  Future<void> signinWithGoogle() async {
    state = const StateOf<SignIn>.loading();
    try {
      await ref.watch(authServiceProvider).signInWithGoogle();
    } on Exception catch (e, st) {
      state = StateOf<SignIn>.failure(e);
      e.logException(st);
    }
  }

  Future<void> signinWithFacebook() {
    throw UnimplementedError();
  }

  Future<void> signinWithTwitter() {
    throw UnimplementedError();
  }
}
