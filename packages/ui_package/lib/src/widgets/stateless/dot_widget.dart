import 'package:flutter/material.dart';

class DotWidget extends StatelessWidget {
  const DotWidget({super.key, this.width = 6.0, this.radius = 1});

  final double radius;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Container(
        width: radius,
        height: radius,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class TargetShapeCircle extends StatelessWidget {
  const TargetShapeCircle({super.key, this.padding, this.color});

  final Color? color;
  final double? padding;

  @override
  Widget build(BuildContext context) {
    return CircleWidget(
      color: Theme.of(context).colorScheme.surface,
      padding: padding ?? 0.0,
      child: Icon(
        Icons.circle,
        color: color ?? Theme.of(context).colorScheme.surfaceContainerHighest,
        size: 16,
      ),
    );
  }
}

class CircleWidget extends StatelessWidget {
  const CircleWidget({
    required this.child,
    super.key,
    this.color,
    this.padding = 0.0,
  });

  final Color? color;
  final double padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(padding),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color ?? Theme.of(context).colorScheme.surfaceContainerHighest,
          shape: BoxShape.circle,
        ),
        child: child,
      ),
    );
  }
}
