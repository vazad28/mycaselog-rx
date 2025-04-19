import 'package:realm/realm.dart';

import '../../data_package.dart';

class CasesRepository extends Repository<CaseModel> {
  CasesRepository({
    required super.realmCollections,
    required super.firestoreCollections,
    required super.authUser,
  });

  @override
  FirestoreCollection<CaseModel> get firestoreCollection =>
      firestoreCollections.cases;

  @override
  RealmCollection<CaseModel> get realmCollection => realmCollections.cases;

  @override
  RealmSyncMetadata<CaseModel> get syncMetadata =>
      realmCollections.createMetadata<CaseModel>();

  @override
  Future<void> delete(String id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  RealmResults<CaseModel> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
  }

  @override
  CaseModel? getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  RealmResults<CaseModel> getSinceTimestamp(int timestamp) {
    // TODO: implement getSinceTimestamp
    throw UnimplementedError();
  }

  @override
  Future<void> save(CaseModel item) {
    // TODO: implement save
    throw UnimplementedError();
  }
}
