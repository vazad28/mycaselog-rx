import 'package:flutter/material.dart';

import '../../../ui_package.dart';

class MaterialCardTile extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? footer;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsets? padding;
  // final Color? backgroundColor;
  // final EdgeInsets margin;
  final BorderRadius borderRadius;

  const MaterialCardTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.footer,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.padding,
    // this.margin = const EdgeInsets.all(8),
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    //final isDark = theme.brightness == Brightness.dark;

    final cardContent = Container(
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (subtitle != null) ...[
                    Text(
                      subtitle!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withAlpha(150),
                      ),
                    )
                  ],
                  if (footer != null) ...[
                    const SizedBox(height: 8),
                    footer!,
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 16),
              trailing!,
            ],
          ],
        ),
      ),
    );

    final clickable = onTap != null || onLongPress != null;

    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      child: clickable
          ? InkWell(
              onTap: onTap,
              onLongPress: onLongPress,
              borderRadius: borderRadius,
              child: cardContent,
            )
          : cardContent,
    );
  }
}
