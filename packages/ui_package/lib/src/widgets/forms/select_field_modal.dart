import 'package:flutter/material.dart';

import '../../../ui_package.dart';
import '../../utils/route_animations.dart';

class SelectionOption {
  final String id;
  final String label;

  SelectionOption({required this.id, required this.label});
}

class SelectionField extends StatelessWidget {
  final BuildContext rootContext; // Explicit context to use for dialog
  final String label;
  final List<SelectionOption> options;
  final List<String> selectedIds;
  final bool isMultiSelect;
  final ValueChanged<List<String>> onChanged;
  final String footerTitle;
  final Widget? footerAction;

  const SelectionField(
    this.rootContext, {
    super.key,
    required this.label,
    required this.options,
    required this.selectedIds,
    required this.onChanged,
    this.isMultiSelect = false,
    this.footerTitle = '',
    this.footerAction,
  });

  String get displayValue {
    final selectedLabels = options
        .where((opt) => selectedIds.contains(opt.id))
        .map((e) => e.label)
        .toList();
    return selectedLabels.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final route = buildSharedAxisDialogRoute<List<String>?>(
            page: _SelectionDialogPage(
          options: options,
          selectedIds: selectedIds,
          isMultiSelect: isMultiSelect,
          footerTitle: footerTitle,
          footerAction: footerAction,
        ));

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
            suffixIcon: Icon(Icons.unfold_more)),
        child: Text(
          displayValue.isEmpty ? 'Select...' : displayValue,
          style: TextStyle(
            color: displayValue.isEmpty
                ? Theme.of(context).hintColor
                : Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
      ),
    );
  }
}

class _SelectionDialogPage extends StatefulWidget {
  final List<SelectionOption> options;
  final List<String> selectedIds;
  final bool isMultiSelect;
  final String footerTitle;
  final Widget? footerAction;

  const _SelectionDialogPage({
    required this.options,
    required this.selectedIds,
    required this.isMultiSelect,
    required this.footerTitle,
    this.footerAction,
  });

  @override
  State<_SelectionDialogPage> createState() => _SelectionDialogPageState();
}

class _SelectionDialogPageState extends State<_SelectionDialogPage> {
  late List<String> _selectedIds;

  final List<SelectionOption> _addedOptions = [];
  int _customIdCounter = 0;

  List<SelectionOption> get _allOptions =>
      [...widget.options, ..._addedOptions];

  @override
  void initState() {
    super.initState();
    _selectedIds = List.from(widget.selectedIds);
  }

  void _onItemTapped(String id) {
    setState(() {
      if (widget.isMultiSelect) {
        _selectedIds.contains(id)
            ? _selectedIds.remove(id)
            : _selectedIds.add(id);
      } else {
        _selectedIds = [id];
        Navigator.of(context).pop(_selectedIds);
      }
    });
  }

  bool _isCustomOption(SelectionOption option) =>
      !_allOptions.take(widget.options.length).contains(option);

  void _removeCustomOption(SelectionOption option) {
    setState(() {
      _addedOptions.remove(option);
      _selectedIds.remove(option.id);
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
          decoration: const InputDecoration(hintText: "Enter option name"),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                setState(() {
                  _customIdCounter++;
                  _addedOptions.add(SelectionOption(
                    id: "custom_${_customIdCounter}",
                    label: text,
                  ));
                });
                Navigator.of(context).pop();
              }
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Option list
                    ...widget.options.map((option) {
                      final isSelected = _selectedIds.contains(option.id);
                      return ListTile(
                        title: Text(option.label),
                        trailing: _isCustomOption(option)
                            ? IconButton(
                                icon: const Icon(Icons.close, size: 20),
                                onPressed: () => _removeCustomOption(option),
                              )
                            : (widget.isMultiSelect
                                ? Checkbox(
                                    value: isSelected,
                                    onChanged: (_) => _onItemTapped(option.id),
                                  )
                                : Radio<String>(
                                    value: option.id,
                                    groupValue: _selectedIds.isEmpty
                                        ? null
                                        : _selectedIds.first,
                                    onChanged: (_) => _onItemTapped(option.id),
                                  )),
                        onTap: _isCustomOption(option)
                            ? null
                            : () => _onItemTapped(option.id),
                      );
                    }),

                    const Divider(height: 32),

                    // Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FabButton(
                          icon: Icons.close,
                          fillColor: context.theme.colorScheme.surface,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(width: AppSpacing.xxlg),
                        if (widget.isMultiSelect)
                          FabButton(
                            onPressed: () =>
                                Navigator.of(context).pop(_selectedIds),
                            icon: Icons.check,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),

      // Footer stays pinned
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg, vertical: AppSpacing.xlg),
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
            if (widget.footerAction == null)
              FabButton(
                onPressed: _showAddOptionDialog,
                icon: Icons.add,
                roundedCorner: false,
              ),
          ],
        ),
      ),
    );
  }
}
