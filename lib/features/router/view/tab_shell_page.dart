// Dynamic TabsShellPage with responsive layout
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_router.dart';

@RoutePage()
class TabsShellPage extends ConsumerStatefulWidget {
  const TabsShellPage({super.key});

  @override
  _TabsShellPageState createState() => _TabsShellPageState();
}

class _TabsShellPageState extends ConsumerState<TabsShellPage> {
  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [CasesRoute(), MediaRoute(), SettingsRoute()],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 600) {
              // Small screens: Bottom tabs
              return _buildBottomTabScaffold(context, tabsRouter, child);
            } else if (constraints.maxWidth < 1200) {
              // Medium screens: Hamburger menu
              return _buildHamburgerScaffold(context, tabsRouter, child);
            } else {
              // Large screens: Two-pane with NavigationRail
              return _buildTwoPaneScaffold(context, tabsRouter, child);
            }
          },
        );
      },
    );
  }

  Widget _buildBottomTabScaffold(
    BuildContext context,
    TabsRouter tabsRouter,
    Widget child,
  ) {
    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tabsRouter.activeIndex,
        onTap: (index) => tabsRouter.setActiveIndex(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Cases'),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Add Case'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHamburgerScaffold(
    BuildContext context,
    TabsRouter tabsRouter,
    Widget child,
  ) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyCaseLog')),
      body: SafeArea(child: child),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Menu')),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Cases'),
              selected: tabsRouter.activeIndex == 0,
              onTap: () {
                tabsRouter.setActiveIndex(0);
                Navigator.pop(context); // Close drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Add Case'),
              selected: tabsRouter.activeIndex == 1,
              onTap: () {
                tabsRouter.setActiveIndex(1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              selected: tabsRouter.activeIndex == 2,
              onTap: () {
                tabsRouter.setActiveIndex(2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTwoPaneScaffold(
    BuildContext context,
    TabsRouter tabsRouter,
    Widget child,
  ) {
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
