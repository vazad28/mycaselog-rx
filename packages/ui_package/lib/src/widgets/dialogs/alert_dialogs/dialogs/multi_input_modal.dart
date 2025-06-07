import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../widgets.dart';
import '../widgets/multi_input_fields.dart';

class MultiInputModal extends StatelessWidget {
  MultiInputModal({
    required this.dialogModels,
    super.key,
    this.title,
    this.cancelActionText,
    this.defaultActionText,
    this.useRootNavigator = false,
  })  : assert(dialogModels.length <= 3, 'More than 3 fields break UI'),
        isCupertino = !kIsWeb && Platform.isIOS;

  final List<InputDialogModel> dialogModels;
  final String? title;
  final String? cancelActionText;
  final String? defaultActionText;
  final bool useRootNavigator;
  final bool isCupertino;

  final _formKey = GlobalKey<FormState>();

  void _submitForm(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      final valuesMap = dialogModels.fold<Map<String, dynamic>>(
        {},
        (previousValue, element) =>
            previousValue..[element.label] = element.value,
      );

      Navigator.of(context).pop(valuesMap);
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonRow = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FabButton(
          icon: Icons.close,
          fillColor: Theme.of(context).colorScheme.surfaceContainer,
          onColor: Theme.of(context).colorScheme.onSurface,
          onPressed: () => Navigator.of(context).pop(),
        ),
        const SizedBox(width: AppSpacing.xlg),
        FabButton(
          icon: Icons.check,
          onPressed: () => _submitForm(context),
        ),
      ],
    );

    final form = Form(
      key: _formKey,
      child: MultiInputFields(
        dialogModels: dialogModels,
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xlg,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (title != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                        child: Text(
                          title!,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    form,
                    const Divider(height: AppSpacing.xxlg),
                    buttonRow,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
