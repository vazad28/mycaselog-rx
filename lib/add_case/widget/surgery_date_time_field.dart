// import 'package:data_package/data_package.dart';
// import 'package:flutter/material.dart';

// import 'package:ui_package/ui_package.dart';

// class SurgeryDateTimeField extends StatefulWidget {
//   const SurgeryDateTimeField({super.key, required this.initialTimestamp});

//   final int? initialTimestamp;

//   @override
//   State<SurgeryDateTimeField> createState() => _SurgeryDateTimeFieldState();
// }

// class _SurgeryDateTimeFieldState extends State<SurgeryDateTimeField> {
//   late DateTime? selectedDateTime;

//   @override
//   void initState() {
//     super.initState();
//     selectedDateTime = widget.initialTimestamp != null
//         ? DateTime.fromMillisecondsSinceEpoch(widget.initialTimestamp!)
//         : null;
//   }

//   Future<void> _pickDate(BuildContext context) async {
//     final pickedDate = await showDatePicker(
//       context: context,
//       initialDate: selectedDateTime ?? DateTime.now(),
//       firstDate: DateTime(1900),
//       lastDate: DateTime(2100),
//     );

//     if (pickedDate != null) {
//       setState(() {
//         final oldTime = selectedDateTime ?? DateTime.now();
//         selectedDateTime = DateTime(
//           pickedDate.year,
//           pickedDate.month,
//           pickedDate.day,
//           oldTime.hour,
//           oldTime.minute,
//         );
//       });

//       _updateForm();
//     }
//   }

//   Future<void> _pickTime(BuildContext context) async {
//     final pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.fromDateTime(selectedDateTime ?? DateTime.now()),
//     );

//     if (pickedTime != null) {
//       setState(() {
//         final oldDate = selectedDateTime ?? DateTime.now();
//         selectedDateTime = DateTime(
//           oldDate.year,
//           oldDate.month,
//           oldDate.day,
//           pickedTime.hour,
//           pickedTime.minute,
//         );
//       });

//       _updateForm();
//     }
//   }

//   void _updateForm() {
//     FormBuilder.of(context)
//         ?.fields[BasicDataModelProps.surgeryDate.name]
//         ?.didChange(selectedDateTime);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         GestureDetector(
//           onTap: () => _pickDate(context),
//           child: InputDecorator(
//             decoration: InputDecoration(
//               labelText: 'Surgery Date',
//               suffix: GestureDetector(
//                 onTap: () => _pickTime(context),
//                 child: RoundedRect(
//                   //padding: EdgeInsets.all(4),
//                   color: context.colorScheme.surfaceContainer,
//                   child: Text(
//                     selectedDateTime != null
//                         ? TimeOfDay.fromDateTime(selectedDateTime!)
//                             .format(context)
//                         : 'Pick time',
//                     style: context.textTheme.labelMedium,
//                   ),
//                 ),
//               ),
//             ),
//             child: Text(
//               selectedDateTime != null
//                   ? '${selectedDateTime!.year}-${selectedDateTime!.month.toString().padLeft(2, '0')}-${selectedDateTime!.day.toString().padLeft(2, '0')}'
//                   : 'Pick date',
//               style: context.textTheme.bodyLarge,
//             ),
//           ),
//         ),

//         //  Row (
//         //     children: [
//         //       Expanded(
//         //         child: GestureDetector(
//         //           onTap: () => _pickDate(context),
//         //           child: InputDecorator(
//         //             decoration: const InputDecoration(
//         //               labelText: 'Surgery Date',
//         //               border: OutlineInputBorder(),
//         //             ),
//         //             child: Text(
//         //               selectedDateTime != null
//         //                   ? '${selectedDateTime!.year}-${selectedDateTime!.month.toString().padLeft(2, '0')}-${selectedDateTime!.day.toString().padLeft(2, '0')}'
//         //                   : 'Pick date',
//         //               style: TextStyle(
//         //                 color:
//         //                     selectedDateTime != null ? Colors.black : Colors.grey,
//         //               ),
//         //             ),
//         //           ),
//         //         ),
//         //       ),
//         //       const SizedBox(width: 12),
//         //       Expanded(
//         //         child: GestureDetector(
//         //           onTap: () => _pickTime(context),
//         //           child: InputDecorator(
//         //             decoration: const InputDecoration(
//         //               labelText: 'Time',
//         //               border: OutlineInputBorder(),
//         //             ),
//         //             child: Text(
//         //               selectedDateTime != null
//         //                   ? TimeOfDay.fromDateTime(selectedDateTime!)
//         //                       .format(context)
//         //                   : 'Pick time',
//         //               style: TextStyle(
//         //                 color:
//         //                     selectedDateTime != null ? Colors.black : Colors.grey,
//         //               ),
//         //             ),
//         //           ),
//         //         ),
//         //       ),
//         //     ],
//         //   ),
//         FormBuilderField<DateTime>(
//           name: BasicDataModelProps.surgeryDate.name,
//           initialValue: selectedDateTime,
//           builder: (field) => const SizedBox.shrink(), // hidden field!
//           valueTransformer: (value) => value?.millisecondsSinceEpoch,
//         ),
//       ],
//     );
//   }
// }
