import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

///
/// Transitions from animation package of flutter
///
Widget sharedAxisTransition(
  Widget child,
  Animation<double> primaryAnimation,
  Animation<double> secondaryAnimation,
) {
  return SharedAxisTransition(
    animation: primaryAnimation,
    secondaryAnimation: secondaryAnimation,
    transitionType: SharedAxisTransitionType.vertical,
    child: child,
  );
}

Widget fadeThroughTransition(
  Widget child,
  Animation<double> primaryAnimation,
  Animation<double> secondaryAnimation,
) {
  return FadeThroughTransition(
    animation: primaryAnimation,
    secondaryAnimation: secondaryAnimation,
    child: child,
  );
}
