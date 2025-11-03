import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../add_case/view/add_case_page.dart';
import '../../core/app_mixins.dart';
import '../../core/app_vars.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';
import '../../router/router.dart';
import '../../settings/settings.dart';
import '../case_details.dart';

class CaseDetailsPage extends ConsumerStatefulWidget {
  const CaseDetailsPage({
    required this.caseID,
    this.activeTab,
    super.key,
  });

  final String caseID;
  final int? activeTab;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CaseDetailsPageState();
}

class _CaseDetailsPageState extends ConsumerState<CaseDetailsPage>
    with TickerProviderStateMixin, AppMixins {
  /// Late insstance variales
  late int _activeTab;
  late TabController _tabController;

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    /// active tab based on router or settings
    _activeTab =
        widget.activeTab ?? ref.read(settingsNotifierProvider).caseTileNavigate;

    /// if active tab is greater than 2, it is last selected tab
    if (_activeTab > 2) {
      _activeTab = ref.read(localStorageProvider).getCaseTileNavigateTo();
    }

    /// set active tab
    _tabController =
        TabController(vsync: this, length: 3, initialIndex: _activeTab)

          /// set listener for the tab change to update the bottom nav bar
          ..addListener(() {
            ref
                .watch(bottomNavVisibilityProvider.notifier)
                .update(value: _tabController.index != 2);
            _activeTab = _tabController.index;
          });

    /// Seed the provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.watch(caseIdProvider.notifier).update((_) => widget.caseID);
    });

    if (_activeTab == 2) {
      Future<void>.delayed(Duration.zero).then((value) {
        hideBottomNavbar(ref);
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverOverlapAbsorber(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
              sliver: CaseDetailsAppBar(
                tabController: _tabController,
                innerBoxIsScrolled: innerBoxIsScrolled,
                onMoreMenuTap: _onCaseDetailsMoreMenuTap,
              ),
            ),
          ];
        },
        body: AsyncValueWidget<CaseModel>(
          value: ref.watch(caseDetailsNotifierProvider),
          data: (data) {
            return CaseDetailsView(
              tabController: _tabController,
              onTap: _openAddCase,
            );
          },
        ),
      ),
    );

    return PopScope(
      child: scaffold,
      onPopInvokedWithResult: (didPop, _) {
        if (!ref.read(bottomNavVisibilityProvider)) showBottomNavbar(ref);

        localStore(ref).setCaseTileNavigateTo(_tabController.index);
      },
    );
  }

  void _openAddCase(int index) {
    final currentCaseModel =
        ref.watch(caseDetailsNotifierProvider).requireValue;
    AddCaseRoute(
            caseID: currentCaseModel.caseID, tabIndex: _tabController.index,)
        .push<void>(AppVars.rootContext)
        .then((res) {})
        .catchError((Object err) {
      if (mounted) {
        ref.watch(dialogServiceProvider).showSnackBar(err.toString());
      }
    });
  }

  void _onCaseDetailsMoreMenuTap() {
    context
        .openBottomActionSheet<CaseDetailsActionEnum>(
      actionSheet: BottomActionSheet<CaseDetailsActionEnum>(
        title: S.of(context).selectAction,
        actions: caseDetailsActions.values.toList(),
      ),
    )
        .then((selected) {
      if (selected == null) return null;

      switch (selected) {
        case CaseDetailsActionEnum.generateCasePdf:
          if (!AppVars.rootContext.mounted) return;
          CasePdfRoute(widget.caseID)
              .push<void>(AppVars.rootContext)
              .catchError(
            (error) {
              ref
                  .watch(dialogServiceProvider)
                  .showSnackBar('Failed to go to pdf route');
            },
          );

        case CaseDetailsActionEnum.duplicateCase:
          if (!AppVars.rootContext.mounted) return;
          AppVars.rootContext
              .openAnimationModal<bool?>(
            AddCasePage(
              caseID: widget.caseID,
              toDuplicate: true,
            ),
          )
              .then((res) {
            // ignore: use_if_null_to_convert_nulls_to_bools
            if (res == true && mounted) context.pop();
          });

        case CaseDetailsActionEnum.deleteCase:
          if (!mounted) return;
          context.showConfirmDialog(S.of(context).areYouSure).then((res) {
            if (!res) return;
            ref
                .watch(caseDetailsNotifierProvider.notifier)
                .deleteCase()
                .then((res) {
              if (mounted) context.pop();
            }).catchError((Object err) {
              if (mounted) context.showSnackbar(err.toString());
            });
          });
      }
    });
  }
}
