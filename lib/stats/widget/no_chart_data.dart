import 'package:flutter/material.dart';

import '../stats.dart';

class NoChartData extends StatelessWidget with StatsMixin {
  const NoChartData({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: chartHeight(context),
      child: const Center(child: Text('No chart data available.')),
    );
  }
}
