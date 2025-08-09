import 'package:flutter/material.dart';

enum SheetLayoutType { list, grid }

@immutable
class BottomSheetAction<T> {
  const BottomSheetAction({
    required this.title,
    required this.value,
    this.subtitle,
    this.icon,
    this.isActive = false,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final T value;
  final bool isActive;
}
