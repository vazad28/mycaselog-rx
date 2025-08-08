import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../ui_package.dart';
import 'radio_select_option.dart';

class RadioSelectModal<T> extends StatefulWidget {
  const RadioSelectModal({
    required this.options,
    required this.selectedOption,
    required this.isMultiSelect,
    required this.footerTitle,
    super.key,
    this.footerTrailing,
  });

  // Update these to use the generic type
  final List<RadioSelectOption<T>> options;
  final List<RadioSelectOption<T>> selectedOption;
  final bool isMultiSelect;
  final String footerTitle;
  final Widget? footerTrailing;

  @override
  State<RadioSelectModal<T>> createState() => RadioSelectModalState<T>();
}

class RadioSelectModalState<T> extends State<RadioSelectModal<T>> {
  late List<RadioSelectOption<T>> _addedOptions;
  late List<RadioSelectOption<T>> _selectedOptionOptions;
  late List<RadioSelectOption<T>> _allOptions;

  @override
  void initState() {
    super.initState();

    // Lock orientation to portrait only
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    _selectedOptionOptions = [...widget.selectedOption];

    _addedOptions = widget.selectedOption
        .where((item) => !widget.options.contains(item))
        .map((e) => e.copyWith(selectedOption: true, editable: true))
        .toList();

    _updateAllOptions();
  }

  @override
  void dispose() {
    // Reset to allow all orientations (or your app's default)
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _updateAllOptions() {
    _allOptions = [...widget.options, ..._addedOptions];
  }

  void _onItemTapped(RadioSelectOption<T> option) {
    setState(() {
      if (widget.isMultiSelect) {
        if (_selectedOptionOptions.contains(option)) {
          _selectedOptionOptions.remove(option);
        } else {
          _selectedOptionOptions.add(option);
        }
      } else {
        Navigator.of(context).pop(option);
        return;
      }
      _updateAllOptions();
    });
  }

  void _removeOption(RadioSelectOption<T> option) {
    setState(() {
      _selectedOptionOptions.remove(option);
      _addedOptions.removeWhere((e) => e.value == option.value);
      _updateAllOptions();
    });
  }

  static const double itemHeight = 56;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    const minHeight = 100.0;
    final maxHeight = screenHeight * 0.5;

    return Scaffold(
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppSpacing.xlg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Divider(height: AppSpacing.sm),
            VerticalSpacer.lg,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.footerTitle.titleCase,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                ),
                if (widget.footerTrailing != null) widget.footerTrailing!,
              ],
            ),
            VerticalSpacer.lg,
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 56),
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: minHeight,
                maxHeight: maxHeight,
              ),
              child: widget.isMultiSelect
                  ? _buildCheckboxList()
                  : _buildRadioList(),
            ),
            _RadioSelectButtonBar(
              isMultiSelect: widget.isMultiSelect,
              onDone: () => Navigator.of(context).pop(_selectedOptionOptions),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }

  // ✅ Shared UI for trailing (remove icon or spacer)
  Widget _buildTrailing(RadioSelectOption<T> option) {
    return option.editable
        ? IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => _removeOption(option),
          )
        : const SizedBox(width: AppSpacing.md);
  }

  // ✅ Checkbox list builder
  Widget _buildCheckboxList() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: _allOptions.length,
      itemBuilder: (context, index) {
        final option = _allOptions[index];
        return CheckboxListTile(
          value: _selectedOptionOptions.contains(option),
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(option.title.toString()),
          onChanged: (_) => _onItemTapped(option),
          secondary: _buildTrailing(option),
        );
      },
    );
  }

  // ✅ Radio list builder using RadioGroup
  Widget _buildRadioList() {
    final selected =
        _selectedOptionOptions.isEmpty ? null : _selectedOptionOptions.first;

    return RadioGroup<RadioSelectOption<T>>(
      groupValue: selected,
      onChanged: (value) {
        if (value != null) _onItemTapped(value);
      },
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: _allOptions.length,
        itemBuilder: (context, index) {
          final option = _allOptions[index];
          return RadioListTile<RadioSelectOption<T>>(
            value: option,
            controlAffinity: ListTileControlAffinity.trailing,
            title: Text(option.title.toString()),
            secondary: _buildTrailing(option),
          );
        },
      ),
    );
  }
}

// class RadioSelectModal extends StatefulWidget {
//   const RadioSelectModal({
//     required this.options,
//     required this.selectedOption,
//     required this.isMultiSelect,
//     required this.footerTitle,
//     super.key,
//     this.footerTrailing,
//   });

//   final List<RadioSelectOption> options;
//   final List<RadioSelectOption> selectedOption;
//   final bool isMultiSelect;
//   final String footerTitle;
//   final Widget? footerTrailing;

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

//     // Lock orientation to portrait only
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//     ]);

//     _selectedOptionOptions = [...widget.selectedOption];

//     _addedOptions = widget.selectedOption
//         .where((item) => !widget.options.contains(item))
//         .map((e) => e.copyWith(selectedOption: true, editable: true))
//         .toList();

//     _updateAllOptions();
//   }

//   @override
//   void dispose() {
//     // Reset to allow all orientations (or your app's default)
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//       DeviceOrientation.landscapeLeft,
//       DeviceOrientation.landscapeRight,
//     ]);
//     super.dispose();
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

//   static const double itemHeight = 56;

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;

//     const minHeight = 100.0;
//     final maxHeight = screenHeight * 0.5;
//        return Scaffold(
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.all(AppSpacing.xlg),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Divider(height: AppSpacing.sm),
//             VerticalSpacer.lg,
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
//                 if (widget.footerTrailing != null) widget.footerTrailing!,
//               ],
//             ),
//             VerticalSpacer.lg,
//           ],
//         ),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const SizedBox(height: 56),
//             ConstrainedBox(
//               constraints: BoxConstraints(
//                 minHeight: minHeight,
//                 maxHeight: maxHeight,
//               ),
//               child: widget.isMultiSelect
//                   ? _buildCheckboxList()
//                   : _buildRadioList(),
//             ),
//             _RadioSelectButtonBar(
//               isMultiSelect: widget.isMultiSelect,
//               onDone: () => Navigator.of(context).pop(_selectedOptionOptions),
//             ),
//             const SizedBox(height: AppSpacing.md),
//           ],
//         ),
//       ),
//     );
//   }

//   // ✅ Shared UI for trailing (remove icon or spacer)
//   Widget _buildTrailing(RadioSelectOption option) {
//     return option.editable
//         ? IconButton(
//             icon: const Icon(Icons.close),
//             onPressed: () => _removeOption(option),
//           )
//         : const SizedBox(width: AppSpacing.md);
//   }

// // ✅ Checkbox list builder
//   Widget _buildCheckboxList() {
//     return ListView.builder(
//       shrinkWrap: true,
//       itemCount: _allOptions.length,
//       itemBuilder: (context, index) {
//         final option = _allOptions[index];
//         return CheckboxListTile(
//           value: _selectedOptionOptions.contains(option),
//           controlAffinity: ListTileControlAffinity.trailing,
//           title: Text(option.title.toString()),
//           onChanged: (_) => _onItemTapped(option),
//           secondary: _buildTrailing(option),
//         );
//       },
//     );
//   }

// // ✅ Radio list builder using RadioGroup
//   Widget _buildRadioList() {
//     final selected =
//         _selectedOptionOptions.isEmpty ? null : _selectedOptionOptions.first;

//     return RadioGroup<RadioSelectOption>(
//       groupValue: selected,
//       onChanged: (value) {
//         if (value != null) _onItemTapped(value);
//       },
//       child: ListView.builder(
//         shrinkWrap: true,
//         itemCount: _allOptions.length,
//         itemBuilder: (context, index) {
//           final option = _allOptions[index];
//           return RadioListTile<RadioSelectOption>(
//             value: option,
//             controlAffinity: ListTileControlAffinity.trailing,
//             title: Text(option.title.toString()),
//             secondary: _buildTrailing(option),
//           );
//         },
//       ),
//     );
//   }
// }

class _RadioSelectButtonBar extends StatelessWidget {
  const _RadioSelectButtonBar(
      {required this.isMultiSelect, required this.onDone});

  final bool isMultiSelect;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(height: AppSpacing.sm),
        VerticalSpacer.lg,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FabButton(
              icon: Icons.close,
              fillColor: Theme.of(context).colorScheme.surfaceContainer,
              onColor: Theme.of(context).colorScheme.onSurface,
              onPressed: () => Navigator.of(context).pop(),
            ),
            if (isMultiSelect) ...[
              const SizedBox(width: AppSpacing.xlg),
              FabButton(icon: Icons.check, onPressed: onDone),
            ],
          ],
        ),
      ],
    );
  }
}
