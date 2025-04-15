part of '../tab_shell_page.dart';

class PanesTabsScaffold extends ConsumerWidget {
  const PanesTabsScaffold({
    super.key,
    required this.tabsRouter,
    required this.child,
  });

  final TabsRouter tabsRouter;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            NavigationRail(
              selectedIndex: tabsRouter.activeIndex,
              onDestinationSelected:
                  (index) => tabsRouter.setActiveIndex(index),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.list),
                  label: Text('Cases'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.add),
                  label: Text('Add Case'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person),
                  label: Text('Profile'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child), // Detail pane
          ],
        ),
      ),
    );
  }
}
