import 'package:cloud_firestore/cloud_firestore.dart';

import '../sources.dart';

class FirestoreCollections {
  FirestoreCollections({
    required this.firestore,
    required this.userID,
    required this.connectivityChecker,
  });

  final FirebaseFirestore firestore;
  final String userID;
  final bool connectivityChecker;

  CasesFirestoreCollection? _cases;
  CasesFirestoreCollection get cases =>
      _cases ??= CasesFirestoreCollection(firestore, userID);
}
