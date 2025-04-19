// UserRepository
import 'package:realm/realm.dart';

import '../../data_package.dart';

class UserRepository extends Repository<UserModel> {
  UserRepository({
    required super.realmCollections,
    required super.firestoreCollections,
    required super.authUser,
  });

  @override
  FirestoreCollection<UserModel> get firestoreCollection =>
      firestoreCollections.users;

  @override
  RealmCollection<UserModel> get realmCollection => realmCollections.users;

  @override
  RealmSyncMetadata<UserModel> get syncMetadata =>
      realmCollections.createMetadata<UserModel>();

  @override
  Future<void> delete(String id) async {
    // Implement the delete operation
    throw UnimplementedError();
  }

  @override
  RealmResults<UserModel> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
  }

  @override
  UserModel? getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  RealmResults<UserModel> getSinceTimestamp(int timestamp) {
    // TODO: implement getSinceTimestamp
    throw UnimplementedError();
  }

  @override
  Future<void> save(UserModel item) async {
    // TODO: implement save
    throw UnimplementedError();
  }
}
