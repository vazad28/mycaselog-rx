part of 'app_router.dart';

final tabRoutes = [
  AutoRoute(
    path: 'cases',
    page: CasesRoute.page,
    initial: true,
    // children: [...], // uncomment when needed
  ),
  AutoRoute(path: 'media', page: MediaRoute.page),
  AutoRoute(path: 'stats', page: StatsRoute.page),
  AutoRoute(path: 'notes', page: NotesRoute.page),
  AutoRoute(path: 'settings', page: SettingsRoute.page),
];
