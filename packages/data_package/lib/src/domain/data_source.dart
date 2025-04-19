import '../sources/sources.dart';

class DataSource {
  DataSource({
    required this.userID,
    required this.firestoreCollections,
    required this.realmCollections,
  });

  String userID;
  RealmCollections realmCollections;
  FirestoreCollections firestoreCollections;
}
