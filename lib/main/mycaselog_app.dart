import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../core/app_vars.dart';
import '../core/providers/providers.dart';
import '../core/widgets/async_widgets.dart';
import '../router/provider/router_provider.dart';

final routeObserver = AutoRouteObserver();

class MycaselogApp extends ConsumerWidget {
  const MycaselogApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = ref.watch(currentThemeProvider(context));
    final appRouter = ref.watch(mycaselogRouterProvider);

    //final routeObserver = ref.watch(autoRoutesObserverProvider);

    //final _app_router = AppRouter();
    final materialApp = MaterialApp.router(
      routerDelegate: appRouter.delegate(
        reevaluateListenable: ref.read(authStateListenerProvider.notifier),
        navigatorObservers: () => [routeObserver], // ✅ This works safely
      ),
      routeInformationParser: appRouter.defaultRouteParser(),
      // routerConfig: ref.read(mycaselogRouterProvider).config(
      //       reevaluateListenable: ref.watch(authStateListenerProvider.notifier),
      //       navigatorObservers: () => [routeObserver],
      //     ),
      //routerConfig: _app_router.config(),
      scaffoldMessengerKey: AppVars.appScaffoldMessengerKey,
      theme: currentTheme,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
    );

    return PopScope(
      onPopInvokedWithResult: (bool didPop, result) => {},
      child: TapOutsideUnfocus(
        child: AsyncValueWidget(
          value: ref.watch(appStartUpProvider),
          data: (_) => materialApp,
          loading: _MyCaselogLoading(currentTheme: currentTheme),
        ),
      ),
    );
  }
}

class _MyCaselogLoading extends StatelessWidget {
  const _MyCaselogLoading({required this.currentTheme});

  final ThemeData currentTheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Material(
        type: MaterialType.card,
        color: currentTheme.colorScheme.surface,
        child: Center(child: Loading.spinnerOnly()),
      ),
    );
  }
}
