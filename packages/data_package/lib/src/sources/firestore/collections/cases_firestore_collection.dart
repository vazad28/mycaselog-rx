// lib/src/sources/firestore/cases_firestore_collection.dart

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../data_package.dart';

class CasesFirestoreCollection extends FirestoreCollection<CaseModel> {
  CasesFirestoreCollection(this.firestore, this.userID);

  final FirebaseFirestore firestore;
  final String userID;

  @override
  String get path => getFirestoreDataPath(userID, DbCollection.cases.name);

  @override
  Future<void> upload(CaseModel model) async {
    try {
      final docRef = firestore.doc('$path/${model.caseID}');
      await docRef.set(model.toJson(), SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw mappedFirestoreFailure(e);
    } catch (e) {
      // rethrow unknown exceptions as a fallback
      throw UnknownFirestoreFailure(e.toString());
    }
  }

  @override
  Future<void> uploadAll(List<CaseModel> models) async {
    final batch = firestore.batch();
    for (final model in models) {
      final docRef = firestore.doc('$path/${model.caseID}');
      batch.set(docRef, model.toJson(), SetOptions(merge: true));
    }
    await batch.commit();
  }

  @override
  Future<List<CaseModel>> downloadChangedSince(int lastSyncedTimestamp) async {
    final snapshot = await firestore
        .collection(path)
        .where('timestamp', isGreaterThan: lastSyncedTimestamp)
        .get();

    return snapshot.docs.map((doc) => CaseModelX.fromJson(doc.data())).toList();
  }

  // @override
  // Future<int> getServerTimestamp() async {
  //   final snapshot = await firestore
  //       .collection('serverTime')
  //       .doc('now')
  //       .set({'timestamp': FieldValue.serverTimestamp()});

  //   final doc = await firestore.collection('serverTime').doc('now').get();
  //   final serverTime = doc.data()?['timestamp'] as Timestamp?;
  //   return serverTime?.millisecondsSinceEpoch ??
  //       DateTime.now().millisecondsSinceEpoch;
  // }
}
