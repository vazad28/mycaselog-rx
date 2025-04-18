part of '../tabs_shell_page.dart';

class BottomTabScaffold extends ConsumerWidget {
  const BottomTabScaffold({
    required this.tabsRouter,
    required this.child,
    super.key,
  });

  final TabsRouter tabsRouter;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBottomNavVisible = ref.watch(bottomNavVisibilityProvider);

    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: isBottomNavVisible
          ? NavigationBar(
              selectedIndex: tabsRouter.activeIndex,
              onDestinationSelected: tabsRouter.setActiveIndex,
              destinations: tabDestinations,
            )
          : null,
    );
  }
}
