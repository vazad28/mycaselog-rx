import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:logger_client/logger_client.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/button_async.dart';

//part '../../generated/user_profile/widget/signout_button.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Signout loading spinner provider
/// ////////////////////////////////////////////////////////////////////
// @riverpod
// class SignOutButtonNotifier extends _$SignOutButtonNotifier {
//   @override
//   bool build() => false;
//   bool update({required bool value}) => state = value;
// }

class SignOutButton extends ConsumerWidget with LoggerMixin {
  const SignOutButton({super.key});

  Future<void> _signOut(WidgetRef ref) async {
    try {
      await Future<void>.delayed(const Duration(milliseconds: 3000));

      // Do actual signout actions here:
      await ref.watch(authServiceProvider).signOut();
    } on Exception catch (e, st) {
      e.toAppFailure(st).showSnackBar();
      rethrow; // Ensure ButtonAsyncNotifier can set state to `error`
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncActionButton(
      id: 'signOutBtn',
      onPressed: () async => _signOut(ref),
      builder: (context, onTap, isLoading) {
        logger.info('is loading $isLoading');
        return TextButton.icon(
          icon: isLoading ? const Spinner() : const Icon(Icons.logout),
          onPressed: onTap,
          label: Text(isLoading ? '...' : S.of(context).signOut),
        );
      },
    );
  }
}
// class SignOutButton extends ConsumerStatefulWidget {
//   const SignOutButton({
//     super.key,
//   });

//   @override
//   ConsumerState<ConsumerStatefulWidget> createState() => _SignOutButtonState();
// }

// class _SignOutButtonState extends ConsumerState<SignOutButton> {
//   @override
//   Widget build(BuildContext context) {
//     final loading = ref.watch(signOutButtonNotifierProvider);

//     return TextButton.icon(
//       icon: loading ? const Spinner() : const Icon(Icons.logout),
//       onPressed: _signOut,
//       label: Text(loading ? '' : S.of(context).signOut),
//     );
//   }

//   void _signOut() {
//     try {
//       ref.watch(signOutButtonNotifierProvider.notifier).update(value: true);

//       Future<void>.delayed(Durations.extralong4).then((_) {
//         ref.watch(signOutButtonNotifierProvider.notifier).update(value: false);
//         //ref.watch(authStateProvider.notifier).onLogoutRequested();
//       });
//     } on Exception catch (e, st) {
//       if (mounted) {
//         ref.watch(signOutButtonNotifierProvider.notifier).update(value: false);
//       }
//       e.toAppFailure(st).showSnackBar();
//     }
//   }
// }
