import 'package:realm/realm.dart';

import '../../data_package.dart';

class TemplatesRepository extends Repository<TemplateModel> {
  TemplatesRepository({
    required super.realmCollections,
    required super.firestoreCollections,
    required super.authUser,
  });

  @override
  FirestoreCollection<TemplateModel> get firestoreCollection =>
      firestoreCollections.templates;

  @override
  RealmCollection<TemplateModel> get realmCollection =>
      realmCollections.templates;

  @override
  RealmSyncMetadata<TemplateModel> get syncMetadata =>
      realmCollections.createMetadata<TemplateModel>();

  @override
  Future<void> delete(String id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  RealmResults<TemplateModel> getAll() {
    // TODO: implement getAll
    throw UnimplementedError();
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
