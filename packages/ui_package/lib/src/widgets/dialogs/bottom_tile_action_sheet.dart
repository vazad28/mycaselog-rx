import 'package:flutter/material.dart';

enum _SheetLayoutType { list, grid }

class SheetTileAction {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final VoidCallback onTap;
  final bool isActive;

  SheetTileAction({
    required this.title,
    this.subtitle,
    this.icon,
    required this.onTap,
    this.isActive = false,
  });
}

class BottomTileActionSheet extends StatelessWidget {
  final String? title;
  final List<SheetTileAction> actions;
  final _SheetLayoutType _layout;

  const BottomTileActionSheet._({
    super.key,
    this.title,
    required this.actions,
    required _SheetLayoutType layout,
  }) : _layout = layout;

  factory BottomTileActionSheet.list({
    String? title,
    required List<SheetTileAction> actions,
    Key? key,
  }) {
    return BottomTileActionSheet._(
      key: key,
      title: title,
      actions: actions,
      layout: _SheetLayoutType.list,
    );
  }

  factory BottomTileActionSheet.grid({
    String? title,
    required List<SheetTileAction> actions,
    Key? key,
  }) {
    return BottomTileActionSheet._(
      key: key,
      title: title,
      actions: actions,
      layout: _SheetLayoutType.grid,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget content = switch (_layout) {
      _SheetLayoutType.list => _BottomListActionView(actions: actions),
      _SheetLayoutType.grid => _BottomGridActionView(actions: actions),
    };

    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: SafeArea(
        child: Material(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    if (title != null)
                      Expanded(
                        child: Text(
                          title!,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                content,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomListActionView extends StatelessWidget {
  final List<SheetTileAction> actions;

  const _BottomListActionView({required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: actions.length,
      separatorBuilder: (_, __) => const Divider(),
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
            Navigator.of(context).pop();
            await Future.delayed(const Duration(milliseconds: 200));
            action.onTap();
          },
        );
      },
    );
  }
}

class _BottomGridActionView extends StatelessWidget {
  final List<SheetTileAction> actions;

  const _BottomGridActionView({required this.actions});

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
            Navigator.of(context).pop();
            await Future.delayed(const Duration(milliseconds: 200));
            action.onTap();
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
