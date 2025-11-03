import 'package:flutter/material.dart';

import '../widgets/widgets.dart';

extension TappableExtension on Widget {
  Widget tappable(
    BuildContext context, {
    void Function()? onTap,
    void Function()? onDoubleTap,
    void Function()? onLongPress,
    bool rounded = false,
    double borderRadius = 12.0,
    bool bottomBorder = false,
    Color? borderColor,
    Color? splashColor,
    Color? highlightColor,
    EdgeInsetsGeometry margin = const EdgeInsets.symmetric(
        vertical: AppSpacing.xs, horizontal: AppSpacing.sm,),
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(
        vertical: AppSpacing.xs, horizontal: AppSpacing.xs,),
  }) {
    final theme = Theme.of(context);

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: rounded ? BorderRadius.circular(borderRadius) : null,
        border: bottomBorder
            ? Border(
                bottom: BorderSide(
                  color:
                      borderColor ?? theme.colorScheme.onSurface.withAlpha(100),
                  width: 0.5,
                ),
              )
            : (rounded
                ? Border.all(
                    color: borderColor ??
                        theme.colorScheme.onSurface.withAlpha(100),
                    width: 0.5,
                  )
                : null),
      ),
      clipBehavior: rounded ? Clip.antiAlias : Clip.none,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onDoubleTap: onDoubleTap,
          onLongPress: onLongPress,
          borderRadius: rounded ? BorderRadius.circular(borderRadius) : null,
          splashColor: splashColor,
          highlightColor: highlightColor,
          child: Padding(
            padding: padding,
            child: this,
          ),
        ),
      ),
    );
  }
}

extension DismissibleX on Widget {
  Widget withDismissible(
    BuildContext context, {
    required Key key,
    required void Function() onDismissed,
    Future<bool?> Function(DismissDirection)? confirmDismiss,
    Color backgroundColor = Colors.red,
    Icon backgroundIcon = const Icon(Icons.delete, color: Colors.white),
  }) {
    return Dismissible(
      key: key,
      direction: DismissDirection.endToStart,
      background: Container(
        color: backgroundColor,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: backgroundIcon,
      ),
      confirmDismiss: confirmDismiss,
      onDismissed: (_) => onDismissed(),
      child: this,
    );
  }
}
