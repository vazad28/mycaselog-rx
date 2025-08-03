part of '../tabs_shell_page.dart';

class NavigationRailsScaffold extends StatelessWidget {
  const NavigationRailsScaffold({
    required this.navigationShell,
    required this.rootNavDestinations,
    required this.expanded,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final List<NavigationDestination> rootNavDestinations;
  final bool expanded;

  Widget _buildRailLeading(BuildContext context, bool expanded) {
    final logo = Assets.logo.appLogoIcon.image(width: 32, height: 32);
    final title = Text(
      S.of(context).appTitle,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
    return SizedBox(
      height: kToolbarHeight * (expanded ? 1.5 : 0.8),
      child: Center(
        child: expanded
            ? Row(children: [logo, const SizedBox(width: 8), title])
            : logo,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            NavigationRail(
              leading: _buildRailLeading(context, expanded),
              selectedIndex: navigationShell.currentIndex,
              extended: expanded,
              destinations: rootNavDestinations.map((destination) {
                return NavigationRailDestination(
                  label: Text(destination.label),
                  icon: destination.icon,
                  selectedIcon: destination.selectedIcon,
                );
              }).toList(),
              onDestinationSelected: navigationShell.goBranch,
            ),
            Expanded(
              child: navigationShell,
            ),
          ],
        ),
      ),
    );
  }
}
