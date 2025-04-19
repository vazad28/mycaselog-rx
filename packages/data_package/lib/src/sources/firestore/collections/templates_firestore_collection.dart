// lib/src/sources/firestore/templates_firestore_collection.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../../data_package.dart';

class TemplatesFirestoreCollection extends FirestoreCollection<TemplateModel> {
  TemplatesFirestoreCollection(this.firestore, this.userID);

  final FirebaseFirestore firestore;
  final String userID;

  @override
  String get path => getFirestoreDataPath(userID, DbCollection.templates.name);

  @override
  Future<void> upload(TemplateModel model) async {
    try {
      final docRef = firestore.doc('$path/${model.templateID}');
      await docRef.set(model.toJson(), SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw mappedFirestoreFailure(e);
    } catch (e) {
      throw UnknownFirestoreFailure(e.toString());
    }
  }

  @override
  Future<void> uploadAll(List<TemplateModel> models) async {
    final batch = firestore.batch();
    for (final model in models) {
      final docRef = firestore.doc('$path/${model.templateID}');
      batch.set(docRef, model.toJson(), SetOptions(merge: true));
    }
    await batch.commit();
  }

  @override
  Future<List<TemplateModel>> downloadChangedSince(
      int lastSyncedTimestamp) async {
    final snapshot = await firestore
        .collection(path)
        .where('timestamp', isGreaterThan: lastSyncedTimestamp)
        .get();

    return snapshot.docs
        .map((doc) => TemplateModelX.fromJson(doc.data()))
        .toList();
  }
}
