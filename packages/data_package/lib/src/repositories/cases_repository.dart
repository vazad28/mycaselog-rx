import 'package:realm/realm.dart';
import '../models/cases/case_model.dart';
import 'base_repository.dart';

class CasesRepository extends RealmRepository<CaseModel> {
  CasesRepository(super.realm, super.authUser);

  @override
  Future<List<CaseModel>> getAll() async {
    return realm
        .all<CaseModel>()
        .query('ownerId == \$0', [authUser.id]).toList();
  }

  @override
  Future<void> delete(String id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<CaseModel?> getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  Future<void> insert(CaseModel item) {
    // TODO: implement insert
    throw UnimplementedError();
  }

  @override
  Future<void> update(CaseModel item) {
    // TODO: implement update
    throw UnimplementedError();
  }

  // Implement getById, insert, update, delete...
}
