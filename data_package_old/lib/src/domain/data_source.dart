import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realm/realm.dart';

class DataSource {
  DataSource({
    required this.userID,
    required this.firestore,
    required this.realm,
  });

  String userID;
  Realm realm;
  FirebaseFirestore firestore;
}
