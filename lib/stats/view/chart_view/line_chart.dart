part of 'chart_view.dart';

class StatsLineChart extends ConsumerWidget {
  const StatsLineChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chartData = ref.watch(chartDataNotifierProvider);
    final timeSelectionState = ref.watch(timeSelectionNotifierProvider);

    if (chartData.data.isEmpty) return const NoChartData();

    final spots =
        chartData.data.map((e) => FlSpot(e.x.toDouble(), e.y)).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LineChart(
        LineChartData(
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: ChartHelper.chartColor,
              barWidth: 3,
              isStrokeCapRound: true,
              belowBarData: BarAreaData(show: false),
            ),
          ],
          minY: 0,
          maxY: chartData.maxY * 1.2,
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                getTitlesWidget: (value, meta) {
                  var titleText = '';
                  if (timeSelectionState.selectedMonth != null &&
                      timeSelectionState.selectedYear != null) {
                    titleText = '${value.toInt()}';
                  } else if (timeSelectionState.selectedYear != null) {
                    final monthNumber = value.toInt();
                    titleText =
                        DateFormat('MMM').format(DateTime(2000, monthNumber));
                  } else {
                    titleText = '${value.toInt()}';
                  }
                  return SideTitleWidget(
                    meta: meta, // Pass axisSide from the meta object
                    space: 4,
                    child:
                        Text(titleText, style: ChartHelper.chartAxisTextStyle),
                  );
                },
              ),
            ),
            leftTitles: ChartHelper.leftTitles,
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
          ),
          gridData: const FlGridData(show: false),
          borderData: ChartHelper.borderData,
        ),
      ),
    );
  }
}
