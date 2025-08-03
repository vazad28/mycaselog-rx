// Dynamic TabsShellPage with responsive layout

import 'package:assets_package/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../providers/bottom_bar_visibility_provider.dart';

part 'scaffolds/bottom_tabs_scaffold.dart';
part 'scaffolds/navigation_rails_scaffold.dart';

class TabsShellRoute extends ConsumerWidget {
  const TabsShellRoute({
    required this.navigationShell,
    required this.rootNavDestinations,
    super.key,
  });
  //final Widget body;
  final StatefulNavigationShell navigationShell;
  final List<NavigationDestination> rootNavDestinations;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsiveLayoutBuilder(
      small: (BuildContext context, Widget? child) {
        return BottomTabScaffold(
          navigationShell: navigationShell,
          rootNavDestinations: rootNavDestinations,
        );
      },
      medium: (BuildContext context, Widget? child) {
        return NavigationRailsScaffold(
          navigationShell: navigationShell,
          rootNavDestinations: rootNavDestinations,
          expanded: false,
        );
      },
      large: (BuildContext context, Widget? child) {
        return NavigationRailsScaffold(
          navigationShell: navigationShell,
          rootNavDestinations: rootNavDestinations,
          expanded: true,
        );
      },
    );
  }
}
