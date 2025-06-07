import 'package:auto_route/auto_route.dart';

import '../core/app_vars.dart';
import 'app_router.gr.dart';
import 'helper/guards.dart';

const casesTab = EmptyShellRoute('CasesTab');
const mediaTab = EmptyShellRoute('MediaTab');
const statsTab = EmptyShellRoute('StatsTab');
const notesTab = EmptyShellRoute('NotesTab');
const settingsTab = EmptyShellRoute('SettingsTab');

@AutoRouterConfig(
  replaceInRouteName: 'Page|Screen,Route',
)
class AppRouter extends RootStackRouter {
  AppRouter({required this.authGuard, required this.homeGuard})
      : super(navigatorKey: AppVars.appRootNavigatorKey);

  final AuthStateRedirectGuard authGuard;
  final HomeRouteAuthGuard homeGuard;

  @override
  List<AutoRouteGuard> get guards => [];

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          path: '/',
          guards: [authGuard],
          initial: true,
          page: SplashRoute.page,
        ),
        AutoRoute(
          path: '/onboarding',
          guards: [authGuard],
          page: OnboardingRoute.page,
        ),
        AutoRoute(
          path: '/signin',
          guards: [authGuard],
          page: SigninRoute.page,
        ),
        AutoRoute(
          path: '/not_found_page',
          guards: [authGuard],
          page: NotFoundRoute.page,
        ),
        // AutoRoute(
        //   path: '/case/:caseID/:tabIndex',
        //   guards: [authGuard], // Optional guard
        //   page: AddCaseRoute.page,
        // ),
        AutoRoute(
          page: TabsShellRoute.page,
          guards: [homeGuard],
          children: [
            AutoRoute(
              path: 'cases',
              page: casesTab.page,
              children: [
                AutoRoute(path: '', page: CasesRoute.page),
                AutoRoute(
                  path: 'case/:caseID/:tabIndex',
                  page: AddCaseRoute.page,
                ),
                AutoRoute(
                  path: ':caseID/:tabIndex',
                  page: CaseDetailsRoute.page,
                ),
              ],
            ),
            AutoRoute(
              path: 'media',
              page: mediaTab.page,
              children: [
                AutoRoute(path: '', page: MediaRoute.page),
              ],
            ),
            AutoRoute(
              path: 'stats',
              page: statsTab.page,
              children: [
                AutoRoute(path: '', page: StatsRoute.page),
              ],
            ),
            AutoRoute(
              path: 'notes',
              page: notesTab.page,
              children: [
                AutoRoute(
                  path: '',
                  page: NotesRoute.page,
                ),
              ],
            ),
            AutoRoute(
              path: 'settings',
              page: settingsTab.page,
              children: [
                AutoRoute(path: '', page: SettingsRoute.page),
                AutoRoute(path: 'templates', page: TemplatesRoute.page),
                AutoRoute(path: 'add_template', page: AddTemplateRoute.page),
                AutoRoute(
                  path: 'add_template/add_template_field',
                  page: AddTemplateFieldRoute.page,
                ),
                AutoRoute(path: 'assistants', page: AssistantsRoute.page),
                AutoRoute(
                  path: 'surgery_locations',
                  page: SurgeryLocationsRoute.page,
                ),
                AutoRoute(
                  path: 'anesthesia_blocks',
                  page: AnesthesiaBlocksRoute.page,
                ),
                AutoRoute(
                  path: 'activable_fields',
                  page: ActivableFieldsRoute.page,
                ),
                AutoRoute(path: 'sync', page: SyncRoute.page),
                AutoRoute(path: 'user_profile', page: UserProfileRoute.page),
              ],
            ),
          ],
        ),
        RedirectRoute(path: '*', redirectTo: '/'),
      ];
}
