import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/providers/providers.dart';
import '../../core/widgets/template_form_builder.dart';
import '../cases.dart';

class CasesView extends ConsumerWidget {
  const CasesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormBuilderState>();

    final template = ref.watch(casesNotifierProvider.notifier).getTemplate();
    if (template == null) {
      return Center(
        child: Text("No template"),
      );
    }

    final form = DynamicTemplateForm(
      template: template,
      formKey: formKey,
    );

    return Padding(
      padding: EdgeInsetsGeometry.all(AppSpacing.lg),
      child: form,
    );
  }
}
