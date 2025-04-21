import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

Route<T> buildSharedAxisDialogRoute<T>({
  required Widget page,
  SharedAxisTransitionType transitionType = SharedAxisTransitionType.scaled,
}) {
  return PageRouteBuilder<T>(
    // ignore: avoid_redundant_argument_values
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SharedAxisTransition(
        animation: animation,
        secondaryAnimation: secondaryAnimation,
        transitionType: transitionType,
        child: child,
      );
    },
    fullscreenDialog: true,
    opaque: false,
  );
}
