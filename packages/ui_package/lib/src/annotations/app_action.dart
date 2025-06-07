import 'package:flutter/material.dart';

/// Base class
abstract class AppAction {
  AppAction({
    required this.action,
    required this.title,
    this.isActive = false,
    this.leading,
    this.subTitle,
    this.trailing,
  });

  final bool isActive;
  final dynamic action;
  final Widget? leading;
  final String? subTitle;
  final String? title;
  final Widget? trailing;
}
