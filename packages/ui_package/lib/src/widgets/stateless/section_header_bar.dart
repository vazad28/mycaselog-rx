import 'package:flutter/material.dart';

class SectionHeaderBar extends StatelessWidget {
  const SectionHeaderBar({
    required this.title,
    super.key,
    this.leadingIcon,
    this.trailingWidgets = const [],
    this.backgroundColor,
  });

  final IconData? leadingIcon;
  final String title;
  final List<Widget> trailingWidgets;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      color:
          backgroundColor ?? Theme.of(context).colorScheme.surfaceContainerHigh,
      height: kMinInteractiveDimension,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 20),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          ...trailingWidgets,
        ],
      ),
    );
  }
}

class TitleWidget extends StatelessWidget {
  const TitleWidget({required this.title, super.key});

  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium,
    );
  }
}
