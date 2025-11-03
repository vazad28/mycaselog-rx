part of './stats_provider.dart';

@Riverpod(keepAlive: true)
class ChartDataNotifier extends _$ChartDataNotifier {
  @override
  ChartDataListModel build() {
    // 1. Watch the CaseModelsNotifierProvider for changes.
    final cases = ref.watch(statsCasesNotifierProvider);
    final timeState = ref.watch(timeSelectionNotifierProvider);

    // 2. Handle the loading and error states of the dependency.
    if (cases == null) {
      // You can return a default loading model or throw an exception.
      return ChartDataListModel(data: []);
    }

    // 3. Group the data by day of the month.
    Map<dynamic, List<CaseModel>> groupedData;
    String? grouping;
    final chartDataPoints = <ChartDataModel>[];

    // Grouping logic based on selected month and year
    if (timeState.selectedMonth != null && timeState.selectedYear != null) {
      // Group by day of the month
      groupedData = groupBy(cases, (caseItem) => caseItem.surgeryD);
      grouping = 'day';
    } else if (timeState.selectedYear != null) {
      // Group by month
      groupedData = groupBy(cases, (caseItem) => caseItem.surgeryM);
      grouping = 'month';
    } else {
      // Group by year (default if only year is available)
      groupedData = groupBy(cases, (caseItem) => caseItem.surgeryY);
      grouping = 'year';
    }

    // Transform grouped data into ChartDataModel
    groupedData.forEach((key, casesForGroup) {
      // Corrected line: Robustly convert the key to an int.
      final xValue = int.tryParse(key.toString()) ?? 0;
      chartDataPoints.add(
        ChartDataModel(
          x: xValue,
          y: casesForGroup.length.toDouble(),
          barColor: ChartHelper.chartColor,
        ),
      );
    });

    // 5. Calculate maxY for the chart's y-axis limit.
    final maxY = chartDataPoints.isNotEmpty
        ? chartDataPoints.map((data) => data.y).max
        : 1.0;

    // 6. Return the final model for the charts.
    return ChartDataListModel(
        data: chartDataPoints, maxY: maxY, grouping: grouping,);
  }
}
