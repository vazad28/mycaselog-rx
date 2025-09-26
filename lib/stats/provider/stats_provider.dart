import 'package:collection/collection.dart';
import 'package:data_package/data_package.dart' hide ChartDataModel;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/enums/app_enums.dart';
import '../../core/providers/providers.dart';
import 'chart_data_model.dart';

part './time_selection_provider.dart';
part './chart_data_provider.dart';
part 'chart_helper.dart';

part '../../generated/stats/provider/stats_provider.g.dart';

mixin StatsMixin {
  double chartHeight(BuildContext context) => MediaQuery.of(context).size.width;
}

// The provider that holds the current page index.
final currentChartPageIndexProvider = StateProvider<int>((ref) => 0);

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@Riverpod(keepAlive: true)
class StatsCasesNotifier extends _$StatsCasesNotifier {
  // The build method automatically re-runs when dependencies change.
  @override
  RealmResults<CaseModel>? build() {
    // 1. WATCH the time selection state
    final timeState = ref.watch(timeSelectionNotifierProvider);

    /// watch for search term and phrase update to redo search
    final searchState = ref.watch(statsSearchNotifierProvider);

    // 2. Safely get the selected month and year
    final selectedMonth = timeState.selectedMonth;
    final selectedYear = timeState.selectedYear;

    int? fromTimestamp;
    int? toTimestamp;

    // Logic to determine the timestamp range
    if (selectedMonth != null && selectedYear != null) {
      // Both month and year are selected, query for that month
      final monthNumber = DateFormat.MMM().parse(selectedMonth).month;
      final yearNumber = int.parse(selectedYear);
      final startDate = DateTime(yearNumber, monthNumber, 1);
      final endDate = DateTime(yearNumber, monthNumber + 1, 0);

      fromTimestamp = startDate.millisecondsSinceEpoch;
      toTimestamp = endDate.millisecondsSinceEpoch;
    } else if (selectedYear != null) {
      // Only year is selected, query for the entire year
      final yearNumber = int.parse(selectedYear);
      final startDate = DateTime(yearNumber, 1, 1);
      final endDate = DateTime(yearNumber, 12, 31, 23, 59, 59);

      fromTimestamp = startDate.millisecondsSinceEpoch;
      toTimestamp = endDate.millisecondsSinceEpoch;
    } else {
      // When both month or year is null, we return all cases
      return getAllCaseModels(searchState);
    }

    // 7. Fetch data from the database using the new timestamps
    final cases =
        getCaseModelsByTimestamp(fromTimestamp, toTimestamp, searchState);

    return cases;
  }

  void searchStats(String params, {String? searchTerm, String? filterClause}) {
    // state = state.copyWith(
    //   searchTerm: searchTerm,
    //   filterClause: filterClause,
    //   currMonth: state.currMonth,
    // );
  }

  RealmResults<CaseModel> getCaseModelsByTimestamp(
    int fromTimestamp,
    int toTimestamp,
    StatsSearchState searchState,
  ) {
    return ref.watch(dbProvider).casesCollection.searchStats(
        fromTimestamp: fromTimestamp,
        toTimestamp: toTimestamp,
        searchTerm: searchState.searchTerm);
  }

  /// if both month and year are null we get all  casemodels
  RealmResults<CaseModel> getAllCaseModels(StatsSearchState searchState) {
    return ref.watch(dbProvider).casesCollection.searchCases(
          searchState.searchTerm,
        );
  }
}

/// ////////////////////////////////////////////////////////////////////
/// Stats search
/// ////////////////////////////////////////////////////////////////////
@immutable
class StatsSearchState {
  const StatsSearchState({
    this.searchTerm = '',
    this.searchPhrase = '',
  });

  final String searchTerm;
  final String searchPhrase;

  StatsSearchState copyWith({
    String? searchTerm,
    String? searchPhrase,
  }) {
    return StatsSearchState(
      searchTerm: searchTerm ?? this.searchTerm,
      searchPhrase: searchPhrase ?? this.searchPhrase,
    );
  }
}

@Riverpod(keepAlive: true)
class StatsSearchNotifier extends _$StatsSearchNotifier {
  @override
  StatsSearchState build() {
    return const StatsSearchState();
  }

  void updateSearchTerm(String searchTerm) {
    state = state.copyWith(searchTerm: searchTerm);
  }

  void updateSearchPhrase(String searchPhrase) {
    state = state.copyWith(searchPhrase: searchPhrase);
  }

  void resetSearch() {}
}
