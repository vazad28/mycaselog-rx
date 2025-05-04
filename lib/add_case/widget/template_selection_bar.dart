// import 'package:data_package/data_package.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:ui_package/ui_package.dart';

// import '../../core/app_vars.dart';
// import '../add_case.dart';

// class TemplateSelectionBar extends ConsumerWidget {
//   const TemplateSelectionBar({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final templateModel = ref.watch(currentCaseTemplateProvider);

//     final child = SectionHeaderBar(
//       title: 'Template',
//       trailingWidgets: [
//         if (templateModel?.title != null) Text(templateModel!.title!),
//         const SizedBox(width: AppSpacing.md),
//         const Icon(Icons.unfold_more),
//       ],
//     );

//     return GestureDetector(
//       child: child,
//       onTap: () => _openTemplateSelectionSheet(ref, templateModel),
//     );
//   }

//   void _openTemplateSelectionSheet(
//       WidgetRef ref, TemplateModel? templateModel,) {
//     final templates = ref.read(addCaseTemplatesListProvider(templateModel));
//     AppVars.rootContext
//         .showDraggableBottomActionSheet<TemplateModel?>(
//       actions: templates,
//     )
//         .then((templateModel) {
//       ref
//           .watch(currentCaseTemplateProvider.notifier)
//           .onTemplateChange(templateModel);
//     });
//   }
// }
