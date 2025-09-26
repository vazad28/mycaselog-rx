import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../stats.dart';
import 'chart_view/chart_view.dart';

class StatsView extends ConsumerWidget {
  const StatsView(this.orientation, {super.key});
  final Orientation orientation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return orientation == Orientation.portrait
        ? const StatsBodyPortrait()
        : const StatsBodyLandscape();
  }
}

///
/// Stats body protrait
class StatsBodyPortrait extends StatelessWidget {
  const StatsBodyPortrait({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final availableHeight = constraints.maxHeight;

        /// half of height
        final chartWidgetHeight = availableHeight * 0.5;

        final statCaseViewerHeight =
            chartWidgetHeight - (ChartHelper.timerHeight + AppSpacing.sm);

        final initialChildSize =
            availableHeight == 0 ? 0.0 : statCaseViewerHeight / availableHeight;

        return Stack(
          alignment: AlignmentDirectional.bottomStart,
          children: [
            ColoredBox(
              color: ChartHelper.chartBackgroundColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  VerticalSpacer.sm,
                  SizedBox(
                    height: chartWidgetHeight,
                    child: const ChartView(),
                  ),
                  SizedBox(
                    height: ChartHelper.timerHeight,
                    child: ColoredBox(
                      color: ChartHelper.chartBackgroundColor,
                      child: const TimeSelectorView(),
                    ),
                  ),
                ],
              ),
            ),
            StatsCasesViewer(
              key: const Key('__stats_cases_viewer__'),
              initialChildSize: initialChildSize,
            ),
          ],
        );
      },
    );
  }
}

/// Stats body landscape
class StatsBodyLandscape extends StatelessWidget {
  const StatsBodyLandscape({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final availableHeight = constraints.maxHeight;
        return Container(
          height: availableHeight,
          color: context.colorScheme.primaryContainer,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Expanded(
                child: ChartView(),
              ),
              SizedBox(
                width: ChartHelper.landscapeStatsTimerWidth,
                height: availableHeight,
                child: const TimeSelectorView(),
              ),
            ],
          ),
        );
      },
    );
  }
}
