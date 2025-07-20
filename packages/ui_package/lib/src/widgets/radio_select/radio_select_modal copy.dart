// import 'package:flutter/material.dart';
// import 'package:recase/recase.dart';

// import '../widgets.dart';

// class RadioSelectModal extends StatefulWidget {
//   const RadioSelectModal({
//     required this.options,
//     required this.selectedOption,
//     required this.isMultiSelect,
//     required this.footerTitle,
//     super.key,
//     this.footerAction,
//     this.allowAdd = false,
//   });

//   final List<RadioSelectOption> options;
//   final List<RadioSelectOption> selectedOption;
//   final bool isMultiSelect;
//   final String footerTitle;
//   final Widget? footerAction;
//   final bool allowAdd;

//   @override
//   State<RadioSelectModal> createState() => RadioSelectModalState();
// }

// class RadioSelectModalState extends State<RadioSelectModal> {
//   late List<RadioSelectOption> _addedOptions;
//   late List<RadioSelectOption> _selectedOptionOptions;
//   late List<RadioSelectOption> _allOptions;

//   @override
//   void initState() {
//     super.initState();

//     _selectedOptionOptions = [...widget.selectedOption];

//     _addedOptions = widget.selectedOption
//         .where((item) => !widget.options.contains(item))
//         .map((e) => e.copyWith(selectedOption: true, editable: true))
//         .toList();

//     _updateAllOptions();
//   }

//   void _updateAllOptions() {
//     _allOptions = [...widget.options, ..._addedOptions];
//   }

//   void _onItemTapped(RadioSelectOption option) {
//     setState(() {
//       if (widget.isMultiSelect) {
//         if (_selectedOptionOptions.contains(option)) {
//           _selectedOptionOptions.remove(option);
//         } else {
//           _selectedOptionOptions.add(option);
//         }
//       } else {
//         Navigator.of(context).pop(option);
//         return;
//       }
//       _updateAllOptions();
//     });
//   }

//   void _removeOption(RadioSelectOption option) {
//     setState(() {
//       _selectedOptionOptions.remove(option);
//       _addedOptions.removeWhere((e) => e.value == option.value);
//       _updateAllOptions();
//     });
//   }

//   void _showAddOptionDialog() {
//     final controller = TextEditingController();

//     showDialog<String?>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Add New Option'),
//         content: TextField(
//           controller: controller,
//           autofocus: true,
//           decoration: const InputDecoration(hintText: 'Enter option name'),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               final text = controller.text.trim();
//               if (text.isEmpty || text.contains(',')) return;

//               final alreadyExists = _allOptions
//                   .any((e) => e.value.toLowerCase() == text.toLowerCase());

//               if (alreadyExists) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Option already exists')),
//                 );
//                 return;
//               }

//               setState(() {
//                 final newOption = RadioSelectOption(
//                   value: text,
//                   title: text,
//                   selectedOption: true,
//                   editable: true,
//                 );
//                 _addedOptions.add(newOption);
//                 _selectedOptionOptions.add(newOption);
//                 _updateAllOptions();
//               });
//               Navigator.of(context).pop();
//             },
//             child: const Text('Add'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             // The scrollable section
//             Expanded(
//               // <-- This is the key!
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: LayoutBuilder(
//                   // <-- Use LayoutBuilder here
//                   builder: (BuildContext context, BoxConstraints constraints) {
//                     return ConstrainedBox(
//                       // <-- And ConstrainedBox
//                       constraints: BoxConstraints(
//                         minHeight: constraints
//                             .maxHeight, // Force content to be at least as tall as the viewport
//                       ),
//                       child: Center(
//                         // <-- Center the content horizontally and vertically
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: AppSpacing.lg,
//                             vertical: AppSpacing.xlg,
//                           ),
//                           child: Column(
//                             // SingleChildScrollView takes only one child, so use Column for multiple items
//                             crossAxisAlignment: CrossAxisAlignment.stretch,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               const Text(
//                                 'Scrollable Content Starts Here:',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               // Generate many text widgets to make it scrollable
//                               for (int i = 0; i < 5; i++)
//                                 Padding(
//                                   padding:
//                                       const EdgeInsets.symmetric(vertical: 4.0),
//                                   child: Text('Scrollable Item $i'),
//                                 ),
//                               const SizedBox(height: 20),
//                               const Text(
//                                 'End of scrollable content.',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),

//             // Another fixed height widget (e.g., a button)
//             Container(
//               padding: const EdgeInsets.all(16),
//               color: Colors.blueGrey[200],
//               child: ElevatedButton(
//                 onPressed: () {},
//                 child: const Text('Fixed Footer Button'),
//               ),
//             ),
//           ],
//         ),

//         // child: SingleChildScrollView(
//         //   child: ConstrainedBox(
//         //     constraints: BoxConstraints(
//         //       minHeight: MediaQuery.of(context).size.height,
//         //     ),
//         //     child: Center(
//         //       child: Padding(
//         //         padding: const EdgeInsets.symmetric(
//         //           horizontal: AppSpacing.lg,
//         //           vertical: AppSpacing.xlg,
//         //         ),
//         //         child: Column(
//         //           mainAxisAlignment: MainAxisAlignment.center,
//         //           children: [
//         //             ..._allOptions.map((option) {
//         //               final isSelected =
//         //                   _selectedOptionOptions.contains(option);

//         //               return ListTile(
//         //                 title: Text(option.title ?? option.value),
//         //                 trailing: Row(
//         //                   mainAxisSize: MainAxisSize.min,
//         //                   children: [
//         //                     if (option.editable)
//         //                       IconButton(
//         //                         icon: const Icon(Icons.close),
//         //                         onPressed: () => _removeOption(option),
//         //                       )
//         //                     else
//         //                       const SizedBox(width: 48), // placeholder
//         //                     // trailing
//         //                     if (widget.isMultiSelect)
//         //                       Checkbox(
//         //                         value: isSelected,
//         //                         onChanged: (_) => _onItemTapped(option),
//         //                       )
//         //                     else
//         //                       Radio<RadioSelectOption>(
//         //                         value: option,
//         //                         groupValue: _selectedOptionOptions.isEmpty
//         //                             ? null
//         //                             : _selectedOptionOptions.first,
//         //                         onChanged: (_) => _onItemTapped(option),
//         //                       ),
//         //                   ],
//         //                 ),
//         //                 onTap: () => _onItemTapped(option),
//         //               );
//         //             }),
//         //             const SizedBox(height: AppSpacing.lg),
//         //             if (widget.allowAdd)
//         //               OutlinedButton.icon(
//         //                 icon: const Icon(Icons.add),
//         //                 label: const Text('Add Option'),
//         //                 onPressed: _showAddOptionDialog,
//         //               ),
//         //           ],
//         //         ),
//         //       ),
//         //     ),
//         //   ),
//         // ),
//       ),
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.only(
//           left: AppSpacing.xlg,
//           right: AppSpacing.xlg,
//           bottom: AppSpacing.xlg,
//           top: AppSpacing.sm,
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Divider(height: AppSpacing.sm),
//             VerticalSpacer.lg,
//             // Row(
//             //   mainAxisAlignment: MainAxisAlignment.center,
//             //   children: [
//             //     FabButton(
//             //       icon: Icons.close,
//             //       fillColor: Theme.of(context).colorScheme.surfaceContainer,
//             //       onColor: Theme.of(context).colorScheme.onSurface,
//             //       onPressed: () => Navigator.of(context).pop(),
//             //     ),
//             //     if (widget.isMultiSelect) ...[
//             //       const SizedBox(width: AppSpacing.xlg),
//             //       FabButton(
//             //         icon: Icons.check,
//             //         onPressed: () =>
//             //             Navigator.of(context).pop(_selectedOptionOptions),
//             //       ),
//             //     ],
//             //   ],
//             // ),
//             // VerticalSpacer.lg,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   widget.footerTitle.titleCase,
//                   style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                         fontWeight: FontWeight.w600,
//                         color: Theme.of(context).colorScheme.onPrimaryContainer,
//                       ),
//                 ),
//                 if (widget.footerAction != null) widget.footerAction!,
//               ],
//             ),
//             VerticalSpacer.lg,
//           ],
//         ),
//       ),
//     );
//   }
// }
