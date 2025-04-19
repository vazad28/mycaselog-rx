import 'package:realm/realm.dart';

part 'sync_metadata_model.realm.dart';

@RealmModel()
class _SyncMetadataModel {
  @PrimaryKey()
  late String id; // e.g., "cases", "media", "notes"

  late int lastSyncedTimestamp; // Unix timestamp (ms)
}
