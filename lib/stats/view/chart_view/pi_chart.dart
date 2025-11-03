part of 'chart_view.dart';

class StatsPieChart extends ConsumerWidget {
  const StatsPieChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chartData = ref.watch(chartDataNotifierProvider);
    final timeSelectionState = ref.watch(timeSelectionNotifierProvider);

    if (chartData.data.isEmpty) return const NoChartData();

    final factor = 250 ~/ chartData.data.length;

    final sections = chartData.data.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;

      var titleText = '';
      if (timeSelectionState.selectedMonth != null &&
          timeSelectionState.selectedYear != null) {
        titleText = '${item.x}';
      } else if (timeSelectionState.selectedYear != null) {
        titleText = DateFormat('MMM').format(DateTime(2000, item.x));
      } else {
        titleText = '${item.x}';
      }

      return PieChartSectionData(
        color: context.colorScheme.onPrimary.withAlpha(255 - factor * index),
        value: item.y,
        title: titleText,
        radius: 50,
        titleStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: context.colorScheme.primary,),
      );
    }).toList();

    return SizedBox(
      height: 250,
      child: PieChart(
        PieChartData(
          sections: sections,
          sectionsSpace: 2,
          centerSpaceRadius: 40,
        ),
      ),
    );
  }
}
