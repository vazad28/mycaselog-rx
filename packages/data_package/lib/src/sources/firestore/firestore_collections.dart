import 'package:cloud_firestore/cloud_firestore.dart';

import '../sources.dart';

class FirestoreCollections {
  FirestoreCollections({
    required this.firestore,
    required this.userID,
  });

  final FirebaseFirestore firestore;
  final String userID;

  CasesFirestoreCollection? _cases;
  CasesFirestoreCollection get cases =>
      _cases ??= CasesFirestoreCollection(firestore, userID);
}
