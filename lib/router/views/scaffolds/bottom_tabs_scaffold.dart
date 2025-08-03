part of '../tabs_shell_page.dart';

class BottomTabScaffold extends StatelessWidget {
  const BottomTabScaffold({
    required this.navigationShell,
    required this.rootNavDestinations,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final List<NavigationDestination> rootNavDestinations;

  @override
  Widget build(BuildContext context) {
    final currentNavBarTheme = NavigationBarTheme.of(context);

    final bottomNavbar = NavigationBar(
      selectedIndex: navigationShell.currentIndex,
      destinations: rootNavDestinations,
      onDestinationSelected: navigationShell.goBranch,
    );

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBarTheme(
        data: currentNavBarTheme.copyWith(
          iconTheme: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
            return currentNavBarTheme.iconTheme
                    ?.resolve(states)
                    ?.copyWith(size: 24) ??
                IconTheme.of(context).copyWith(size: 24);
          }),
        ),
        child: AppBottomNavBar(bottomNavbar),
      ),
    );
  }
}

class AppBottomNavBar extends ConsumerWidget {
  const AppBottomNavBar(this.navigationBar, {super.key});

  final Widget navigationBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navBarVisible = ref.watch(bottomNavVisibilityProvider);

    return AnimatedContainer(
      duration: Durations.medium1,
      height:
          !navBarVisible ? 0 : (64 + MediaQuery.of(context).viewPadding.bottom),
      curve: Curves.easeIn,
      child: navigationBar,
    );
  }
}
