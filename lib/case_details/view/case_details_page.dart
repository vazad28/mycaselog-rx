import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';
import '../../router/app_router.gr.dart';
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
    with TickerProviderStateMixin, CaseDetailsMixin {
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
    print('Active tab: $_activeTab');

    if (_activeTab > 2) {
      _activeTab = ref.read(localStorageProvider).caseTileNavigateTo;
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

    return PopScope(
      child: scaffold,
      onPopInvokedWithResult: (didPop, _) {
        ref.read(localStorageProvider).caseTileNavigateTo = _activeTab;
      },
    );
  }

  Future<String?> _openAddCase(int index) {
    final currentCaseModel =
        ref.watch(caseDetailsNotifierProvider).requireValue;
    return AddCaseRoute(caseID: currentCaseModel.id, tabIndex: index)
        .push<String?>(context);
  }

  void _onCaseDetailsMoreMenuTap() {
    context
        .openActionsBottomSheet(caseDetailsActions.values.toList())
        .then((selected) {
      if (selected == null) return null;

      /// View PDF page for the case
      if (selected.action == CaseDetailsActionEnum.generateCasePdf &&
          AppVars.rootContext.mounted) {
        AppVars.rootContext
            .pushRoute<void>(CasePdfRoute(caseID: widget.caseID));

        /// Duplicate the case
      } else if (selected.action == CaseDetailsActionEnum.duplicateCase) {
        final currentCaseModel = watchCaseDetailsModel(ref).requireValue;
        duplicateCase(ref, currentCaseModel).then((newCaseID) {
          if (mounted) context.replaceRoute(AddCaseRoute(caseID: newCaseID));
        });
        ref.watch(dialogServiceProvider).showSnackBar('Not yet implemented');

        /// Delete the case
      } else if (selected.action == CaseDetailsActionEnum.deleteCase &&
          mounted) {
        context.showConfirmDialog(S.of(context).areYouSure).then((res) {
          if (!res) return;
          final currentCaseModel = watchCaseDetailsModel(ref).requireValue;
          deleteCase(ref, currentCaseModel);
        });
      }
    });
  }
}
