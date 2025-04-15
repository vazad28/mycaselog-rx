import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/exceptions/exceptions.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';
import '../router/provider/router_provider.dart';

class MycaselogApp extends ConsumerWidget with ExceptionHandlingMixin {
  const MycaselogApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = ref.watch(currentThemeProvider(context));

    ref.listen(authUserStreamProvider, (previous, next) {
      ref.read(appInitializerProvider.notifier).onUserChange(next.value);
    });

    final materialApp = MaterialApp.router(
      routerConfig: ref
          .read(mycaselogRouterProvider)
          .config(
            reevaluateListenable: ref.watch(authStateListenerProvider.notifier),
            //navigatorObservers: () => [AppRouterObserver()],
          ),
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
          value: ref.watch(appInitializerProvider),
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
