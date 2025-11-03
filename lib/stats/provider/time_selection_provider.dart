part of './stats_provider.dart';

@Riverpod(keepAlive: true)
class TimeSelectionNotifier extends _$TimeSelectionNotifier {
  static final months = MonthsList.values.names;

  @override
  TimeSelectionState build() {
    final now = DateTime.now();
    final currentYear = now.year.toString();
    final currentMonth = DateFormat('MMM').format(now);

    final firstYearTimestamp =
        ref.watch(dbProvider).casesCollection.firstCaseYear();
    final firstYear = firstYearTimestamp?.format('yyyy');

    final years = (firstYear == null || firstYear == currentYear)
        ? [currentYear]
        : List<String>.generate(
            int.parse(currentYear) - int.parse(firstYear) + 1,
            (i) => (int.parse(firstYear) + i).toString(),
          ).reversed.toList();

    // Set the initial state
    return TimeSelectionState(
      selectedMonth: currentMonth,
      selectedYear: currentYear,
      months: months,
      years: years,
    );
  }

  // updateMonth now accepts a nullable String
  void updateMonth(String? newMonth) {
    state = state.copyWith(
        selectedMonth: newMonth,
        selectedYear: state.selectedYear ?? DateTime.now().year.toString(),);
  }

  // updateYear now accepts a nullable String
  void updateYear(String? newYear) {
    state = state.copyWith(
        selectedYear: newYear,
        selectedMonth: newYear == null ? null : state.selectedMonth,);
  }
}

// The state class now uses nullable Strings
@immutable
class TimeSelectionState {
  const TimeSelectionState({
    required this.selectedMonth,
    required this.selectedYear,
    required this.months,
    required this.years,
  });
  final String? selectedMonth;
  final String? selectedYear;
  final List<String> months;
  final List<String> years;

  TimeSelectionState copyWith({
    String? selectedMonth,
    String? selectedYear,
  }) {
    return TimeSelectionState(
      selectedMonth: selectedMonth,
      selectedYear: selectedYear,
      months: months,
      years: years,
    );
  }
}
