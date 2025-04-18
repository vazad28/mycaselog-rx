// Dynamic TabsShellPage with responsive layout
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../helper/tabs_destinations.dart';
import '../provider/bottom_bar_visibility_provider.dart';

part 'scaffolds/bottom_tabs_scaffold.dart';
part 'scaffolds/hamburger_tabs_scaffold.dart';
part 'scaffolds/panes_tabs_scaffold.dart';

@RoutePage()
class TabsShellRoute extends ConsumerWidget {
  const TabsShellRoute({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AutoTabsRouter(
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
