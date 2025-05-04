import 'package:flutter/material.dart';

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
    EdgeInsetsGeometry margin =
        const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    EdgeInsetsGeometry padding =
        const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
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
