import 'package:realm/realm.dart';

import '../../../data_package.dart';

class SyncMetadata<T> {
  SyncMetadata({required this.realm, required this.userID});
  final Realm realm;
  final String userID;

  Future<int> getLastSyncedTimestamp() async {
    final meta = realm.find<SyncMetadataModel>('${T}_$userID');
    return meta?.lastSyncedTimestamp ?? 0;
  }

  Future<void> setLastSyncedTimestamp(int timestamp) async {
    final id = '${T}_$userID';
    realm.write(() {
      realm.add(SyncMetadataModel(id, timestamp), update: true);
    });
  }
}
