import 'package:flutter/material.dart';

class RoundedRect extends StatelessWidget {
  const RoundedRect({
    required this.child,
    this.padding,
    this.radius,
    this.color,
    super.key,
  });
  final Widget child;
  final Color? color;
  final double? radius;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    if (radius == null) {
      return Container(
        padding:
            padding ?? const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        decoration: ShapeDecoration(
          color: color ?? Colors.transparent,
          shape: const StadiumBorder(),
        ),
        child: child,
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius!),
      child: Container(
        color: color ?? Colors.transparent,
        padding:
            padding ?? const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        child: child,
      ),
    );
  }
}
