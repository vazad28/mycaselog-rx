part of '../tabs_shell_page.dart';

class HamburgerTabScaffold extends StatelessWidget {
  const HamburgerTabScaffold({
    super.key,
    required this.tabsRouter,
    required this.child,
  });

  final TabsRouter tabsRouter;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyCaseLog')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu', style: TextStyle(color: Colors.white)),
            ),
            ...List.generate(tabDestinations.length, (index) {
              final destination = tabDestinations[index];
              return ListTile(
                leading: destination.icon,
                title: Text(destination.label),
                selected: tabsRouter.activeIndex == index,
                onTap: () {
                  tabsRouter.setActiveIndex(index);
                  Navigator.pop(context); // Close drawer
                },
              );
            }),
          ],
        ),
      ),
      body: SafeArea(child: child),
    );
  }
}
