part of 'cases_page.dart';

class CasesView extends ConsumerWidget {
  const CasesView({
    required this.caseModels,
    super.key,
  });

  final RealmResults<CaseModel> caseModels;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseTileStyle = ref.watch(caseTileStyleProvider);
    final caseTileBorderStyle = ref.watch(caseTileBorderStyleProvider);

    return SliverLayoutBuilder(
      builder: (BuildContext context, SliverConstraints constraints) {
        final widgetKey = constraints.crossAxisExtent <= Breakpoints.mobile
            ? const Key('__cases_list_view_key__')
            : const Key('__cases_grid_view_key__');

        final crossAxisCount =
            constraints.crossAxisExtent <= Breakpoints.mobile ? 1 : 2;

        return SliverAlignedGrid.count(
          key: widgetKey,
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: AppSpacing.xs,
          crossAxisSpacing: AppSpacing.xs,
          itemCount: caseModels.length,
          itemBuilder: (BuildContext context, int index) {
            final caseModel = caseModels[index];
            return CasesListItem(
              key: Key('__cases_list_item_${caseModel.id}_key__'),
              caseModel: caseModel,
              caseTileStyle: caseTileStyle,
              caseTileBorderStyle: caseTileBorderStyle,
            );
          },
        );
      },
    );
  }
}

class CasesListItem extends StatelessWidget {
  const CasesListItem({
    required this.caseModel,
    required this.caseTileStyle,
    required this.caseTileBorderStyle,
    super.key,
  });

  final CaseModel caseModel;
  final int caseTileStyle;
  final int caseTileBorderStyle;

  FutureOr _onDoubleTap(
    BuildContext context,
    CaseModel caseModel,
  ) {
    AddCaseRoute(caseID: caseModel.id).push<void>(AppVars.rootContext);
    //AppVars.rootContext.navigateToPath('/${caseModel.id}/null/false');
    //AppVars.rootContext.pushRoute<void>(AddCaseRoute(caseID: caseModel.id));
  }

  @override
  Widget build(BuildContext context) {
    return OpenContainer(
      transitionType: ContainerTransitionType.fadeThrough,
      closedColor: context.colorScheme.surface,
      openColor: context.colorScheme.surface,
      closedElevation: 0,
      openBuilder: (context, action) {
        return CaseDetailsPage(caseID: caseModel.id);
      },
      tappable: false,
      closedBuilder: (context, action) {
        final child = switch (caseTileStyle) {
          0 => CaseTileAvatar(caseModel: caseModel),
          1 => CaseTileFlat(caseModel: caseModel),
          2 || _ => CaseTileAvatarFlat(caseModel: caseModel),
        };

        final widget = switch (caseTileBorderStyle) {
          0 => child.tappable(
              context,
              padding: const EdgeInsets.only(
                left: AppSpacing.sm,
                right: AppSpacing.sm,
              ),
              rounded: true,
              onTap: action,
              onDoubleTap: () => _onDoubleTap(context, caseModel),
            ),
          1 => child.tappable(
              context,
              padding: EdgeInsets.zero,
              bottomBorder: true,
              onTap: action,
              onDoubleTap: () => _onDoubleTap(context, caseModel),
            ),
          2 || _ => child.tappable(
              context,
              margin: EdgeInsets.zero,
              onTap: action,
              onDoubleTap: () => _onDoubleTap(context, caseModel),
            ),
        };

        return widget;
      },
    );
  }
}
