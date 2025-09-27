import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:realm/realm.dart';
import 'package:ui_package/ui_package.dart';

import '../../add_note/view/add_note_page.dart';
import '../../core/app_vars.dart';
import '../../core/widgets/async_widgets.dart';
import '../../router/routes/notes_routes.dart';
import '../notes.dart';
import '../search/notes_search_bar.dart';

class NotesPage extends ConsumerStatefulWidget {
  const NotesPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NotesPageState();
}

class _NotesPageState extends ConsumerState<NotesPage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('__notes_page_scaffold_key__'),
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
        slivers: const [
          NotesAppBar(),
          NotesSearchBar(),
          SliverPadding(
            padding: EdgeInsets.all(AppSpacing.sm),
            sliver: _NotesView(),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: ScrollReactiveFabButton(
        _scrollController,
        key: const Key('__notes_page_fab_key__'),
        heroTag: '__add_note_scroll_reactive_fab_button_hero_tag__',
        title: '${S.of(context).add} ${S.of(context).note}',
        onTap: () async {
          await AppVars.rootContext.openAnimationModal<NoteModel?>(
            const AddNotePage(noteID: 'new'),
          );
          //AddNoteRoute().push<void>(context);
        },
      ),
    );
  }
}

class _NotesView extends ConsumerWidget {
  const _NotesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueSliverWidget<RealmResults<NoteModel>>(
      key: key,
      value: ref.watch(notesNotifierProvider),
      data: (data) {
        if (data.isEmpty) {
          return const SliverFillRemaining(
            child: Loading(
              text: 'No notes',
            ),
          );
        }
        return NotesView(
          noteModels: data,
        );
      },
    );
  }
}
