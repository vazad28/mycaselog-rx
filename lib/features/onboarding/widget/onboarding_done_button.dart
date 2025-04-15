import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';

class OnboardingDoneButton extends ConsumerWidget {
  const OnboardingDoneButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () {
        ref.watch(authStateProvider.notifier).onOnboardingCompleted();
      },
      child: Text('Get Started'.toUpperCase()),
    );
  }
}
