import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../add_case/view/add_case_page.dart';
import '../../core/app_vars.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';
import '../../core/widgets/route_aware_wrapper.dart';
import '../../router/app_router.gr.dart';
import '../../router/router.dart';
import '../../settings/settings.dart';
import '../case_details.dart';

@RoutePage()
class CaseDetailsPage extends ConsumerStatefulWidget {
  const CaseDetailsPage({
    @PathParam('caseID') required this.caseID,
    @PathParam('activeTab') this.activeTab,
    super.key,
  });

  final String caseID;
  final int? activeTab;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CaseDetailsPageState();
}

class _CaseDetailsPageState extends ConsumerState<CaseDetailsPage>
    with TickerProviderStateMixin {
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
        TabController(vsync: this, length: 3, initialIndex: _activeTab);

    /// Seed the provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.watch(caseIdProvider.notifier).update((_) => widget.caseID);
    });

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

    final scaffold2 = BottomNavbarAwareWrapper(
      onRouteStatus: (RouteStatus routeStatus) {
        debugPrint('Case Details route status $routeStatus');
        bool visibility;
        if (routeStatus == RouteStatus.popped ||
            routeStatus == RouteStatus.pushedNext) {
          visibility = true;
        } else {
          visibility = false;
        }
        ref
            .watch(bottomNavVisibilityProvider.notifier)
            .update(value: visibility);
      },
      child: scaffold,
    );

    return PopScope(
      child: scaffold2,
      onPopInvokedWithResult: (didPop, _) {
        ref
            .read(localStorageProvider)
            .setCaseTileNavigateTo(_tabController.index);
      },
    );
  }

  void _openAddCase(int index) {
    final currentCaseModel =
        ref.watch(caseDetailsNotifierProvider).requireValue;
    AppVars.rootContext.pushRoute<void>(
      AddCaseRoute(
        caseID: currentCaseModel.id,
        tabIndex: index,
      ),
    );
  }

  void _onCaseDetailsMoreMenuTap() {
    context
        .openActionsBottomSheet(caseDetailsActions.values.toList())
        .then((selected) {
      if (selected == null) return null;

      switch (selected.action) {
        case CaseDetailsActionEnum.generateCasePdf:
          if (!AppVars.rootContext.mounted) return;
          AppVars.rootContext.pushRoute<void>(
            CasePdfRoute(caseID: widget.caseID),
            onFailure: (failure) {
              ref
                  .watch(dialogServiceProvider)
                  .showSnackBar('Failed to go  to pdf route');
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

        default:
          context.showConfirmDialog(S.of(context).unknownRequest);
      }
    });
  }
}
