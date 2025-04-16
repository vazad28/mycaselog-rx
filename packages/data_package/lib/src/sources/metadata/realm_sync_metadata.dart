import 'package:realm/realm.dart';

import '../../../data_package.dart';

class RealmSyncMetadata<T> implements SyncMetadataSource<T> {
  RealmSyncMetadata({required this.realm, required this.userID});
  final Realm realm;
  final String userID;

  @override
  Future<int> getLastSyncedTimestamp() async {
    final meta = realm.find<SyncMetadataModel>('${T}_$userID');
    return meta?.lastSyncedTimestamp ?? 0;
  }

  @override
  Future<void> setLastSyncedTimestamp(int timestamp) async {
    final id = '${T}_$userID';
    realm.write(() {
      realm.add(SyncMetadataModel(id, timestamp), update: true);
    });
  }
}
