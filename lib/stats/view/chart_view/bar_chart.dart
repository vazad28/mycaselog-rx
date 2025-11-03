part of 'chart_view.dart'; // The provider with time selection state

class StatsBarChart extends ConsumerWidget with StatsMixin {
  const StatsBarChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chartData = ref.watch(chartDataNotifierProvider);
    final timeSelectionState = ref.watch(timeSelectionNotifierProvider);

    if (chartData.data.isEmpty) return const NoChartData();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: chartData.maxY * 1.2,
          barTouchData: const BarTouchData(
              enabled: false,), // Disable tooltips for a clean look
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  var titleText = '';
                  // Determine the x-axis title based on the grouping
                  if (timeSelectionState.selectedMonth != null &&
                      timeSelectionState.selectedYear != null) {
                    // Grouping by day
                    titleText = '${value.toInt()}';
                  } else if (timeSelectionState.selectedYear != null) {
                    // Grouping by month, format the month number to a name
                    final monthNumber = value.toInt();
                    titleText =
                        DateFormat('MMM').format(DateTime(2000, monthNumber));
                  } else {
                    // Grouping by year
                    titleText = '${value.toInt()}';
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      titleText,
                      style: ChartHelper.chartAxisTextStyle,
                    ),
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
          barGroups: chartData.data.map((item) {
            return BarChartGroupData(
              x: item.x,
              barRods: [
                BarChartRodData(
                  toY: item.y,
                  color: item.barColor,
                  width: 15,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
