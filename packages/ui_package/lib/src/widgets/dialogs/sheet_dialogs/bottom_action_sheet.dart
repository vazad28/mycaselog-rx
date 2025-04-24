import 'package:flutter/material.dart';

import 'domain/sheet_model.dart';

class BottomActionSheet<T> extends StatelessWidget {
  final String? title;
  final String? subTitle;
  final List<BottomSheetTileModel<T>> actions;
  final SheetLayoutType layout;
  final VoidCallback? onClose;

  const BottomActionSheet({
    super.key,
    this.title,
    this.subTitle,
    required this.actions,
    required this.layout,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final Widget content = switch (layout) {
      SheetLayoutType.list => _BottomActionSheetListView(actions: actions),
      SheetLayoutType.grid => _BottomActionSheetGridView(actions: actions),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (title != null)
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start, // Align title and subtitle
                    children: [
                      Text(
                        title!,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      if (subTitle != null) // Add subtitle here
                        Text(
                          subTitle!,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall, // Use an appropriate style
                        ),
                    ],
                  ),
                ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: onClose ?? () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          content,
        ],
      ),
    );
  }
}

class _BottomActionSheetListView extends StatelessWidget {
  final List<BottomSheetTileModel> actions;

  const _BottomActionSheetListView({required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: actions.length,
      separatorBuilder: (_, __) => const Divider(
        height: 1,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
        return ListTile(
          title: Text(
            action.title,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: action.isActive ? FontWeight.bold : FontWeight.normal,
              color: action.isActive ? theme.colorScheme.primary : null,
            ),
          ),
          leading: action.icon != null
              ? CircleAvatar(
                  backgroundColor: action.isActive
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.surfaceContainer,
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
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface
                        .withAlpha((0.6 * 255).toInt()),
                  ),
                )
              : null,
          onTap: () async {
            Navigator.of(context).pop(action.value);
          },
        );
      },
    );
  }
}

class _BottomActionSheetGridView extends StatelessWidget {
  final List<BottomSheetTileModel> actions;

  const _BottomActionSheetGridView({required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 8,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final action = actions[index];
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
                  fontWeight:
                      action.isActive ? FontWeight.bold : FontWeight.normal,
                  color: action.isActive ? theme.colorScheme.primary : null,
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
