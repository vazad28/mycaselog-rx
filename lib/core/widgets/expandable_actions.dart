import 'package:flutter/material.dart';

/// Model class for expandable action items
class ExpandableActionItem {
  const ExpandableActionItem({
    required this.onTap,
    this.collapseOnSelect = false,
    this.icon,
    this.iconBuilder,
    this.tooltip,
  }) : assert(
          icon != null || iconBuilder != null,
          'Either icon or iconBuilder must be provided.',
        );

  final Widget Function(BuildContext)? iconBuilder;
  final Widget? icon;
  final VoidCallback onTap;
  final bool collapseOnSelect;
  final String? tooltip;

  Widget buildIcon(BuildContext context) =>
      iconBuilder != null ? iconBuilder!(context) : icon!;
}

/// Controller class for managing the state of expandable actions
class ExpandableActionsController extends ValueNotifier<bool> {
  ExpandableActionsController({bool initialExpanded = false})
      : super(initialExpanded);

  void expand() => value = true;
  void collapse() => value = false;
  void toggle() => value = !value;
}

/// Widget class for displaying expandable actions
class ExpandableActions extends StatelessWidget {
  const ExpandableActions({
    required this.controller,
    required this.actions,
    super.key,
    this.collapsedIcon = Icons.more_horiz,
    this.closeIcon = Icons.close,
  });

  final ExpandableActionsController controller;
  final List<ExpandableActionItem> actions;
  final IconData collapsedIcon;
  final IconData closeIcon;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: controller,
      builder: (context, isExpanded, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) =>
              FadeTransition(opacity: animation, child: child),
          child: isExpanded
              ? Row(
                  key: const ValueKey('expanded'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final action in actions)
                      IconButton(
                        icon: action.buildIcon(context),
                        tooltip: action.tooltip,
                        onPressed: () {
                          action.onTap();
                          if (action.collapseOnSelect) controller.collapse();
                        },
                      ),
                    IconButton(
                      icon: Icon(closeIcon),
                      tooltip: 'Close',
                      onPressed: controller.collapse,
                    ),
                  ],
                )
              : IconButton(
                  key: const ValueKey('collapsed'),
                  icon: Icon(collapsedIcon),
                  tooltip: 'More',
                  onPressed: controller.toggle,
                ),
        );
      },
    );
  }
}
