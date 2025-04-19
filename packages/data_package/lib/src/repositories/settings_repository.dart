import 'package:realm/realm.dart';

import '../../data_package.dart';

// SettingsRepository
class SettingsRepository extends Repository<SettingsModel> {
  SettingsRepository({
    required super.realmCollections,
    required super.firestoreCollections,
    required super.authUser,
  });

  @override
  FirestoreCollection<SettingsModel> get firestoreCollection =>
      firestoreCollections.settings;

  @override
  RealmCollection<SettingsModel> get realmCollection =>
      realmCollections.settings;

  @override
  RealmSyncMetadata<SettingsModel> get syncMetadata =>
      realmCollections.createMetadata<SettingsModel>();

  @override
  Future<void> delete(String id) async {
    throw UnimplementedError();
  }

  @override
  RealmResults<SettingsModel> getAll() {
    throw UnimplementedError();
  }

  @override
  SettingsModel? getById(String id) {
    throw UnimplementedError();
  }

  @override
  RealmResults<SettingsModel> getSinceTimestamp(int timestamp) {
    throw UnimplementedError();
  }

  @override
  Future<void> save(SettingsModel item) async {
    throw UnimplementedError();
  }
}
