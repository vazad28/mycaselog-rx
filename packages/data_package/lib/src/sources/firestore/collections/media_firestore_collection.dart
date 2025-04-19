// lib/src/sources/firestore/media_firestore_collection.dart

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../data_package.dart';

class MediaFirestoreCollection extends FirestoreCollection<MediaModel> {
  MediaFirestoreCollection(this.firestore, this.userID);

  final FirebaseFirestore firestore;
  final String userID;

  @override
  String get path => getFirestoreDataPath(userID, DbCollection.media.name);

  @override
  Future<void> upload(MediaModel model) async {
    try {
      final docRef = firestore.doc('$path/${model.mediaID}');
      await docRef.set(model.toJson(), SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw mappedFirestoreFailure(e);
    } catch (e) {
      throw UnknownFirestoreFailure(e.toString());
    }
  }

  @override
  Future<void> uploadAll(List<MediaModel> models) async {
    final batch = firestore.batch();
    for (final model in models) {
      final docRef = firestore.doc('$path/${model.mediaID}');
      batch.set(docRef, model.toJson(), SetOptions(merge: true));
    }
    await batch.commit();
  }

  @override
  Future<List<MediaModel>> downloadChangedSince(int lastSyncedTimestamp) async {
    final snapshot = await firestore
        .collection(path)
        .where('timestamp', isGreaterThan: lastSyncedTimestamp)
        .get();

    return snapshot.docs
        .map((doc) => MediaModelX.fromJson(doc.data()))
        .toList();
  }
}
