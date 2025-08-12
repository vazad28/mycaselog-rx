import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../stats.dart';
import '../widget/stats_cases_list.dart';
//import '../widget/stats_serch_bar.dart';
import 'chart_views/chart_views.dart';

// class StatsPage extends StatefulWidget {
//   const StatsPage({super.key});

//   static Page<void> page() => const MaterialPage<void>(child: StatsPage());

//   @override
//   State<StatsPage> createState() => _StatsPageState();
// }

// class _StatsPageState extends State<StatsPage> {
//   @override
//   Widget build(BuildContext context) {
//     final orientation = MediaQuery.of(context).orientation;

//     return Scaffold(
//       appBar:
//           orientation == Orientation.portrait ? const StatsSearchBar() : null,
//       body: StatsView(orientation),
//     );
//   }
// }

class StatsPage extends ConsumerStatefulWidget {
  const StatsPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StatsPageState();
}

class _StatsPageState extends ConsumerState<StatsPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.xs),
            // --- Chart Section (Tabs) ---
            const Expanded(
              child: DefaultTabController(
                length: 3, // For BarChart, LineChart, PieChart
                child: Column(
                  children: [
                    TabBar(
                      tabs: [
                        Tab(icon: Icon(Icons.bar_chart)),
                        Tab(icon: Icon(Icons.stacked_line_chart)),
                        Tab(icon: Icon(Icons.pie_chart)),
                      ],
                    ),
                    SizedBox(height: 16),
                    Expanded(
                      child: TabBarView(
                        children: [
                          StatsBarChart(), //  for BarChart
                          StatsLineChart(), //  for LineChart
                          StatsPieChart(), //  for PieChart
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // --- Time Frame Controls ---
            const TimeSelectorView(),
            // --- Data List View ---
            Expanded(
              child: const StatsCasesListView(),
            ),
          ],
        ),
      ),
    );
  }
}
