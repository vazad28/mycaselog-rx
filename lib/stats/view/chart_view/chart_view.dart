import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:ui_package/ui_package.dart';

import '../../stats.dart';

part 'bar_chart.dart';
part 'line_chart.dart';
part 'pi_chart.dart';

class ChartView extends ConsumerStatefulWidget {
  const ChartView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChartViewState();
}

class _ChartViewState extends ConsumerState<ChartView>
    with TickerProviderStateMixin {
  /// index of the chart tabs
  int currentIndex = 0;

  /// Tabs constroller
  late PageController pageController;

  final List<Widget> tabWidgets = const [
    KeepAliveWrapper(key: Key('BarChartTabKey'), child: StatsBarChart()),
    KeepAliveWrapper(key: Key('LineChartTabKey'), child: StatsLineChart()),
    KeepAliveWrapper(key: Key('PieChartTabKey'), child: StatsPieChart()),
  ];

  @override
  void dispose() {
    debugPrint('chatsTab widget is disposed');
    pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    pageController = PageController();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final pageViews = PageView.builder(
      controller: pageController,
      onPageChanged: onPageChanged,
      itemBuilder: (_, index) {
        // index gives you current page position.
        return Padding(
          padding: ChartHelper.chartPadding,
          child: tabWidgets.elementAt(index),
        );
      },
      itemCount: 3, // Can be null
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: ChartHelper.dotsHeight,
          child: DotsIndicator(
            key: const Key('__stats_dots_indicator_key'),
            itemCount: 3,
            controller: pageController,
            color: context.colorScheme.onPrimary,
          ),
        ),
        Expanded(child: pageViews),
      ],
    );
  }

  // ignore: use_setters_to_change_properties
  void onPageChanged(int index) => currentIndex = index;
}
