part of './stats_provider.dart';

class StatsConsts {
  static const double dotsHeight = 8;
  static const double landscapeStatsTimerWidth = 224;
  static const double timerHeight = kMinInteractiveDimension * 2;
  static const EdgeInsets chartPadding =
      EdgeInsets.only(left: 8, top: 16, right: 16, bottom: 16);
  static const Duration chartsAnimSwapDuration = Duration(milliseconds: 500);
  static const Curve chartsAnimSwapCurve = Curves.easeInCubic;

  static Color get chartColor =>
      AppVars.rootContext.colorScheme.primaryContainer;
  static Color get chartMarkerColor =>
      AppVars.rootContext.colorScheme.surfaceContainerHigh;

  static Color get chartBackgroundColor =>
      AppVars.rootContext.colorScheme.primary;
  static Color get chartTimerActiveButtonColor =>
      AppVars.rootContext.colorScheme.surface;
}
