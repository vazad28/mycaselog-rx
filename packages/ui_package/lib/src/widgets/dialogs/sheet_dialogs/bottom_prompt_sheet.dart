import 'package:flutter/material.dart';

enum BottomPromptButtonType { filled, outlined, text }

class BottomPromptSheet extends StatelessWidget {
  const BottomPromptSheet({
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
    super.key,
    this.icon,
    this.buttonType = BottomPromptButtonType.filled,
    this.showDismiss = false,
    this.onDismiss,
  });

  final Widget? icon;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;
  final BottomPromptButtonType buttonType;

  final bool showDismiss;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isSmall = mediaQuery.size.height < 600;

    return Padding(
      padding: mediaQuery.viewInsets, // handle keyboard if open
      child: Container(
        padding:
            EdgeInsets.fromLTRB(24, isSmall ? 24 : 32, 24, isSmall ? 16 : 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showDismiss)
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: onDismiss ?? () => Navigator.of(context).pop(),
                ),
              ),
            if (icon != null) ...[
              CircleAvatar(
                radius: 32,
                child: icon,
              ),
              const SizedBox(height: 16),
            ],
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildButton(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context) {
    final style = switch (buttonType) {
      BottomPromptButtonType.filled => FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      BottomPromptButtonType.outlined => OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      BottomPromptButtonType.text => TextButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
        ),
    };

    return switch (buttonType) {
      BottomPromptButtonType.filled => FilledButton(
          onPressed: onPressed,
          style: style,
          child: Text(buttonText),
        ),
      BottomPromptButtonType.outlined => OutlinedButton(
          onPressed: onPressed,
          style: style,
          child: Text(buttonText),
        ),
      BottomPromptButtonType.text =>
        TextButton(onPressed: onPressed, style: style, child: Text(buttonText)),
    };
  }
}
