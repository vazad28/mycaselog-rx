import 'dart:async';

import 'package:animations/animations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:realm/realm.dart';
import 'package:ui_package/ui_package.dart';

import '../../add_case/view/add_case_page.dart';
import '../../case_details/case_details.dart';
import '../../core/app_vars.dart';

import '../../core/widgets/async_widgets.dart';
import '../../router/app_router.gr.dart';
import '../../search/search.dart';
import '../cases.dart';
import '../widget/cases_count_widget.dart';

part './cases_view.dart';

@RoutePage()
class CasesPage extends ConsumerStatefulWidget {
  const CasesPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CasesPageState();
}

class _CasesPageState extends ConsumerState<CasesPage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('__cases_page_scaffold_key__'),
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 0,
        surfaceTintColor: context.colorScheme.surfaceTint,
      ),
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: const [_CasesAppBar(), _CasesSearchBar(), _CasesView()],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: ScrollReactiveFabButton(
        _scrollController,
        key: const Key('__add_case_fab_button_key__'),
        title: 'Add Case',
        onTap: () =>
            AppVars.rootContext.openAnimationModal<void>(const AddCasePage()),
      ),
    );
  }
}

class _CasesView extends ConsumerWidget {
  const _CasesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueSliverWidget<RealmResultsChanges<CaseModel>>(
      key: key,
      value: ref.watch(casesNotifierProvider),
      data: (data) {
        if (data.results.isEmpty) {
          return SliverFillRemaining(
            child: Loading(
              text: S.of(context).noData,
            ),
          );
        }
        return CasesView(
          caseModels: data.results,
        );
      },
    );
  }
}

class _CasesAppBar extends StatelessWidget {
  const _CasesAppBar();

  @override
  Widget build(BuildContext context) {
    return SliverAppBar.medium(
      titleSpacing: 4,
      elevation: 0,
      pinned: false,
      surfaceTintColor: context.colorScheme.surface,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsetsDirectional.only(start: 24, bottom: 16),
        title: Row(
          children: [
            Expanded(
              child: Text(
                'Surgery Cases',
                textAlign: TextAlign.left,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(letterSpacing: -1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CasesSearchBar extends ConsumerWidget {
  const _CasesSearchBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverAppBar(
      primary: false,
      pinned: true,
      expandedHeight: kToolbarHeight,
      collapsedHeight: kToolbarHeight,
      scrolledUnderElevation: 0.5,
      titleSpacing: AppSpacing.md,
      title: SearchView<CaseModel>(
        anchorStyle: SearchBarStyle.bar,
        onSearch: (searchTerm) {
          return ref
              .watch(casesNotifierProvider.notifier)
              .searchCases(searchTerm);
        },
        trailingWidget: const CasesCountWidget(),
      ),
      actions: const [
        _CaseTileStyleToggle(),
        _CaseTileBorderStyleToggle(),
        SizedBox(width: AppSpacing.xs),
      ],
    );
  }
}

class _CaseTileStyleToggle extends ConsumerWidget {
  const _CaseTileStyleToggle();

  static const _tileDisplayIcons = [
    Icon(Icons.list_alt_outlined),
    Icon(Icons.format_list_bulleted),
    Icon(Icons.storage),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseTileStyle = ref.watch(caseTileStyleProvider);

    return IconButton(
      onPressed: () {
        final toggledStyle = caseTileStyle == 2 ? 0 : caseTileStyle + 1;
        ref.watch(caseTileStyleProvider.notifier).update(toggledStyle);
      },
      icon: _tileDisplayIcons[caseTileStyle],
    );
  }
}

class _CaseTileBorderStyleToggle extends ConsumerWidget {
  const _CaseTileBorderStyleToggle();

  static const _tileDisplayIcons = [
    Icon(Icons.border_all),
    Icon(Icons.border_bottom),
    Icon(Icons.border_clear),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseTileBorderStyle = ref.watch(caseTileBorderStyleProvider);

    return IconButton(
      onPressed: () {
        final toggledStyle =
            caseTileBorderStyle == 2 ? 0 : caseTileBorderStyle + 1;
        ref.watch(caseTileBorderStyleProvider.notifier).update(toggledStyle);
      },
      icon: _tileDisplayIcons[caseTileBorderStyle],
    );
  }
}
