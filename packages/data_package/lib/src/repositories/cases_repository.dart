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

// class CasesRepository extends Repository<CaseModel> {
//   CasesRepository({
//     required super.realm,
//     required super.authUser,
//     required super.firestore,
//   }) {
//     final realmSource = RealmCaseSource(realm, user.id);
//     final firestoreSource = FirestoreCaseSource(user.id);
//     final metadataSource = RealmSyncMetadataSource<CaseModel>(realm, user.id);

//     _syncManager = SyncManagerImpl<CaseModel>(
//       realmSource: realmSource,
//       firestoreSource: firestoreSource,
//       metadataSource: metadataSource,
//     );
//   }

//   late final SyncManagerImpl<CaseModel> _syncManager;

//   @override
//   RealmResults<CaseModel> getAll() {
//     const orderByField = 'surgeryDate'; // Field to sort by
//     const orderByType = OrderByType.descending; // Sort order

//     return realm.query<CaseModel>(
//       r'ownerId == $0 AND removed == 0 SORT($1 $2)',
//       [authUser.id, orderByField, orderByType],
//     );
//   }

//   @override
//   Future<void> delete(String id) {
//     // TODO: implement delete
//     throw UnimplementedError();
//   }

//   @override
//   CaseModel? getById(String id) {
//     // TODO: implement getById
//     throw UnimplementedError();
//   }

//   @override
//   Future<void> save(CaseModel item) {
//     // TODO: implement insert
//     throw UnimplementedError();
//   }

//   @override
//   RealmResults<CaseModel> getSinceTimestamp(int timestamp) {
//     // TODO: implement getSinceTimestamp
//     throw UnimplementedError();
//   }
// }
