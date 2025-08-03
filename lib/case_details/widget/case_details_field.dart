import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

class CaseDetailsField extends StatelessWidget {
  const CaseDetailsField({
    super.key,
    this.onTap,
    this.label,
    this.value,
    this.suffix,
  });

  final String? label;
  final VoidCallback? onTap;
  final String? suffix;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: context.inputDecorOutline(
        labelText: label,
        suffix: Text(suffix ?? ''),
        hintText: (value?.isEmpty ?? true) ? 'no data' : null,
        enabled: false,
      ),
      child: Text(value ?? '', style: Theme.of(context).textTheme.titleMedium),
    ).paddingAll(6);
  }
}
