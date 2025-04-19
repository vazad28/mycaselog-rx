// lib/src/sources/firestore/users_firestore_collection.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../../../data_package.dart';

class UsersFirestoreCollection extends FirestoreCollection<UserModel> {
  UsersFirestoreCollection(this.firestore, this.userID);

  final FirebaseFirestore firestore;
  final String userID;

  @override
  String get path => getFirestoreDataPath(userID, DbCollection.user.name);

  @override
  Future<void> upload(UserModel model) async {
    try {
      final docRef = firestore.doc('$path/${model.userID}');
      await docRef.set(model.toJson(), SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw mappedFirestoreFailure(e);
    } catch (e) {
      throw UnknownFirestoreFailure(e.toString());
    }
  }

  @override
  Future<void> uploadAll(List<UserModel> models) async {
    final batch = firestore.batch();
    for (final model in models) {
      final docRef = firestore.doc('$path/${model.userID}');
      batch.set(docRef, model.toJson(), SetOptions(merge: true));
    }
    await batch.commit();
  }

  @override
  Future<List<UserModel>> downloadChangedSince(int lastSyncedTimestamp) async {
    final snapshot = await firestore
        .collection(path)
        .where('timestamp', isGreaterThan: lastSyncedTimestamp)
        .get();

    return snapshot.docs.map((doc) => UserModelX.fromJson(doc.data())).toList();
  }
}
