part of './chart_views.dart'; // The provider with time selection state

class StatsBarChart extends ConsumerWidget {
  const StatsBarChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chartData = ref.watch(chartDataNotifierProvider);
    final timeSelectionState = ref.watch(timeSelectionNotifierProvider);

    if (chartData.data.isEmpty) {
      return const SizedBox(
        height: 250,
        child: Center(child: Text('No chart data available.')),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: chartData.maxY * 1.2,
          barTouchData:
              BarTouchData(enabled: false), // Disable tooltips for a clean look
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  String titleText = '';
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
                    padding: const EdgeInsets.only(top: 8.0),
                    child:
                        Text(titleText, style: const TextStyle(fontSize: 12)),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  return Text(value.toInt().toString(),
                      style: const TextStyle(fontSize: 12));
                },
              ),
            ),
            topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(
            show: true,
            border: const Border(
              bottom: BorderSide(color: Colors.grey, width: 1),
              left: BorderSide(color: Colors.grey, width: 1),
            ),
          ),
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
