// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:ui_package/ui_package.dart';

// import '../provider/stats_provider.dart';

// class StatsCasesListView extends ConsumerWidget {
//   const StatsCasesListView({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final caseModels = ref.watch(statsCasesNotifierProvider);
//     final theme = Theme.of(context);

//     if (caseModels == null) {
//       return const Center(child: Text('No cases found for this period.'));
//     }

//     return ListView.builder(
//       itemCount: caseModels.length,
//       itemBuilder: (context, index) {
//         final caseItem = caseModels[index];
//         return ListTile(
//           dense: true,
//           leading: CircleAvatar(
//             backgroundColor: theme.primaryColor,
//             child: Text(
//               caseItem.patientModel?.initials ?? '',
//               style: theme.textTheme.titleMedium?.copyWith(
//                 color: theme.colorScheme.onPrimary,
//               ),
//             ),
//           ),
//           title: Text(caseItem.diagnosis ?? ''),
//           subtitle: Text(caseItem.surgery ?? ''),
//           isThreeLine: true,
//           trailing: Text(
//             caseItem.surgeryDate.format('MMM dd, yyyy'),
//           ),
//         );
//       },
//     );
//   }
// }
