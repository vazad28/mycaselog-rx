import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import '../../utils/route_animations.dart';
import '../../../ui_package.dart';

class SelectionOption {
  final String label;
  final bool selected;

  SelectionOption({required this.label, this.selected = false});
}

class SelectionField extends StatelessWidget {
  final BuildContext rootContext;
  final String label;
  final List<String> value;
  final List<String> options;
  final bool isMultiSelect;
  final ValueChanged<List<String>> onChanged;
  final String footerTitle;
  final Widget? footerAction;

  SelectionField(
    this.rootContext, {
    super.key,
    required this.label,
    this.value = const <String>[],
    required this.options,
    required this.onChanged,
    this.isMultiSelect = false,
    this.footerTitle = '',
    this.footerAction,
  });

  List<String> get selected =>
      value
          // ?.split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList() ??
      [];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final route = buildSharedAxisDialogRoute<List<String>?>(
          page: _SelectionDialogPage(
            options: options,
            selected: selected,
            isMultiSelect: isMultiSelect,
            footerTitle: footerTitle,
            footerAction: footerAction,
          ),
        );

        final result = await Navigator.of(rootContext).push(route);

        if (result != null) {
          onChanged(result);
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIconConstraints: BoxConstraints.tight(Size(36, 24)),
          suffixIcon: const Icon(Icons.unfold_more),
        ),
        child: Text(
          (value.isEmpty) ? 'Select...' : value.join(','),
          style: TextStyle(
            color: (value?.isEmpty ?? true)
                ? Theme.of(context).hintColor
                : Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
      ),
    );
  }
}

class _SelectionDialogPage extends StatefulWidget {
  final List<String> options;
  final List<String> selected;
  final bool isMultiSelect;
  final String footerTitle;
  final Widget? footerAction;

  const _SelectionDialogPage({
    required this.options,
    required this.selected,
    required this.isMultiSelect,
    required this.footerTitle,
    this.footerAction,
  });

  @override
  State<_SelectionDialogPage> createState() => _SelectionDialogPageState();
}

class _SelectionDialogPageState extends State<_SelectionDialogPage> {
  late List<SelectionOption> _addedOptions;
  late List<SelectionOption> _presetOptions;
  late List<SelectionOption> _allOptions;

  late List<String> _selectedLabels;

  @override
  void initState() {
    super.initState();
    _selectedLabels = [...widget.selected];

    _presetOptions = widget.options
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .map((e) => SelectionOption(label: e))
        .toList();

    _addedOptions = widget.selected
        .where((item) => !widget.options.contains(item))
        .map((e) => SelectionOption(label: e))
        .toList();

    _updateAllOptions();
  }

  void _updateAllOptions() {
    final groupedOptions =
        [..._presetOptions, ..._addedOptions].groupListsBy((e) => e.label);

    final uniqueOptions =
        groupedOptions.values.map((list) => list.first).toList();

    _allOptions = uniqueOptions.map((e) {
      return SelectionOption(
        label: e.label,
        selected: _selectedLabels.contains(e.label),
      );
    }).toList();
  }

  void _onItemTapped(String label) {
    setState(() {
      if (widget.isMultiSelect) {
        if (_selectedLabels.contains(label)) {
          _selectedLabels.remove(label);
        } else {
          _selectedLabels.add(label);
        }
      } else {
        _selectedLabels = [label];
        Navigator.of(context).pop(_selectedLabels);
      }
      _updateAllOptions();
    });
  }

  void _removeOption(String label) {
    setState(() {
      final removed = _addedOptions.firstWhere((e) => e.label == label);
      _selectedLabels.remove(removed.label);
      _addedOptions.removeWhere((e) => e.label == label);
      _updateAllOptions();
    });
  }

  void _showAddOptionDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Option"),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: "Enter option name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isEmpty || text.contains(',')) return;
              if (_addedOptions.contains(text)) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Option already exist')));
                return;
              }
              setState(() {
                _addedOptions.add(SelectionOption(
                  label: text,
                ));
                _selectedLabels.add(text);
                _updateAllOptions();
              });
              Navigator.of(context).pop();
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg, vertical: AppSpacing.xlg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ..._allOptions.map((option) {
                      final isSelected = _selectedLabels.contains(option.label);
                      final isCustom = !widget.options.contains(option.label);

                      return ListTile(
                        title: Text(option.label),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isCustom)
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () => _removeOption(option.label),
                              )
                            else
                              const SizedBox(width: 48), // spacer
                            widget.isMultiSelect
                                ? Checkbox(
                                    value: isSelected,
                                    onChanged: (_) =>
                                        _onItemTapped(option.label),
                                  )
                                : Radio<String>(
                                    value: option.label,
                                    groupValue: _selectedLabels.isEmpty
                                        ? null
                                        : _selectedLabels.first,
                                    onChanged: (_) =>
                                        _onItemTapped(option.label),
                                  ),
                          ],
                        ),
                        onTap: () => _onItemTapped(option.label),
                      );
                    }),
                    const SizedBox(height: AppSpacing.lg),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text("Add Option"),
                      onPressed: _showAddOptionDialog,
                    ),
                    const Divider(height: AppSpacing.xxlg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FabButton(
                          icon: Icons.close,
                          fillColor: context.colorScheme.surface,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        if (widget.isMultiSelect) ...[
                          const SizedBox(width: AppSpacing.xlg),
                          if (widget.isMultiSelect)
                            FabButton(
                              icon: Icons.check,
                              onPressed: () =>
                                  Navigator.of(context).pop(_selectedLabels),
                            ),
                        ]
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xlg, vertical: AppSpacing.xxxlg),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.footerTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
            ),
            if (widget.footerAction != null) widget.footerAction!,
          ],
        ),
      ),
    );
  }
}
