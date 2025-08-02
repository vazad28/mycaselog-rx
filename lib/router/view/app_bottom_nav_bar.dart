import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../router.dart';

class AppBottomNavBar extends ConsumerWidget {
  const AppBottomNavBar(this.navigationBar, {super.key});

  final Widget navigationBar;

  static const _navBarHeight = kBottomNavigationBarHeight + 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navBarVisible = ref.watch(bottomNavVisibilityProvider);
    final currentNavBarTheme = NavigationBarTheme.of(context);

    return NavigationBarTheme(
      data: currentNavBarTheme.copyWith(
        iconTheme: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
          return currentNavBarTheme.iconTheme
                  ?.resolve(states)
                  ?.copyWith(size: 24) ??
              IconTheme.of(context).copyWith(size: 24);
        }),
      ),
      child: AnimatedContainer(
        duration: Durations.medium1,
        height: !navBarVisible
            ? 0
            : (_navBarHeight + MediaQuery.of(context).viewPadding.bottom),
        curve: Curves.easeIn,
        child: navigationBar,
      ),
    );
  }
}
