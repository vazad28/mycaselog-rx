import 'package:realm/realm.dart';

import '../../../data_package.dart';

// SettingsRepository
class SettingsRepository extends Repository<SettingsModel> {
  SettingsRepository({required super.dataSource});

  @override
  FirestoreCollection<SettingsModel> get firestoreCollection =>
      dataSource.firestoreCollections.settings;

  @override
  RealmCollection<SettingsModel> get realmCollection =>
      dataSource.realmCollections.settings;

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
