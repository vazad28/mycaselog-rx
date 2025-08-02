part of '../tabs_shell_page.dart';

class BottomTabScaffold extends StatelessWidget {
  const BottomTabScaffold({
    required this.tabsRouter,
    required this.child,
    super.key,
  });

  final TabsRouter tabsRouter;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bottomNavbar = NavigationBar(
      selectedIndex: tabsRouter.activeIndex,
      onDestinationSelected: tabsRouter.setActiveIndex,
      destinations: tabDestinations,
    );

    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: AppBottomNavBar(bottomNavbar),
    );
  }
}
