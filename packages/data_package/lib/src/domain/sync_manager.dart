import 'package:realm/realm.dart';

/// abstract class to for creating a sync meta storing class
abstract class SyncMetadata<T> {
  Future<int> getLastSyncedTimestamp();
  Future<void> setLastSyncedTimestamp(int timestamp);
}

/// for model class that will be managed by sync manager to expose
/// timestamp property
abstract class Syncable extends RealmModel {
  int get timestamp;
}

abstract class Timestamped {
  int get timestamp;
}
