import 'package:collection/collection.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/failure/app_failures.dart';
import '../sync.dart';

final collectionsOrder = [
  DbCollection.cases,
  DbCollection.media,
  DbCollection.timelineNotes,
  DbCollection.notes,
  DbCollection.templates,
  DbCollection.supportData,
  DbCollection.settings,
];

final List<Duration> syncDurations = [
  const Duration(hours: 48),
  const Duration(days: 4),
  const Duration(days: 7),
  const Duration(days: 28),
  const Duration(days: 112),
];

class SyncView extends ConsumerWidget {
  const SyncView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collectionsOrder = [
      DbCollection.cases,
      DbCollection.media,
      DbCollection.timelineNotes,
      DbCollection.notes,
      DbCollection.templates,
      DbCollection.supportData,
      DbCollection.settings,
    ];

    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemCount: collectionsOrder.length,
      itemBuilder: (context, index) {
        final dbCollection = collectionsOrder[index];

        final syncState = ref.watch(syncNotifierProvider(dbCollection));
        final notifier = ref.watch(syncNotifierProvider(dbCollection).notifier);

        return ListTile(
          minTileHeight: kToolbarHeight,
          title: Text(
            dbCollection.name.titleCase,
            style: context.textTheme.titleMedium,
          ),
          trailing: syncState.maybeMap(
            success: (syncedIds) => TextButton(
              onPressed: () {
                if (!syncState.isLoading) _onPressed(context, notifier);
              },
              child: Text('${syncedIds.length}'),
            ),
            loading: (_) => const CircularProgressIndicator.adaptive(),
            failure: (e) {
              e.toAppFailure().log();
              return const Text('Error');
            },
            orElse: () => TextButton(
              onPressed: () async {
                if (!syncState.isLoading) {
                  final duration = await _onPressed(context, notifier);

                  if (duration == null && context.mounted) {
                    Navigator.pop(context);
                  }

                  /// if we have selected all the duration is zero
                  if (duration == Duration.zero) {
                    return notifier.syncCollection();
                  }

                  notifier.syncCollection(
                    timestamp: DateTime.now()
                        .subtract(duration!)
                        .millisecondsSinceEpoch,
                  );
                }
              },
              child: const Text('sync'),
            ),
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return const Divider(
          height: 0.5,
          indent: 16,
          endIndent: 16,
        );
      },
    );
  }

  Future<Duration?> _onPressed(BuildContext context, SyncNotifier notifier) {
    return context.openDraggableBottomActionSheet<Duration>(
      actionSheet: BottomActionSheet<Duration>(
        title: 'Select sync duration',
        actions: syncDurations.mapIndexed((index, duration) {
          final durationInDays = duration.inDays;

          final title = durationInDays > 7
              ? '${(durationInDays / 7).round()} weeks'
              : '$durationInDays days';

          return BottomSheetAction(
            title: title,
            value: duration,
          );
        }).toList()
          ..add(
            const BottomSheetAction<Duration>(
              title: 'All',
              value: Duration.zero,
            ),
          ),
      ),
    );
  }
}
