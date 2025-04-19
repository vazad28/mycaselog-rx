// UserRepository
import 'package:realm/realm.dart';

import '../../../data_package.dart';

class UserRepository extends Repository<UserModel> {
  UserRepository({required super.dataSource});

  @override
  FirestoreCollection<UserModel> get firestoreCollection =>
      dataSource.firestoreCollections.users;

  @override
  RealmCollection<UserModel> get realmCollection =>
      dataSource.realmCollections.users;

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
