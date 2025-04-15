// Dynamic TabsShellPage with responsive layout
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../app_router.dart';
import '../provider/bottom_bar_visibility_provider.dart';
import 'tab_destinations.dart';

part 'scaffolds/bottom_tabs_scaffold.dart';
part 'scaffolds/hamburger_tabs_scaffold.dart';
part 'scaffolds/panes_tabs_scaffold.dart';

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
      routes: const [
        CasesRoute(), // index 0
        MediaRoute(), // index 1
        StatsRoute(), // index 2
        NotesRoute(), // index 3
        SettingsRoute(), // index 4
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        final mediaQuery = MediaQuery.of(context);
        final windowSizeClass = getWindowSizeClass(mediaQuery.size.width);

        switch (windowSizeClass) {
          case WindowSizeClass.compact:
            return BottomTabScaffold(tabsRouter: tabsRouter, child: child);
          case WindowSizeClass.medium:
            return HamburgerTabScaffold(tabsRouter: tabsRouter, child: child);
          case WindowSizeClass.expanded:
          case WindowSizeClass.large:
          case WindowSizeClass.extraLarge:
            return PanesTabsScaffold(tabsRouter: tabsRouter, child: child);
        }
      },
    );
  }
}
