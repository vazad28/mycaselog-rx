import 'package:flutter/material.dart';

enum SheetLayoutType { list, grid }

class BottomSheetTileModel<T> {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final T value;
  final bool isActive;

  BottomSheetTileModel({
    required this.title,
    this.subtitle,
    this.icon,
    required this.value,
    this.isActive = false,
  });
}
