import 'package:flutter/material.dart';

enum BorderSides { all, bottom } // Extended if needed

/// A customizable card widget that supports elevated, outlined, and bordered styles.
///
/// Use [MaterialCard.elevated] for a card with elevation, [MaterialCard.outlined]
/// for a card with a full border, or [MaterialCard.bordered] for a card with
/// a bottom border only.
class MaterialCard extends StatelessWidget {
  static const _kThinBorderWidth = 0.5;
  static const _kCardRadius = 12.0;
  static const _kCardPadding =
      EdgeInsets.symmetric(vertical: 8, horizontal: 16);

  /// Creates a customizable card with the specified properties.
  const MaterialCard({
    required this.child,
    super.key,
    this.backgroundColor,
    this.elevation = 0.0,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.clipBehavior = Clip.antiAlias,
    this.padding = _kCardPadding,
    this.outsidePadding = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
    this.borderRadius = _kCardRadius,
    this.borderColor,
    this.borderWidth = _kThinBorderWidth,
    this.materialType = MaterialType.card,
    this.borderSides = BorderSides.all,
    this.showOutline = false,
  })  : assert(elevation >= 0, 'Elevation must be non-negative'),
        assert(borderWidth >= 0, 'Border width must be non-negative'),
        assert(borderRadius >= 0, 'Border radius must be non-negative');

  /// Creates an elevated card with a shadow effect.
  factory MaterialCard.elevated({
    required Widget child,
    Key? key,
    Color? backgroundColor,
    double elevation = 1.0,
    VoidCallback? onTap,
    VoidCallback? onDoubleTap,
    VoidCallback? onLongPress,
    Clip clipBehavior = Clip.antiAlias,
    EdgeInsets padding = _kCardPadding,
    EdgeInsets outsidePadding = EdgeInsets.zero,
    EdgeInsets margin = EdgeInsets.zero,
    double borderRadius = _kCardRadius,
    Color? borderColor,
    double borderWidth = _kThinBorderWidth,
  }) =>
      MaterialCard(
        key: key,
        child: child,
        backgroundColor: backgroundColor,
        elevation: elevation,
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        onLongPress: onLongPress,
        clipBehavior: clipBehavior,
        padding: padding,
        outsidePadding: outsidePadding,
        margin: margin,
        borderRadius: borderRadius,
        borderColor: borderColor,
        borderWidth: borderWidth,
        materialType: MaterialType.card,
        borderSides: BorderSides.all,
        showOutline: false,
      );

  /// Creates an outlined card with a full border.
  factory MaterialCard.outlined({
    required Widget child,
    Key? key,
    Color? backgroundColor,
    double elevation = 0.0,
    VoidCallback? onTap,
    VoidCallback? onDoubleTap,
    VoidCallback? onLongPress,
    Clip clipBehavior = Clip.antiAlias,
    EdgeInsets padding = _kCardPadding,
    EdgeInsets outsidePadding = EdgeInsets.zero,
    EdgeInsets margin = EdgeInsets.zero,
    double borderRadius = _kCardRadius,
    Color? borderColor,
    double borderWidth = _kThinBorderWidth,
  }) =>
      MaterialCard(
        key: key,
        child: child,
        backgroundColor: backgroundColor,
        elevation: elevation,
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        onLongPress: onLongPress,
        clipBehavior: clipBehavior,
        padding: padding,
        outsidePadding: outsidePadding,
        margin: margin,
        borderRadius: borderRadius,
        borderColor: borderColor,
        borderWidth: borderWidth,
        materialType: backgroundColor == null
            ? MaterialType.transparency
            : MaterialType.canvas,
        borderSides: BorderSides.all,
        showOutline: true,
      );

  /// Creates a bordered card with a bottom border only.
  factory MaterialCard.bordered({
    required Widget child,
    Key? key,
    Color? backgroundColor,
    double elevation = 0.0,
    VoidCallback? onTap,
    VoidCallback? onDoubleTap,
    VoidCallback? onLongPress,
    Clip clipBehavior = Clip.antiAlias,
    EdgeInsets padding = _kCardPadding,
    EdgeInsets outsidePadding = EdgeInsets.zero,
    EdgeInsets margin = EdgeInsets.zero,
    double borderRadius = 0,
    Color? borderColor,
    double borderWidth = _kThinBorderWidth,
  }) =>
      MaterialCard(
        key: key,
        child: child,
        backgroundColor: backgroundColor,
        elevation: elevation,
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        onLongPress: onLongPress,
        clipBehavior: clipBehavior,
        padding: padding,
        outsidePadding: outsidePadding,
        margin: margin,
        borderRadius: borderRadius,
        borderColor: borderColor,
        borderWidth: borderWidth,
        materialType: backgroundColor == null
            ? MaterialType.transparency
            : MaterialType.canvas,
        borderSides: BorderSides.bottom,
        showOutline: true,
      );

  /// The child widget displayed inside the card.
  final Widget child;

  /// The background color of the card.
  final Color? backgroundColor;

  /// The elevation of the card, creating a shadow effect.
  final double elevation;

  /// Callback for tap events.
  final VoidCallback? onTap;

  /// Callback for doible tap events.
  final VoidCallback? onDoubleTap;

  /// Callback for long press events.
  final VoidCallback? onLongPress;

  /// The clip behavior for the card's content.
  final Clip clipBehavior;

  /// The internal padding around the child.
  final EdgeInsets padding;

  /// The external padding outside the card.
  final EdgeInsets outsidePadding;

  /// The margin around the card.
  final EdgeInsets margin;

  /// The radius of the card's corners.
  final double borderRadius;

  /// The color of the card's border.
  final Color? borderColor;

  /// The width of the card's border.
  final double borderWidth;

  /// The material type used for the card.
  final MaterialType materialType;

  /// Whether to show the card's outline.
  final bool showOutline;

  /// The sides of the card that should have a border.
  final BorderSides borderSides;

  ShapeBorder? _getBorder(BuildContext context) {
    if (borderSides == BorderSides.all) {
      return RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: showOutline
            ? BorderSide(
                width: borderWidth,
                color: borderColor ?? Theme.of(context).colorScheme.outline,
              )
            : BorderSide.none,
      );
    }
    return null;
  }

  BoxDecoration? _getContainerDecoration(BuildContext context) {
    if (borderSides == BorderSides.bottom) {
      return BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: borderWidth,
            color: borderColor ?? Theme.of(context).colorScheme.outline,
          ),
        ),
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final widget = Material(
      clipBehavior: clipBehavior,
      type: materialType,
      color: backgroundColor,
      elevation: elevation,
      shape: _getBorder(context),
      child: onTap != null
          ? InkWell(
              onTap: onTap,
              onDoubleTap: onDoubleTap,
              onLongPress: onLongPress,
              child: Padding(padding: padding, child: child),
            )
          : Padding(padding: padding, child: child),
    );

    return Container(
      margin: margin,
      padding: outsidePadding,
      decoration: _getContainerDecoration(context),
      child: widget,
    );
  }
}

/// A tile widget for displaying a title and subtitle in a card, with optional leading and trailing widgets.
///
/// Typically used as the [child] of a [MaterialCard].
// class MaterialCardTile extends StatelessWidget {
//   /// Creates a tile with a title, subtitle, and optional leading/trailing widgets.
//   const MaterialCardTile({
//     required this.title,
//     required this.subTitle,
//     super.key,
//     this.leading,
//     this.trailing,
//     this.spacing = 4.0,
//   });

//   /// The main title text.
//   final String title;

//   /// The subtitle text.
//   final String subTitle;

//   /// An optional widget to display before the title.
//   final Widget? leading;

//   /// An optional widget to display after the subtitle.
//   final Widget? trailing;

//   /// The spacing between elements in the tile.
//   final double spacing;

//   @override
//   Widget build(BuildContext context) {
//     final textTheme = Theme.of(context).textTheme;
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         if (leading != null) ...[
//           leading!,
//           SizedBox(width: spacing),
//         ],
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const SizedBox(height: 6),
//               Text(title, style: textTheme.titleLarge),
//               SizedBox(height: spacing),
//               Text(subTitle, style: textTheme.bodyMedium),
//               const SizedBox(height: 8),
//             ],
//           ),
//         ),
//         if (trailing != null) ...[
//           SizedBox(width: spacing),
//           trailing!,
//         ],
//       ],
//     );
//   }
// }
