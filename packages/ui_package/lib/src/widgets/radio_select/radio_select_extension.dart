import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

import '../../../ui_package.dart';

/// Radio select dialog
extension RadioSelectModals on BuildContext {
  Future<String?> openRadioSelectModal({
    required List<RadioSelectOption> options,
    required String title,
    RadioSelectOption? value,
    Widget? footerTrailing,
  }) async {
    final page = RadioSelectModal(
      key: ValueKey(options),
      options: options,
      selectedOption: value == null ? <RadioSelectOption>[] : [value],
      isMultiSelect: false,
      footerTitle: title,
      footerTrailing: footerTrailing,
    );

    final result = await Navigator.of(this).push<RadioSelectOption>(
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

  Future<List<String>?> openMultiSelectModal({
    required List<RadioSelectOption> options,
    required String title,
    List<RadioSelectOption>? value,
    Widget? footerTrailing,
  }) async {
    final page = RadioSelectModal(
      key: ValueKey(options),
      options: options,
      selectedOption: value ?? <RadioSelectOption>[],
      isMultiSelect: true,
      footerTitle: title,
      footerTrailing: footerTrailing,
    );

    final result = await Navigator.of(this).push<List<RadioSelectOption>>(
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
