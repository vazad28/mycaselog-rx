import 'package:flutter/material.dart';

class ChartDataModel {
  ChartDataModel({
    required this.x,
    required this.y,
    this.barColor,
    this.width,
  });

  final int x;
  final double y;
  final Color? barColor;
  final double? width;
}

// This model will hold the entire list of data points for a chart
class ChartDataListModel {
  ChartDataListModel({
    required this.data,
    this.showTooltips = const [],
    this.barWidth = 10,
    this.maxY = 1,
    this.grouping,
  });
  final List<ChartDataModel> data;
  final List<int> showTooltips;
  final double barWidth;
  final double maxY;
  final String? grouping;
}
