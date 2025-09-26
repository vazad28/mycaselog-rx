part of './stats_provider.dart';

class ChartHelper {
  static const double dotsHeight = 8;
  static const double landscapeStatsTimerWidth = 224;
  static const double timerHeight = kMinInteractiveDimension * 2;
  static const EdgeInsets chartPadding =
      EdgeInsets.only(left: 8, top: 16, right: 16, bottom: 16);
  static const Duration chartsAnimSwapDuration = Duration(milliseconds: 500);
  static const Curve chartsAnimSwapCurve = Curves.easeInCubic;

  static ColorScheme get _colorScheme => AppVars.rootContext.colorScheme;

  static Color get chartColor => _colorScheme.primaryContainer;
  static Color get chartMarkerColor => _colorScheme.surfaceContainerHigh;
  static Color get chartBackgroundColor => _colorScheme.primary;
  static Color get chartTimerActiveButtonColor => _colorScheme.surface;

  static TextStyle get chartAxisTextStyle =>
      AppVars.rootContext.textTheme.bodySmall
          ?.copyWith(color: _colorScheme.onPrimary) ??
      const TextStyle(fontSize: 12);

  static FlBorderData get borderData => FlBorderData(
        show: true,
        border: Border(
          bottom: BorderSide(color: ChartHelper.chartMarkerColor, width: 1),
          left: BorderSide(color: ChartHelper.chartMarkerColor, width: 1),
        ),
      );

  static AxisTitles get leftTitles => AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 28,
          getTitlesWidget: (value, meta) {
            return Text(
              value.toInt().toString(),
              style: ChartHelper.chartAxisTextStyle,
            );
          },
        ),
      );
}
