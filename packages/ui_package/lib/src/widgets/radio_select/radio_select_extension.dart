import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

import '../../../ui_package.dart';

/// Radio select dialog
extension RadioSelectModals on BuildContext {
  Future<T?> openRadioSelectModal<T>({
    required List<RadioSelectOption<T>> options,
    required String title,
    RadioSelectOption<T>? value,
    Widget? footerTrailing,
  }) async {
    final page = RadioSelectModal<T>(
      key: ValueKey(options),
      options: options,
      selectedOption: value == null ? <RadioSelectOption<T>>[] : [value],
      isMultiSelect: false,
      footerTitle: title,
      footerTrailing: footerTrailing,
    );

    final result = await Navigator.of(this).push<RadioSelectOption<T>>(
      PageRouteBuilder(
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SharedAxisTransition(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            transitionType: SharedAxisTransitionType.horizontal,
            child: child,
          );
        },
        fullscreenDialog: true,
        pageBuilder: (BuildContext context, _, __) => page,
      ),
    );

    return result?.value;
  }

  Future<List<T>?> openMultiSelectModal<T>({
    required List<RadioSelectOption<T>> options,
    required String title,
    List<RadioSelectOption<T>>? value,
    Widget? footerTrailing,
  }) async {
    final page = RadioSelectModal<T>(
      key: ValueKey(options),
      options: options,
      selectedOption: value ?? <RadioSelectOption<T>>[],
      isMultiSelect: true,
      footerTitle: title,
      footerTrailing: footerTrailing,
    );

    final result = await Navigator.of(this).push<List<RadioSelectOption<T>>>(
      PageRouteBuilder(
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SharedAxisTransition(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            transitionType: SharedAxisTransitionType.horizontal,
            child: child,
          );
        },
        fullscreenDialog: true,
        pageBuilder: (BuildContext context, _, __) => page,
      ),
    );

    return result?.map((e) => e.value).toList();
  }
}
