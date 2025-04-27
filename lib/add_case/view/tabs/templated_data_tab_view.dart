import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../../core/app_vars.dart';
import '../../../core/widgets/async_widgets.dart';
import '../../add_case.dart';
import '../../widget/template_selection_bar.dart';

part '../forms/templated_data_form.dart';

class TemplateDataTabView extends StatelessWidget {
  const TemplateDataTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TemplateSelectionBar(),
        Divider(
          height: 0.5,
          color: context.colorScheme.primaryContainer,
        ),
        VerticalSpacer.sm,
        const TemplatedDataForm(),
      ],
    );
  }
}

// class SelectTemplateBar extends ConsumerWidget {
//   const SelectTemplateBar({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currCaseTemplate = ref.watch(currentCaseTemplateProvider);

//     final Widget child = InkWell(
//       onTap: () {
//         /// on Open select template
//         context.openDraggableBottomSheet<TemplateModel?>(
//           builder: (_) => SelectTemplateBottomSheet(currCaseTemplate),
//           offset: 0.8,
//         );
//       },
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: <Widget>[
//           const SizedBox(width: 16),
//           Text(
//             S.of(context).template.titleCase,
//             style: context.textTheme.bodyMedium,
//           ),
//           Expanded(
//             child: Text(
//               (currCaseTemplate?.title ?? S.of(context).select),
//               textAlign: TextAlign.end,
//               overflow: TextOverflow.fade,
//               style: context.textTheme.titleMedium,
//             ),
//           ),
//           const SizedBox(width: 8),
//           const Icon(Icons.unfold_more),
//           const SizedBox(width: 8),
//         ],
//       ),
//     );

//     return ColoredBox(
//       color: context.colorScheme.inversePrimary,
//       child: SizedBox(
//         height: kMinInteractiveDimension,
//         child: child,
//       ),
//     );
//   }
// }
