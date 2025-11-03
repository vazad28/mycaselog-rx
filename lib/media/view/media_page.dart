import 'package:animations/animations.dart';

import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:realm/realm.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/widgets/async_widgets.dart';
import '../../media_gallery/media_gallery.dart';
import '../media.dart';
import '../search/media_search_bar.dart';

part 'media_view.dart';

class MediaPage extends ConsumerStatefulWidget {
  const MediaPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MediaPageState();
}

class _MediaPageState extends ConsumerState<MediaPage> {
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
      key: const Key('__media_page_scaffold_key__'),
      backgroundColor: context.colorScheme.surface,
      extendBody: true,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 0,
        surfaceTintColor: context.colorScheme.primary,
      ),
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: const [
          _MediaAppBar(),
          MediaSearchBar(),
          SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sm)),
          _MediaView(),
        ],
      ),
    );
  }
}

class _MediaView extends ConsumerWidget {
  const _MediaView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueSliverWidget<RealmResults<MediaModel>>(
      key: key,
      value: ref.watch(mediaNotifierProvider),
      data: (data) {
        if (data.isEmpty) {
          return SliverFillRemaining(
            child: Loading(text: S.of(context).noData),
          );
        }
        return MediaView(mediaModels: data);
      },
    );
  }
}

class _MediaAppBar extends StatelessWidget {
  const _MediaAppBar();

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
                '${S.of(context).surgery} ${S.of(context).media}'.titleCase,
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
