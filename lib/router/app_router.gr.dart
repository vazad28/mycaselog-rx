// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i14;
import 'package:data_package/data_package.dart' as _i16;
import 'package:flutter/material.dart' as _i15;
import 'package:mycaselog/cases/view/cases_page.dart' as _i3;
import 'package:mycaselog/media/view/media_page.dart' as _i4;
import 'package:mycaselog/notes/view/notes_page.dart' as _i6;
import 'package:mycaselog/onboarding/view/onboarding_page.dart' as _i7;
import 'package:mycaselog/router/view/tabs_shell_page.dart' as _i12;
import 'package:mycaselog/settings/view/settings_page.dart' as _i8;
import 'package:mycaselog/signin/view/signin_page.dart' as _i9;
import 'package:mycaselog/splash/not_found_page.dart' as _i5;
import 'package:mycaselog/splash/splash_page.dart' as _i10;
import 'package:mycaselog/stats/view/stats_page.dart' as _i11;
import 'package:mycaselog/templates/view/add_template_field_page.dart' as _i1;
import 'package:mycaselog/templates/view/add_template_page.dart' as _i2;
import 'package:mycaselog/templates/view/templates_page.dart' as _i13;

/// generated route for
/// [_i1.AddTemplateFieldPage]
class AddTemplateFieldRoute
    extends _i14.PageRouteInfo<AddTemplateFieldRouteArgs> {
  AddTemplateFieldRoute({
    _i15.Key? key,
    _i16.TemplateFieldModel? field,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          AddTemplateFieldRoute.name,
          args: AddTemplateFieldRouteArgs(
            key: key,
            field: field,
          ),
          initialChildren: children,
        );

  static const String name = 'AddTemplateFieldRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddTemplateFieldRouteArgs>(
          orElse: () => const AddTemplateFieldRouteArgs());
      return _i1.AddTemplateFieldPage(
        key: args.key,
        field: args.field,
      );
    },
  );
}

class AddTemplateFieldRouteArgs {
  const AddTemplateFieldRouteArgs({
    this.key,
    this.field,
  });

  final _i15.Key? key;

  final _i16.TemplateFieldModel? field;

  @override
  String toString() {
    return 'AddTemplateFieldRouteArgs{key: $key, field: $field}';
  }
}

/// generated route for
/// [_i2.AddTemplatePage]
class AddTemplateRoute extends _i14.PageRouteInfo<AddTemplateRouteArgs> {
  AddTemplateRoute({
    _i15.Key? key,
    _i16.TemplateModel? existingTemplate,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          AddTemplateRoute.name,
          args: AddTemplateRouteArgs(
            key: key,
            existingTemplate: existingTemplate,
          ),
          initialChildren: children,
        );

  static const String name = 'AddTemplateRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddTemplateRouteArgs>(
          orElse: () => const AddTemplateRouteArgs());
      return _i2.AddTemplatePage(
        key: args.key,
        existingTemplate: args.existingTemplate,
      );
    },
  );
}

class AddTemplateRouteArgs {
  const AddTemplateRouteArgs({
    this.key,
    this.existingTemplate,
  });

  final _i15.Key? key;

  final _i16.TemplateModel? existingTemplate;

  @override
  String toString() {
    return 'AddTemplateRouteArgs{key: $key, existingTemplate: $existingTemplate}';
  }
}

/// generated route for
/// [_i3.CasesPage]
class CasesRoute extends _i14.PageRouteInfo<void> {
  const CasesRoute({List<_i14.PageRouteInfo>? children})
      : super(
          CasesRoute.name,
          initialChildren: children,
        );

  static const String name = 'CasesRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i3.CasesPage();
    },
  );
}

/// generated route for
/// [_i4.MediaPage]
class MediaRoute extends _i14.PageRouteInfo<void> {
  const MediaRoute({List<_i14.PageRouteInfo>? children})
      : super(
          MediaRoute.name,
          initialChildren: children,
        );

  static const String name = 'MediaRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i4.MediaPage();
    },
  );
}

/// generated route for
/// [_i5.NotFoundPage]
class NotFoundRoute extends _i14.PageRouteInfo<void> {
  const NotFoundRoute({List<_i14.PageRouteInfo>? children})
      : super(
          NotFoundRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotFoundRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i5.NotFoundPage();
    },
  );
}

/// generated route for
/// [_i6.NotesPage]
class NotesRoute extends _i14.PageRouteInfo<void> {
  const NotesRoute({List<_i14.PageRouteInfo>? children})
      : super(
          NotesRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotesRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i6.NotesPage();
    },
  );
}

/// generated route for
/// [_i7.OnboardingPage]
class OnboardingRoute extends _i14.PageRouteInfo<void> {
  const OnboardingRoute({List<_i14.PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i7.OnboardingPage();
    },
  );
}

/// generated route for
/// [_i8.SettingsPage]
class SettingsRoute extends _i14.PageRouteInfo<void> {
  const SettingsRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'SettingsRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i8.SettingsPage();
    },
  );
}

/// generated route for
/// [_i9.SigninPage]
class SigninRoute extends _i14.PageRouteInfo<void> {
  const SigninRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SigninRoute.name,
          initialChildren: children,
        );

  static const String name = 'SigninRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i9.SigninPage();
    },
  );
}

/// generated route for
/// [_i10.SplashPage]
class SplashRoute extends _i14.PageRouteInfo<SplashRouteArgs> {
  SplashRoute({
    String? message,
    _i15.Key? key,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          SplashRoute.name,
          args: SplashRouteArgs(
            message: message,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args =
          data.argsAs<SplashRouteArgs>(orElse: () => const SplashRouteArgs());
      return _i10.SplashPage(
        message: args.message,
        key: args.key,
      );
    },
  );
}

class SplashRouteArgs {
  const SplashRouteArgs({
    this.message,
    this.key,
  });

  final String? message;

  final _i15.Key? key;

  @override
  String toString() {
    return 'SplashRouteArgs{message: $message, key: $key}';
  }
}

/// generated route for
/// [_i11.StatsPage]
class StatsRoute extends _i14.PageRouteInfo<void> {
  const StatsRoute({List<_i14.PageRouteInfo>? children})
      : super(
          StatsRoute.name,
          initialChildren: children,
        );

  static const String name = 'StatsRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i11.StatsPage();
    },
  );
}

/// generated route for
/// [_i12.TabsShellRoute]
class TabsShellRoute extends _i14.PageRouteInfo<void> {
  const TabsShellRoute({List<_i14.PageRouteInfo>? children})
      : super(
          TabsShellRoute.name,
          initialChildren: children,
        );

  static const String name = 'TabsShellRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i12.TabsShellRoute();
    },
  );
}

/// generated route for
/// [_i13.TemplatesPage]
class TemplatesRoute extends _i14.PageRouteInfo<void> {
  const TemplatesRoute({List<_i14.PageRouteInfo>? children})
      : super(
          TemplatesRoute.name,
          initialChildren: children,
        );

  static const String name = 'TemplatesRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i13.TemplatesPage();
    },
  );
}
