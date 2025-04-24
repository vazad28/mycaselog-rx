import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

import '../../ui_package.dart';

/// Radio select dialog
extension RadioSelectModals on BuildContext {
  Future<String?> openRadioSelectModal({
    RadioSelectOption? value,
    required List<RadioSelectOption> items,
    required String title,
    Widget? action,
  }) async {
    final page = RadioSelectModal(
      options: items,
      selected: value == null ? <RadioSelectOption>[] : [value],
      isMultiSelect: false,
      footerTitle: title,
      footerAction: action,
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

  Future<List<String>?> openMultiSelectDialog({
    List<RadioSelectOption>? value,
    required List<RadioSelectOption> items,
    required String title,
    Widget? action,
  }) async {
    final page = RadioSelectModal(
      options: items,
      selected: value == null ? <RadioSelectOption>[] : value,
      isMultiSelect: true,
      footerTitle: title,
      footerAction: action,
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
