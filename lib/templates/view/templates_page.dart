import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';
import '../../router/app_router.gr.dart';
import '../templates.dart';

@RoutePage()
class TemplatesPage extends ConsumerStatefulWidget {
  const TemplatesPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TemplatesPageState();
}

class _TemplatesPageState extends ConsumerState<TemplatesPage> {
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
        appBar: AppBar(
          title: Text(S.of(context).template.pluralize()),
          bottom: const TemplatesBottomAppBar(),
        ),
        body: AsyncValueWidget(
          value: ref.watch(templatesNotifierProvider),
          data: (templateModels) {
            if (templateModels.isEmpty) {
              return Loading.textOnly(S.of(context).noData);
            }

            return ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: templateModels.length,
              itemBuilder: (_, index) => TemplateListTile(
                templateModel: templateModels.elementAt(index),
              ).paddingOnly(bottom: AppSpacing.md),
            );
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: ScrollReactiveFabButton(
          _scrollController,
          key: const Key('__add_template_fab_button_key__'),
          title: S.of(context).addTemplate,
          onTap: () => context.router.push(AddTemplateRoute(
                  existingTemplate: TemplateModelX.zero(
                      userID: ref.read(authUserProvider).id))
              // onTap: () => context.openModalBottomSheet<void>(
              //   builder: (ctx) => TemplatesBottomSheetWidget(
              //     addNewTemplate: () {
              //       AddTemplateRoute(AddTemplateRoute.newItemParam)
              //           .push<void>(context);
              //     },
              //     addSharedTemplate: () {
              //       _showSpecialitySelectionSheet(context).then((speciality) {
              //         if (speciality != null && context.mounted) {
              //           SharedTemplatesRoute(speciality).push<void>(context);
              //         }
              //       });
              //     },
              //   ),
              // ),
              ),
        ));
  }
}
