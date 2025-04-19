abstract class SyncMetadataSource<T> {
  Future<int> getLastSyncedTimestamp();
  Future<void> setLastSyncedTimestamp(int timestamp);
}

/// abstract class to for creating a sync meta storing class
abstract class SyncMetadata<T> {
  Future<int> getLastSyncedTimestamp();
  Future<void> setLastSyncedTimestamp(int timestamp);
}
