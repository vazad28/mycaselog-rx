import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/exceptions/exceptions.dart';
import '../../../core/providers/providers.dart';
import 'signin_state.dart';

part '../../../generated/features/signin/provider/signin_provider.g.dart';

@riverpod
class SigninNotifier extends _$SigninNotifier with ExceptionHandlingMixin {
  @override
  SigninState build() {
    return const SigninStateInitial();
  }

  Future<void> signinWithGoogle() async {
    state = const SigninStateLoading();
    try {
      await ref.watch(authServiceProvider).signInWithGoogle();
    } on Exception catch (e, st) {
      state = SigninStateFailure(e);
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
