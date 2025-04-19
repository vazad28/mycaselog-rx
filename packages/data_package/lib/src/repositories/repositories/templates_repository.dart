import 'package:realm/realm.dart';

import '../../../data_package.dart';

class TemplatesRepository extends Repository<TemplateModel> {
  TemplatesRepository({required super.dataSource});

  @override
  FirestoreCollection<TemplateModel> get firestoreCollection =>
      dataSource.firestoreCollections.templates;

  @override
  RealmCollection<TemplateModel> get realmCollection =>
      dataSource.realmCollections.templates;

  @override
  Future<void> delete(String id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  RealmResults<TemplateModel> getAll() {
    return realmCollection.getAll();
  }

  @override
  TemplateModel? getById(String id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  RealmResults<TemplateModel> getSinceTimestamp(int timestamp) {
    // TODO: implement getSinceTimestamp
    throw UnimplementedError();
  }

  @override
  Future<void> save(TemplateModel item) {
    // TODO: implement save
    throw UnimplementedError();
  }
}
