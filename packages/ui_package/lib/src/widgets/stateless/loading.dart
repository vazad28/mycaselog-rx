import 'package:flutter/material.dart';

/// ////////////////////////////////////////////////////////////////////
/// A versatile loading display widget
/// ////////////////////////////////////////////////////////////////////
class Loading extends StatelessWidget {
  const Loading({
    super.key,
    this.text,
    this.style,
    this.showSpinner = false,
    this.inverseColor = false,
    this.child,
  });

  /// Common variant: spinner only
  factory Loading.spinnerOnly({Key? key, bool inverseColor = false}) {
    return Loading(
      key: key,
      showSpinner: true,
      inverseColor: inverseColor,
    );
  }

  /// Common variant: spinner with text
  factory Loading.withText(
    String text, {
    Key? key,
    bool inverseColor = false,
    TextStyle? style,
  }) {
    return Loading(
      key: key,
      text: text,
      showSpinner: true,
      inverseColor: inverseColor,
      style: style,
    );
  }

  /// Common variant: text only
  factory Loading.textOnly(
    String text, {
    Key? key,
    bool inverseColor = false,
    TextStyle? style,
  }) {
    return Loading(
      key: key,
      text: text,
      inverseColor: inverseColor,
      style: style,
    );
  }

  final Widget? child;
  final bool inverseColor;
  final bool showSpinner;
  final TextStyle? style;
  final String? text;

  Widget _buildSpinner(BuildContext context) {
    final spinnerColor = inverseColor
        ? Theme.of(context).colorScheme.surface
        : Theme.of(context).colorScheme.onSurface;

    return CircularProgressIndicator.adaptive(
      valueColor: AlwaysStoppedAnimation<Color>(spinnerColor),
      strokeWidth: 1.5,
    );
  }

  Widget _buildLabel(BuildContext context) {
    final theme = Theme.of(context);
    var textStyle = style ?? theme.textTheme.bodyLarge;
    if (inverseColor) {
      textStyle = textStyle?.copyWith(color: theme.colorScheme.surface);
    }
    return Text(text ?? '', style: style, softWrap: true);
  }

  @override
  Widget build(BuildContext context) {
    final rowChildren = <Widget>[];

    if (child != null) {
      rowChildren.add(child!);
    } else {
      if (showSpinner || (!showSpinner && text == null)) {
        rowChildren.add(_buildSpinner(context));
      }
      if (text != null) {
        rowChildren
          ..add(const SizedBox(width: 16))
          ..add(_buildLabel(context));
      }
    }

    /// we need align so that if parent of this widget has no boundaries
    /// the widget still uses alignment to position it
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 8,
        children: rowChildren,
      ),
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Sliver version of Loading widget
/// ////////////////////////////////////////////////////////////////////
class LoadingSliver extends StatelessWidget {
  const LoadingSliver({
    super.key,
    this.text,
    this.style,
    this.showSpinner = false,
    this.inverseColor = false,
    this.child,
  });

  final Widget? child;
  final bool showSpinner;
  final bool inverseColor;
  final TextStyle? style;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      child: Loading(
        text: text,
        style: style,
        showSpinner: showSpinner,
        inverseColor: inverseColor,
        child: child,
      ),
    );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Showing loading animation in bottom sheet
/// ////////////////////////////////////////////////////////////////////
class LoadingBottomSheet extends StatelessWidget {
  const LoadingBottomSheet({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {}, //prevents taps inside the sheet from popping it
        onVerticalDragStart: (_) {}, //prevents dragging down from popping it
        child: SafeArea(
          child: Container(
            height: kToolbarHeight,
            alignment: Alignment.center,
            child: Loading(
              showSpinner: true,
              text: text ?? 'please wait..',
            ),
          ),
        ),
      ),
    );
  }
}
