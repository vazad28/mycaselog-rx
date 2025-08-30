import 'package:flutter/material.dart';

import '../search/stats_search_bar.dart';
import 'stats_view.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  static Page<void> page() => const MaterialPage<void>(child: StatsPage());

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar:
          orientation == Orientation.portrait ? const StatsSearchBar() : null,
      body: StatsView(orientation),
    );
  }
}

// class StatsPage extends ConsumerStatefulWidget {
//   const StatsPage({super.key});

//   @override
//   ConsumerState<ConsumerStatefulWidget> createState() => _StatsPageState();
// }

// class _StatsPageState extends ConsumerState<StatsPage> with StatsMixin {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       appBar: const StatsSearchBar(),
//       body: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: AppSpacing.xs),
//             // --- Chart Section (Tabs) ---
//             DefaultTabController(
//               length: 3, // For BarChart, LineChart, PieChart
//               child: Column(
//                 children: [
//                   const TabBar(
//                     tabs: [
//                       Tab(icon: Icon(Icons.bar_chart)),
//                       Tab(icon: Icon(Icons.stacked_line_chart)),
//                       Tab(icon: Icon(Icons.pie_chart)),
//                     ],
//                   ),
//                   const SizedBox(height: 16),
//                   SizedBox(
//                     height: chartHeight(context),
//                     child: const TabBarView(
//                       children: [
//                         StatsBarChart(), //  for BarChart
//                         StatsLineChart(), //  for LineChart
//                         StatsPieChart(), //  for PieChart
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             VerticalSpacer.md,
//             // --- Time Frame Controls ---
//             const TimeSelectorView(),
//             // --- Data List View ---
//             const Expanded(
//               child: StatsCasesListView(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
