import 'package:flutter/material.dart';

class FabButton extends StatelessWidget {
  const FabButton({
    required this.onPressed,
    this.icon = Icons.add,
    this.roundedCorner = true,
    this.fillColor,
    this.onColor,
    this.constraints,
    super.key,
  });

  final VoidCallback onPressed;
  final IconData icon;
  final Color? fillColor;
  final Color? onColor;
  final bool roundedCorner;
  final BoxConstraints? constraints;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onPressed,
      padding: const EdgeInsets.all(kFloatingActionButtonMargin),
      fillColor: fillColor ?? Theme.of(context).colorScheme.primaryContainer,
      elevation: 6,
      constraints:
          constraints ?? const BoxConstraints(minWidth: 36, minHeight: 36),
      shape: roundedCorner
          ? const CircleBorder()
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kFloatingActionButtonMargin),
            ),
      child: Icon(
        icon,
        color: onColor ?? Theme.of(context).colorScheme.onPrimaryContainer,
      ),
    );
  }
}
