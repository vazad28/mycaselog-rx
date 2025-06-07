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

extension DismissibleX on Widget {
  Widget withDismissible(
    BuildContext context, {
    required Key key,
    //required Future<bool?> Function()? confirmDismiss,
    required void Function() onDismissed,
    Color backgroundColor = Colors.red,
    Icon backgroundIcon = const Icon(Icons.delete, color: Colors.white),
  }) {
    return Dismissible(
      key: key,
      direction: DismissDirection.endToStart,
      background: Container(
        color: backgroundColor,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: backgroundIcon,
      ),
      confirmDismiss: (_) {
        return showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete'),
            content: const Text('Are you sure you want to delete this item?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) => onDismissed(),
      child: this,
    );
  }
}
