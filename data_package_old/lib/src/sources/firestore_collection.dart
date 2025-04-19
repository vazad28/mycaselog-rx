// lib/src/sources/firestore/cases_firestore_collection.dart

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../data_package.dart';

class FirestoreCollection<T> {
  FirestoreCollection(
      {required this.firestore,
      required this.userID,
      required this.toJson,
      required this.fromJson});

  final FirebaseFirestore firestore;
  final String userID;
  final Map<String, dynamic> Function(T) toJson;
  final T Function(Map<String, dynamic> json) fromJson;

  Future<void> upload(T model, String id) async {
    await firestore.collection(_collectionPath()).doc(id).set(toJson(model));
  }

  Future<void> uploadAll(List<T> models) async {
    final batch = firestore.batch();
    for (final model in models) {
      final id = _getId(model);
      final doc = firestore.collection(_collectionPath()).doc(id);
      batch.set(doc, _toJson(model));
    }
    await batch.commit();
  }

  Future<List<T>> downloadChangedSince(int lastSyncedTimestamp) async {
    final querySnapshot = await firestore
        .collection(_collectionPath())
        .where('timestamp', isGreaterThan: lastSyncedTimestamp)
        .get();

    return querySnapshot.docs.map((doc) => _fromJson(doc.data())).toList();
  }

  String _collectionPath() => '$userID/${T.toString()}';
}
