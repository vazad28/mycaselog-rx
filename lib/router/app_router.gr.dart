// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i23;
import 'package:data_package/data_package.dart' as _i25;
import 'package:flutter/material.dart' as _i24;
import 'package:mycaselog/add_case/view/add_case_page.dart' as _i2;
import 'package:mycaselog/case_details/view/case_details_page.dart' as _i7;
import 'package:mycaselog/case_pdf/view/case_pdf_page.dart' as _i8;
import 'package:mycaselog/cases/view/cases_page.dart' as _i9;
import 'package:mycaselog/media/view/media_page.dart' as _i10;
import 'package:mycaselog/notes/view/notes_page.dart' as _i12;
import 'package:mycaselog/onboarding/view/onboarding_page.dart' as _i13;
import 'package:mycaselog/router/view/tabs_shell_page.dart' as _i20;
import 'package:mycaselog/settings/view/settings_page.dart' as _i14;
import 'package:mycaselog/signin/view/signin_page.dart' as _i15;
import 'package:mycaselog/splash/not_found_page.dart' as _i11;
import 'package:mycaselog/splash/splash_page.dart' as _i16;
import 'package:mycaselog/stats/view/stats_page.dart' as _i17;
import 'package:mycaselog/support_data/view/activable_fields_page.dart' as _i1;
import 'package:mycaselog/support_data/view/anesthesia_blocks_page.dart' as _i5;
import 'package:mycaselog/support_data/view/assistants_page.dart' as _i6;
import 'package:mycaselog/support_data/view/surgery_locations_page.dart'
    as _i18;
import 'package:mycaselog/sync/view/sync_page.dart' as _i19;
import 'package:mycaselog/templates/view/add_template_field_page.dart' as _i3;
import 'package:mycaselog/templates/view/add_template_page.dart' as _i4;
import 'package:mycaselog/templates/view/templates_page.dart' as _i21;
import 'package:mycaselog/user_profile/view/user_profile_page.dart' as _i22;

/// generated route for
/// [_i1.ActivableFieldsPage]
class ActivableFieldsRoute extends _i23.PageRouteInfo<void> {
  const ActivableFieldsRoute({List<_i23.PageRouteInfo>? children})
      : super(ActivableFieldsRoute.name, initialChildren: children);

  static const String name = 'ActivableFieldsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i1.ActivableFieldsPage();
    },
  );
}

/// generated route for
/// [_i2.AddCasePage]
class AddCaseRoute extends _i23.PageRouteInfo<AddCaseRouteArgs> {
  AddCaseRoute({
    String caseID = 'new',
    int tabIndex = 0,
    bool toDuplicate = false,
    _i24.Key? key,
    List<_i23.PageRouteInfo>? children,
  }) : super(
          AddCaseRoute.name,
          args: AddCaseRouteArgs(
            caseID: caseID,
            tabIndex: tabIndex,
            toDuplicate: toDuplicate,
            key: key,
          ),
          rawPathParams: {
            'caseID': caseID,
            'tabIndex': tabIndex,
            'toDuplicate': toDuplicate,
          },
          initialChildren: children,
        );

  static const String name = 'AddCaseRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<AddCaseRouteArgs>(
        orElse: () => AddCaseRouteArgs(
          caseID: pathParams.getString('caseID', 'new'),
          tabIndex: pathParams.getInt('tabIndex', 0),
          toDuplicate: pathParams.getBool('toDuplicate', false),
        ),
      );
      return _i2.AddCasePage(
        caseID: args.caseID,
        tabIndex: args.tabIndex,
        toDuplicate: args.toDuplicate,
        key: args.key,
      );
    },
  );
}

class AddCaseRouteArgs {
  const AddCaseRouteArgs({
    this.caseID = 'new',
    this.tabIndex = 0,
    this.toDuplicate = false,
    this.key,
  });

  final String caseID;

  final int tabIndex;

  final bool toDuplicate;

  final _i24.Key? key;

  @override
  String toString() {
    return 'AddCaseRouteArgs{caseID: $caseID, tabIndex: $tabIndex, toDuplicate: $toDuplicate, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddCaseRouteArgs) return false;
    return caseID == other.caseID &&
        tabIndex == other.tabIndex &&
        toDuplicate == other.toDuplicate &&
        key == other.key;
  }

  @override
  int get hashCode =>
      caseID.hashCode ^ tabIndex.hashCode ^ toDuplicate.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i3.AddTemplateFieldPage]
class AddTemplateFieldRoute
    extends _i23.PageRouteInfo<AddTemplateFieldRouteArgs> {
  AddTemplateFieldRoute({
    _i24.Key? key,
    _i25.TemplateFieldModel? field,
    List<_i23.PageRouteInfo>? children,
  }) : super(
          AddTemplateFieldRoute.name,
          args: AddTemplateFieldRouteArgs(key: key, field: field),
          initialChildren: children,
        );

  static const String name = 'AddTemplateFieldRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddTemplateFieldRouteArgs>(
        orElse: () => const AddTemplateFieldRouteArgs(),
      );
      return _i3.AddTemplateFieldPage(key: args.key, field: args.field);
    },
  );
}

class AddTemplateFieldRouteArgs {
  const AddTemplateFieldRouteArgs({this.key, this.field});

  final _i24.Key? key;

  final _i25.TemplateFieldModel? field;

  @override
  String toString() {
    return 'AddTemplateFieldRouteArgs{key: $key, field: $field}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddTemplateFieldRouteArgs) return false;
    return key == other.key && field == other.field;
  }

  @override
  int get hashCode => key.hashCode ^ field.hashCode;
}

/// generated route for
/// [_i4.AddTemplatePage]
class AddTemplateRoute extends _i23.PageRouteInfo<AddTemplateRouteArgs> {
  AddTemplateRoute({
    _i24.Key? key,
    _i25.TemplateModel? templateModel,
    List<_i23.PageRouteInfo>? children,
  }) : super(
          AddTemplateRoute.name,
          args: AddTemplateRouteArgs(key: key, templateModel: templateModel),
          initialChildren: children,
        );

  static const String name = 'AddTemplateRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddTemplateRouteArgs>(
        orElse: () => const AddTemplateRouteArgs(),
      );
      return _i4.AddTemplatePage(
        key: args.key,
        templateModel: args.templateModel,
      );
    },
  );
}

class AddTemplateRouteArgs {
  const AddTemplateRouteArgs({this.key, this.templateModel});

  final _i24.Key? key;

  final _i25.TemplateModel? templateModel;

  @override
  String toString() {
    return 'AddTemplateRouteArgs{key: $key, templateModel: $templateModel}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddTemplateRouteArgs) return false;
    return key == other.key && templateModel == other.templateModel;
  }

  @override
  int get hashCode => key.hashCode ^ templateModel.hashCode;
}

/// generated route for
/// [_i5.AnesthesiaBlocksPage]
class AnesthesiaBlocksRoute extends _i23.PageRouteInfo<void> {
  const AnesthesiaBlocksRoute({List<_i23.PageRouteInfo>? children})
      : super(AnesthesiaBlocksRoute.name, initialChildren: children);

  static const String name = 'AnesthesiaBlocksRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i5.AnesthesiaBlocksPage();
    },
  );
}

/// generated route for
/// [_i6.AssistantsPage]
class AssistantsRoute extends _i23.PageRouteInfo<void> {
  const AssistantsRoute({List<_i23.PageRouteInfo>? children})
      : super(AssistantsRoute.name, initialChildren: children);

  static const String name = 'AssistantsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i6.AssistantsPage();
    },
  );
}

/// generated route for
/// [_i7.CaseDetailsPage]
class CaseDetailsRoute extends _i23.PageRouteInfo<CaseDetailsRouteArgs> {
  CaseDetailsRoute({
    required String caseID,
    int? activeTab,
    _i24.Key? key,
    List<_i23.PageRouteInfo>? children,
  }) : super(
          CaseDetailsRoute.name,
          args: CaseDetailsRouteArgs(
            caseID: caseID,
            activeTab: activeTab,
            key: key,
          ),
          rawPathParams: {'caseID': caseID, 'activeTab': activeTab},
          initialChildren: children,
        );

  static const String name = 'CaseDetailsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<CaseDetailsRouteArgs>(
        orElse: () => CaseDetailsRouteArgs(
          caseID: pathParams.getString('caseID'),
          activeTab: pathParams.optInt('activeTab'),
        ),
      );
      return _i7.CaseDetailsPage(
        caseID: args.caseID,
        activeTab: args.activeTab,
        key: args.key,
      );
    },
  );
}

class CaseDetailsRouteArgs {
  const CaseDetailsRouteArgs({required this.caseID, this.activeTab, this.key});

  final String caseID;

  final int? activeTab;

  final _i24.Key? key;

  @override
  String toString() {
    return 'CaseDetailsRouteArgs{caseID: $caseID, activeTab: $activeTab, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CaseDetailsRouteArgs) return false;
    return caseID == other.caseID &&
        activeTab == other.activeTab &&
        key == other.key;
  }

  @override
  int get hashCode => caseID.hashCode ^ activeTab.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i8.CasePdfPage]
class CasePdfRoute extends _i23.PageRouteInfo<CasePdfRouteArgs> {
  CasePdfRoute({
    required String caseID,
    _i24.Key? key,
    List<_i23.PageRouteInfo>? children,
  }) : super(
          CasePdfRoute.name,
          args: CasePdfRouteArgs(caseID: caseID, key: key),
          initialChildren: children,
        );

  static const String name = 'CasePdfRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CasePdfRouteArgs>();
      return _i8.CasePdfPage(caseID: args.caseID, key: args.key);
    },
  );
}

class CasePdfRouteArgs {
  const CasePdfRouteArgs({required this.caseID, this.key});

  final String caseID;

  final _i24.Key? key;

  @override
  String toString() {
    return 'CasePdfRouteArgs{caseID: $caseID, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CasePdfRouteArgs) return false;
    return caseID == other.caseID && key == other.key;
  }

  @override
  int get hashCode => caseID.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i9.CasesPage]
class CasesRoute extends _i23.PageRouteInfo<void> {
  const CasesRoute({List<_i23.PageRouteInfo>? children})
      : super(CasesRoute.name, initialChildren: children);

  static const String name = 'CasesRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i9.CasesPage();
    },
  );
}

/// generated route for
/// [_i10.MediaPage]
class MediaRoute extends _i23.PageRouteInfo<void> {
  const MediaRoute({List<_i23.PageRouteInfo>? children})
      : super(MediaRoute.name, initialChildren: children);

  static const String name = 'MediaRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i10.MediaPage();
    },
  );
}

/// generated route for
/// [_i11.NotFoundPage]
class NotFoundRoute extends _i23.PageRouteInfo<void> {
  const NotFoundRoute({List<_i23.PageRouteInfo>? children})
      : super(NotFoundRoute.name, initialChildren: children);

  static const String name = 'NotFoundRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i11.NotFoundPage();
    },
  );
}

/// generated route for
/// [_i12.NotesPage]
class NotesRoute extends _i23.PageRouteInfo<void> {
  const NotesRoute({List<_i23.PageRouteInfo>? children})
      : super(NotesRoute.name, initialChildren: children);

  static const String name = 'NotesRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i12.NotesPage();
    },
  );
}

/// generated route for
/// [_i13.OnboardingPage]
class OnboardingRoute extends _i23.PageRouteInfo<void> {
  const OnboardingRoute({List<_i23.PageRouteInfo>? children})
      : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i13.OnboardingPage();
    },
  );
}

/// generated route for
/// [_i14.SettingsPage]
class SettingsRoute extends _i23.PageRouteInfo<void> {
  const SettingsRoute({List<_i23.PageRouteInfo>? children})
      : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i14.SettingsPage();
    },
  );
}

/// generated route for
/// [_i15.SigninPage]
class SigninRoute extends _i23.PageRouteInfo<void> {
  const SigninRoute({List<_i23.PageRouteInfo>? children})
      : super(SigninRoute.name, initialChildren: children);

  static const String name = 'SigninRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i15.SigninPage();
    },
  );
}

/// generated route for
/// [_i16.SplashPage]
class SplashRoute extends _i23.PageRouteInfo<SplashRouteArgs> {
  SplashRoute({
    String? message,
    _i24.Key? key,
    List<_i23.PageRouteInfo>? children,
  }) : super(
          SplashRoute.name,
          args: SplashRouteArgs(message: message, key: key),
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SplashRouteArgs>(
        orElse: () => const SplashRouteArgs(),
      );
      return _i16.SplashPage(message: args.message, key: args.key);
    },
  );
}

class SplashRouteArgs {
  const SplashRouteArgs({this.message, this.key});

  final String? message;

  final _i24.Key? key;

  @override
  String toString() {
    return 'SplashRouteArgs{message: $message, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SplashRouteArgs) return false;
    return message == other.message && key == other.key;
  }

  @override
  int get hashCode => message.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i17.StatsPage]
class StatsRoute extends _i23.PageRouteInfo<void> {
  const StatsRoute({List<_i23.PageRouteInfo>? children})
      : super(StatsRoute.name, initialChildren: children);

  static const String name = 'StatsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i17.StatsPage();
    },
  );
}

/// generated route for
/// [_i18.SurgeryLocationsPage]
class SurgeryLocationsRoute extends _i23.PageRouteInfo<void> {
  const SurgeryLocationsRoute({List<_i23.PageRouteInfo>? children})
      : super(SurgeryLocationsRoute.name, initialChildren: children);

  static const String name = 'SurgeryLocationsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i18.SurgeryLocationsPage();
    },
  );
}

/// generated route for
/// [_i19.SyncPage]
class SyncRoute extends _i23.PageRouteInfo<void> {
  const SyncRoute({List<_i23.PageRouteInfo>? children})
      : super(SyncRoute.name, initialChildren: children);

  static const String name = 'SyncRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i19.SyncPage();
    },
  );
}

/// generated route for
/// [_i20.TabsShellRoute]
class TabsShellRoute extends _i23.PageRouteInfo<void> {
  const TabsShellRoute({List<_i23.PageRouteInfo>? children})
      : super(TabsShellRoute.name, initialChildren: children);

  static const String name = 'TabsShellRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i20.TabsShellRoute();
    },
  );
}

/// generated route for
/// [_i21.TemplatesPage]
class TemplatesRoute extends _i23.PageRouteInfo<void> {
  const TemplatesRoute({List<_i23.PageRouteInfo>? children})
      : super(TemplatesRoute.name, initialChildren: children);

  static const String name = 'TemplatesRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i21.TemplatesPage();
    },
  );
}

/// generated route for
/// [_i22.UserProfilePage]
class UserProfileRoute extends _i23.PageRouteInfo<void> {
  const UserProfileRoute({List<_i23.PageRouteInfo>? children})
      : super(UserProfileRoute.name, initialChildren: children);

  static const String name = 'UserProfileRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i22.UserProfilePage();
    },
  );
}
