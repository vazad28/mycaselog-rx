abstract class SyncMetadataSource<T> {
  Future<int> getLastSyncedTimestamp();
  Future<void> setLastSyncedTimestamp(int timestamp);
}
