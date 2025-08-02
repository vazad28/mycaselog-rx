import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../../core/failure/app_failure.dart';
import '../support_data.dart';

enum ActivableFields {
  gender,
  yob,
  phone,
  address,
  bmi,
  asa,
  ebl,
  side,
  location,
  assistants,
  anesthesia,
  anesthesiaBlock,
  pcp,
  icd,
  cpt
}

enum NonActivableFields {
  name,
  surgeryDate,
  diagnosis,
  surgery,
  comments,
}

@RoutePage()
class ActivableFieldsPage extends ConsumerStatefulWidget {
  const ActivableFieldsPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ActivableFieldsPageState();
}

class _ActivableFieldsPageState extends ConsumerState<ActivableFieldsPage> {
  late Map<ActivableFields, bool> _activeState;
  //late Map<ActivableFields, bool> _originalState;
  bool _isDirty = false;

  @override
  void initState() {
    super.initState();
    final activeFields = ref
        .read(supportDataNotifierProvider.select((e) => e.activeBasicFields));

    _activeState = activeFields.isEmpty
        ? Map.fromEntries(
            ActivableFields.values.map((field) => MapEntry(field, true)),
          )
        : Map.fromEntries(
            activeFields.map((field) {
              final k = ActivableFields.values.byName(field);
              if (k != null) {
                return MapEntry(k, true);
              }
              return null;
            }).whereType<MapEntry<ActivableFields, bool>>(),
          );
  }

  void _markDirty() {
    setState(() {
      _isDirty = true;
    });
  }

  Future<bool?> _onWillPop() {
    return context.showUnsavedChangesDialog();
  }

  void _saveChanges() {
    try {
      _isDirty = false;

      final activeFields = _activeState.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key.name)
          .toList();

      ref
          .read(supportDataNotifierProvider.notifier)
          .updateActiveFields(activeFields);

      ScaffoldMessenger.of(AppVars.rootContext).showSnackBar(
        const SnackBar(content: Text('Changes saved')),
      );

      Navigator.of(context).pop();
    } on Exception catch (e, st) {
      e.toAppFailure(stackTrace: st).showDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final scaffold = Scaffold(
      appBar: AppBar(
        title: const Text('Field Activation'),
        actions: [FormSaveButton(onPressed: _saveChanges)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        itemExtent: AppSpacing.xxxlg,
        children: [
          const Text(
            'Activable Fields',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          ...ActivableFields.values.map((field) {
            final isActive = _activeState[field] ?? false;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _activeState[field] = !isActive;
                  _markDirty();
                });
              },
              child: AbsorbPointer(
                absorbing: !isActive,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: field.name,
                    filled: true,
                    fillColor:
                        isActive ? theme.colorScheme.surface : Colors.grey[200],
                    border: const OutlineInputBorder(),
                    suffixIcon: Icon(
                      size: AppSpacing.xxlg,
                      isActive ? Icons.toggle_on : Icons.toggle_off,
                      color: isActive ? Colors.green : Colors.grey,
                    ),
                  ),
                  child: Text(isActive ? 'Active' : 'Inactive'),
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
          const Text(
            'Non-Activable Fields',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          ...NonActivableFields.values.map((field) {
            return InputDecorator(
              decoration: InputDecoration(
                labelText: field.name,
                filled: true,
                fillColor: theme.colorScheme.surface,
                border: const OutlineInputBorder(),
              ),
              child: const Text('Static Field'),
            );
          }),
        ],
      ),
    );

    return PopScope(
      canPop: !_isDirty,
      onPopInvokedWithResult: (didPop, res) async {
        if (didPop || !_isDirty) return;
        final shouldLeave = (await _onWillPop()) ?? false;
        if (shouldLeave && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: scaffold,
    );
  }
}
