import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../ui_package.dart';

// --- Your refactored class starts here ---
class RadioSelectModal extends StatefulWidget {
  const RadioSelectModal({
    required this.options,
    required this.selectedOption,
    required this.title,
    this.isMultiSelect = false,
    super.key,
    this.trailing,
  });

  final List<RadioSelectOption> options;
  final List<String> selectedOption;
  final bool isMultiSelect;
  final String title;
  final Widget? trailing;

  @override
  State<RadioSelectModal> createState() => RadioSelectModalState();
}

class RadioSelectModalState extends State<RadioSelectModal> {
  late List<String> _selectedOptionValues;
  late List<RadioSelectOption> _allOptions;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    _selectedOptionValues = [...widget.selectedOption];
    _updateAllOptions();
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _updateAllOptions() {
    // Collect the values of the initial options for a quick lookup
    final initialOptionValues =
        widget.options.map((option) => option.value.toLowerCase()).toSet();

    // Identify selected options that are not in the initial options list
    final addedOptions = widget.selectedOption
        .where((item) => !initialOptionValues.contains(item.toLowerCase()))
        .map(
          (e) => RadioSelectOption(
            value: e,
            title: e,
            editable: true,
          ),
        )
        .toList();

    _allOptions = [...widget.options, ...addedOptions];
  }

  bool _isSelected(String value) {
    return _selectedOptionValues.contains(value);
  }

  void _onItemTapped(RadioSelectOption option) {
    if (widget.isMultiSelect) {
      setState(() {
        if (_isSelected(option.value)) {
          _selectedOptionValues.remove(option.value);
        } else {
          _selectedOptionValues.add(option.value);
        }
        _updateAllOptions();
      });
    } else {
      Navigator.of(context).pop(option.value);
      return;
    }
  }

  void _removeOption(RadioSelectOption option) {
    setState(() {
      _selectedOptionValues.remove(option.value);
      _updateAllOptions();
    });
  }

  void _onDone() {
    // Check if the selected options have changed.
    final hasChanged =
        !listEquals(_selectedOptionValues, widget.selectedOption);

    if (hasChanged) {
      Navigator.of(context).pop(_selectedOptionValues);
    } else {
      // If no changes, return the original selectedOption list
      Navigator.of(context).pop(widget.selectedOption);
    }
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
                  widget.title.titleCase,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                ),
                if (widget.trailing != null) widget.trailing!,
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
              onDone: _onDone,
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }

  Widget _buildTrailing(RadioSelectOption option) {
    return option.editable
        ? IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => _removeOption(option),
          )
        : const SizedBox(width: AppSpacing.md);
  }

  Widget _buildCheckboxList() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: _allOptions.length,
      itemBuilder: (context, index) {
        final option = _allOptions[index];
        return CheckboxListTile(
          value: _isSelected(option.value),
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(option.title.toString()),
          onChanged: (_) => _onItemTapped(option),
          secondary: _buildTrailing(option),
        );
      },
    );
  }

  Widget _buildRadioList() {
    final selectedValue =
        _selectedOptionValues.isEmpty ? null : _selectedOptionValues.first;

    return RadioGroup(
      groupValue: selectedValue,
      onChanged: (value) {
        if (value != null) {
          final option = _allOptions.firstWhere((opt) => opt.value == value);
          _onItemTapped(option);
        }
      },
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: _allOptions.length,
        itemBuilder: (context, index) {
          final option = _allOptions[index];
          return RadioListTile(
            value: option.value,
            controlAffinity: ListTileControlAffinity.trailing,
            title: Text(option.title.toString()),
            secondary: _buildTrailing(option),
          );
        },
      ),
    );
  }
}

class _RadioSelectButtonBar extends StatelessWidget {
  const _RadioSelectButtonBar({
    required this.isMultiSelect,
    required this.onDone,
  });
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
