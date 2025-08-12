part of './chart_views.dart';

class StatsLineChart extends ConsumerWidget {
  const StatsLineChart({super.key});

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

    final spots =
        chartData.data.map((e) => FlSpot(e.x.toDouble(), e.y)).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: LineChart(
        LineChartData(
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: Theme.of(context).primaryColor,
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
                  String titleText = '';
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
        ),
      ),
    );
  }
}
