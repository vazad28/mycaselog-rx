import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../provider/support_data_provider.dart';

@RoutePage()
class SurgeryLocationsPage extends ConsumerWidget {
  const SurgeryLocationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locations = ref
        .watch(supportDataNotifierProvider.select((e) => e.surgeryLocations))
        .toList()
      ..sort((a, b) {
        final aName = a.name ?? '';
        final bName = b.name ?? '';
        return aName.toLowerCase().compareTo(bName.toLowerCase());
      });

    return Scaffold(
      appBar: AppBar(title: const Text('Surgery Locations')),
      body: ListView.separated(
        padding: const EdgeInsets.only(left: AppSpacing.sm),
        itemCount: locations.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 1, indent: AppSpacing.md),
        itemBuilder: (context, index) {
          final location = locations[index];
          return ListTile(
            title: Text(location.name ?? 'No Name'),
            subtitle: Text(location.address ?? 'No address'),
            onTap: () => ref
                .watch(surgeryLocationEditorProvider)
                .show(context, ref, location),
          ).withDismissible(
            context,
            key: ValueKey(location),
            onDismissed: () {
              ref
                  .watch(supportDataNotifierProvider.notifier)
                  .updateSurgeryLocation(
                    location,
                    crudAction: CrudAction.delete,
                  );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: '__surgery_locations_page_fab_button_key__',
        onPressed: () {
          ref.watch(surgeryLocationEditorProvider).show(context, ref, null);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// Editor for surgery location
class SurgeryLocationEditor {
  const SurgeryLocationEditor();

  Future<SurgeryLocationModel?> show(
    BuildContext context,
    WidgetRef ref,
    SurgeryLocationModel? model,
  ) async {
    final titleSuffix = model == null ? 'Add' : 'Edit';

    final surgeryLocationModel = model ?? SurgeryLocationModelX.zero();

    final res =
        await AppVars.rootContext.showMultiInputModal<Map<String, dynamic>?>(
      title: '$titleSuffix Surgery Location',
      dialogModels: [
        InputDialogModel(
          label: SurgeryLocationProps.name.name,
          value: surgeryLocationModel.name,
        ),
        InputDialogModel(
          label: SurgeryLocationProps.address.name,
          value: surgeryLocationModel.address,
        ),
        InputDialogModel(
          label: SurgeryLocationProps.phone.name,
          value: surgeryLocationModel.phone,
        ),
      ],
    );

    if (res == null) return null;

    surgeryLocationModel
      ..name = res[SurgeryLocationProps.name.name] as String?
      ..address = res[SurgeryLocationProps.address.name] as String?
      ..phone = res[SurgeryLocationProps.phone.name] as String?;

    /// update the surgerylocation in database
    ref
        .watch(supportDataNotifierProvider.notifier)
        .updateSurgeryLocation(surgeryLocationModel);
    return surgeryLocationModel;
  }
}
