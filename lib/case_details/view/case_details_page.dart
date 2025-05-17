import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';
import '../../settings/settings.dart';
import '../case_details.dart';

@RoutePage()
class CaseDetailsPage extends ConsumerStatefulWidget {
  const CaseDetailsPage({
    @PathParam('caseID') required this.caseID,
    @PathParam('activeTab') this.activeTab = 0,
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

  Future<void> _openAddCase(int index) async {
    // final currentCaseModel = watchCaseDetailsModel(ref).requireValue;
    // return AddCaseRoute(caseID: currentCaseModel.caseID, tabIndex: index)
    //     .push<String?>(context);
  }

  void _onCaseDetailsMoreMenuTap() {}
}
