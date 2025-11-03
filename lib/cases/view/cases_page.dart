import 'dart:async';

import 'package:animations/animations.dart';

import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:realm/realm.dart';
import 'package:ui_package/ui_package.dart';

import '../../case_details/case_details.dart';
import '../../core/app_vars.dart';
import '../../core/widgets/async_widgets.dart';
import '../../router/router.dart';
import '../cases.dart';
import '../search/cases_search_bar.dart';

part './cases_view.dart';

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
      ),
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: const [
          _CasesAppBar(),
          CasesSearchBar(),
          SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sm)),
          _CasesView(),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: ScrollReactiveFabButton(
        _scrollController,
        key: const Key('__add_case_fab_button_key__'),
        heroTag: '__add_case_scroll_reactive_fab_button_hero_tag__',
        title: 'Add Case',
        onTap: () => AddCaseRoute().push<void>(context),
      ),
    );
  }
}

class _CasesView extends ConsumerWidget {
  const _CasesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueSliverWidget<RealmResults<CaseModel>>(
      key: key,
      value: ref.watch(casesNotifierProvider),
      data: (data) {
        if (data.isEmpty) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text(S.of(context).noData)),
          );
        }
        return CasesView(caseModels: data);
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
