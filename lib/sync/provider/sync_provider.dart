import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/providers/providers.dart';

part '../../generated/sync/provider/sync_provider.g.dart';

@riverpod
class SyncCollectionsMap extends _$SyncCollectionsMap {
  @override
  Map<DbCollection, BaseCollection> build() {
    final database = ref.watch(dbProvider);

    final collectionsMap = <DbCollection, BaseCollection>{
      DbCollection.cases: database.casesCollection,
      DbCollection.media: database.mediaCollection,
      DbCollection.timelineNotes: database.timelineNotesCollection,
      DbCollection.notes: database.notesCollection,
      DbCollection.templates: database.templatesCollection,
      DbCollection.supportData: database.supportDataCollection,
      DbCollection.settings: database.settingsCollection,
    };

    return collectionsMap;
  }
}

@Riverpod(keepAlive: true)
class SyncNotifier extends _$SyncNotifier {
  @override
  AsyncState<List<String>> build(DbCollection dbCollection) {
    return const AsyncStateInit<List<String>>();
  }

  void syncCollection({int? timestamp}) {
    final collectionsMap = ref.read(syncCollectionsMapProvider);
    final collection = collectionsMap[dbCollection];

    if (collection == null) {
      state = const AsyncStateFailure<List<String>>(
        AppFailure(message: 'No such collection'),
      );
      return;
    }

    state = const AsyncStateLoading<List<String>>();

    collection.syncByTimestamp(timestamp: timestamp).then((ids) async {
      state = AsyncStateSuccess<List<String>>(ids);
    }).catchError((Object? err) {
      state =
          AsyncStateFailure<List<String>>(AppFailure(message: err.toString()));
    });
  }
}
