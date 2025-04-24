import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../user_profile.dart';

class UserProfilePage extends ConsumerWidget {
  const UserProfilePage({super.key});

  static Page<void> page() =>
      const MaterialPage<void>(child: UserProfilePage());

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(userProfileNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('UserProfileScreen'),
      ),
      body: const UserProfileView(),
    );
  }
}
