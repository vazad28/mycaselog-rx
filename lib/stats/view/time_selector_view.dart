import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../stats.dart';

class TimeSelectorView extends ConsumerStatefulWidget {
  const TimeSelectorView({super.key});

  @override
  ConsumerState<TimeSelectorView> createState() => _TimeSelectorViewState();
}

class _TimeSelectorViewState extends ConsumerState<TimeSelectorView> {
  final _monthsScrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      final timeSelection = ref.read(timeSelectionNotifierProvider);
      final selectedMonth = timeSelection.selectedMonth;
      final selectedMonthIndex = selectedMonth == null
          ? -1
          : timeSelection.months.indexOf(selectedMonth);

      if (selectedMonthIndex != -1) {
        // Animate the scroll after the provider is initialized
        const buttonWidth = 75.0;
        const padding = 4.0;
        final scrollOffset = selectedMonthIndex * (buttonWidth + padding);

        _monthsScrollController.animateTo(
          scrollOffset,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
    });
  }

  @override
  void dispose() {
    // No disposer to call for ref.listen
    _monthsScrollController.dispose();
    super.dispose();
  }

  // The rest of the widget's build method remains the same
  @override
  Widget build(BuildContext context) {
    final timeSelectionState = ref.watch(timeSelectionNotifierProvider);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          SingleChildScrollView(
            controller: _monthsScrollController,
            scrollDirection: Axis.horizontal,
            child: Row(
              children: timeSelectionState.months.map((month) {
                final isSelected = timeSelectionState.selectedMonth == month;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: OutlinedButton(
                    onPressed: () {
                      // **TOGGLE LOGIC**: If selected, set to null; otherwise, set to the month.
                      final newMonth = isSelected ? null : month;
                      ref
                          .watch(timeSelectionNotifierProvider.notifier)
                          .updateMonth(newMonth);
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor:
                          isSelected ? theme.primaryColor : Colors.transparent,
                    ),
                    child: Text(
                      month,
                      style: TextStyle(
                        color: isSelected
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: timeSelectionState.years.map((year) {
                final isSelected = timeSelectionState.selectedYear == year;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: OutlinedButton(
                    onPressed: () {
                      // **TOGGLE LOGIC**: If selected, set to null; otherwise, set to the year.
                      final newYear = isSelected ? null : year;
                      ref
                          .watch(timeSelectionNotifierProvider.notifier)
                          .updateYear(newYear);
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor:
                          isSelected ? theme.primaryColor : Colors.transparent,
                    ),
                    child: Text(
                      year,
                      style: TextStyle(
                        color: isSelected
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
