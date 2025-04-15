import 'package:auth_package/auth_package.dart';
import 'package:realm/realm.dart';

abstract class BaseRepository<T> {
  Future<List<T>> getAll();
  Future<T?> getById(String id);
  Future<void> insert(T item);
  Future<void> update(T item);
  Future<void> delete(String id);
}

abstract class RealmRepository<T> implements BaseRepository<T> {
  const RealmRepository(this.realm, this.authUser);

  final Realm realm;
  final AuthUser authUser;
}
