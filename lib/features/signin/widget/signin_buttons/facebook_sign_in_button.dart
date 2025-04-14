import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../provider/signin_provider.dart';
import '../../provider/signin_state.dart';

class FacebookSignInButton extends ConsumerWidget {
  const FacebookSignInButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signInStatus = ref.watch(signinNotifierProvider);

    return FilledButton(
      key: const Key('loginForm_facebookLogin_appButton'),
      style: FilledButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: const EdgeInsets.all(AppSpacing.lg),
      ),
      onPressed:
          () =>
              signInStatus.isLoading
                  ? null
                  : ref
                      .watch(signinNotifierProvider.notifier)
                      .signinWithFacebook(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.facebook.svg(),
          const SizedBox(width: AppSpacing.lg),
          Assets.images.continueWithFacebook.svg(),
        ],
      ),
    );
  }
}
