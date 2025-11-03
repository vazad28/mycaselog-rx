import 'package:flutter/material.dart';

import '../../../../../ui_package.dart';

class BottomActionSheet<T> extends StatelessWidget {
  const BottomActionSheet({
    required this.actions,
    this.layout = SheetLayoutType.list,
    super.key,
    this.title,
    this.subTitle,
    this.trailingButton,
    this.contentPadding,
    this.crossAxisCount,
  });
  final String? title;
  final String? subTitle;
  final List<BottomSheetAction<T>> actions;
  final SheetLayoutType layout;
  final Widget? trailingButton;
  final EdgeInsetsGeometry? contentPadding;
  final int? crossAxisCount;

  @override
  Widget build(BuildContext context) {
    final Widget content = switch (layout) {
      SheetLayoutType.list => _BottomActionSheetListView(
          actions: actions,
          contentPadding: contentPadding,
        ),
      SheetLayoutType.grid => _BottomActionSheetGridView(
          actions: actions,
          contentPadding: contentPadding,
          crossAxisCount: crossAxisCount ??
              (MediaQuery.of(context).size.width / 112).floor(),
        ),
    };

    final Widget header = Row(
      children: [
        if (title != null)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title!,
                  style: context.textTheme.titleMedium.bold,
                ),
                if (subTitle != null)
                  Text(
                    subTitle!,
                    style: context.textTheme.bodySmall,
                  ),
              ],
            ),
          ),
        if (trailingButton != null) trailingButton!,
        IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        header.paddingSymmetric(
            vertical: AppSpacing.sm, horizontal: AppSpacing.md,),
        const SizedBox(height: AppSpacing.sm),
        content,
      ],
    ).paddingSymmetric(horizontal: AppSpacing.sm);
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Layout Widgets
/// ////////////////////////////////////////////////////////////////////
class _BottomActionSheetListView extends StatelessWidget {
  const _BottomActionSheetListView({
    required this.actions,
    this.contentPadding,
  });
  final List<BottomSheetAction> actions;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: actions.length,
      separatorBuilder: (_, __) => const Divider(
        height: 1,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        return _BottomActionSheetListViewTile(action: action);
      },
    );
  }
}

class _BottomActionSheetGridView extends StatelessWidget {
  const _BottomActionSheetGridView({
    required this.actions,
    required this.crossAxisCount,
    this.contentPadding,
  });
  final List<BottomSheetAction> actions;
  final EdgeInsetsGeometry? contentPadding;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: contentPadding,
      itemCount: actions.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        return _BottomActionSheetGridViewTile(action: action);
      },
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Child local widgets
/// ////////////////////////////////////////////////////////////////////
class _BottomActionSheetListViewTile extends StatelessWidget {
  const _BottomActionSheetListViewTile({
    required this.action,
    // ignore: unused_element_parameter
    this.contentPadding =
        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  });

  final BottomSheetAction action;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return ListTile(
      contentPadding: contentPadding,
      title: Text(
        action.title,
        style: textTheme.bodyLarge?.copyWith(
          fontWeight: action.isActive ? FontWeight.bold : FontWeight.normal,
          color: action.isActive ? theme.colorScheme.primary : null,
        ),
      ),
      leading: action.icon != null
          ? CircleAvatar(
              backgroundColor: action.isActive
                  ? theme.colorScheme.primaryContainer
                  : theme.colorScheme.surfaceContainerHigh,
              child: Icon(
                action.icon,
                color: action.isActive
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface,
              ),
            )
          : null,
      subtitle: action.subtitle != null
          ? Text(
              action.subtitle!,
              style: textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          : null,
      onTap: () => Navigator.of(context).pop(action.value),
    );
  }
}

class _BottomActionSheetGridViewTile extends StatelessWidget {
  const _BottomActionSheetGridViewTile({
    required this.action,
  });

  final BottomSheetAction action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () async {
        Navigator.of(context).pop(action.value);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: action.isActive
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.surfaceContainer,
            radius: 24,
            child: Icon(
              action.icon,
              color: action.isActive
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface,
            ),
          ),
          Text(
            action.title,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: action.isActive ? FontWeight.bold : FontWeight.normal,
              color: action.isActive ? theme.colorScheme.primary : null,
            ),
          ),
        ],
      ),
    );
  }
}
