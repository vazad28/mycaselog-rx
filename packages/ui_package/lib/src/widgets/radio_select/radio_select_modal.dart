import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:recase/recase.dart';

import '../widgets.dart';

class RadioSelectModal extends StatefulWidget {
  const RadioSelectModal({
    required this.options,
    required this.selectedOption,
    required this.isMultiSelect,
    required this.footerTitle,
    super.key,
    this.footerTrailing,
  });

  final List<RadioSelectOption> options;
  final List<RadioSelectOption> selectedOption;
  final bool isMultiSelect;
  final String footerTitle;
  final Widget? footerTrailing;

  @override
  State<RadioSelectModal> createState() => RadioSelectModalState();
}

class RadioSelectModalState extends State<RadioSelectModal> {
  late List<RadioSelectOption> _addedOptions;
  late List<RadioSelectOption> _selectedOptionOptions;
  late List<RadioSelectOption> _allOptions;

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

  void _onItemTapped(RadioSelectOption option) {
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

  void _removeOption(RadioSelectOption option) {
    setState(() {
      _selectedOptionOptions.remove(option);
      _addedOptions.removeWhere((e) => e.value == option.value);
      _updateAllOptions();
    });
  }

  // void _showAddOptionDialog() {
  //   final controller = TextEditingController();

  //   showDialog<String?>(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: const Text('Add New Option'),
  //       content: TextField(
  //         controller: controller,
  //         autofocus: true,
  //         decoration: const InputDecoration(hintText: 'Enter option name'),
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.of(context).pop(),
  //           child: const Text('Cancel'),
  //         ),
  //         ElevatedButton(
  //           onPressed: () {
  //             final text = controller.text.trim();
  //             if (text.isEmpty || text.contains(',')) return;

  //             final alreadyExists = _allOptions
  //                 .any((e) => e.value.toLowerCase() == text.toLowerCase());

  //             if (alreadyExists) {
  //               ScaffoldMessenger.of(context).showSnackBar(
  //                 const SnackBar(content: Text('Option already exists')),
  //               );
  //               return;
  //             }

  //             setState(() {
  //               final newOption = RadioSelectOption(
  //                 value: text,
  //                 title: text,
  //                 selectedOption: true,
  //                 editable: true,
  //               );
  //               _addedOptions.add(newOption);
  //               _selectedOptionOptions.add(newOption);
  //               _updateAllOptions();
  //             });
  //             Navigator.of(context).pop();
  //           },
  //           child: const Text('Add'),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  static const double itemHeight = 56;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    const minHeight = 100.0;
    final maxHeight = screenHeight * 0.5;
    //final listHeight = minHeight > maxHeight ? maxHeight : minHeight;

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
        // Center the Column vertically in the body
        child: Column(
          mainAxisSize: MainAxisSize.min,
          // Ensures the Column takes minimal vertical space
          children: [
            const SizedBox(height: 56),
            // Scrollable List
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: minHeight,
                maxHeight: maxHeight,
              ), // Constrain the scrollable area height
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _allOptions.length,
                  itemBuilder: (context, index) {
                    final option = _allOptions[index];
                    final isSelected = _selectedOptionOptions.contains(option);

                    return ListTile(
                      title: Text(option.title ?? option.value),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (option.editable)
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => _removeOption(option),
                            )
                          else
                            const SizedBox(width: 48), // placeholder
                          // trailing
                          if (widget.isMultiSelect)
                            Checkbox(
                              value: isSelected,
                              onChanged: (_) => _onItemTapped(option),
                            )
                          else
                            Radio<RadioSelectOption>(
                              value: option,
                              groupValue: _selectedOptionOptions.isEmpty
                                  ? null
                                  : _selectedOptionOptions.first,
                              onChanged: (_) => _onItemTapped(option),
                            ),
                        ],
                      ),
                      onTap: () => _onItemTapped(option),
                    );
                  }),
            ),

            const SizedBox(height: 16),

            // Row of two buttons
            Column(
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
                    if (widget.isMultiSelect) ...[
                      const SizedBox(width: AppSpacing.xlg),
                      FabButton(
                        icon: Icons.check,
                        onPressed: () =>
                            Navigator.of(context).pop(_selectedOptionOptions),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
