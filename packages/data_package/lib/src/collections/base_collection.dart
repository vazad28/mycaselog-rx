import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:realm/realm.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data_package.dart';

abstract class BaseCollection<T extends RealmObject> {
  BaseCollection(RealmDatabase realmDatabase)
      : realm = realmDatabase.realm, // Realm instance
        userID = realmDatabase.user.id, // User ID for the current user
        sharedPrefs = realmDatabase.sharedPrefs;

  final Realm realm;
  final String userID;
  final SharedPreferences sharedPrefs;

  // Firestore instance for accessing the database
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final String root = 'data';
  final String path = '';

  /// ////////////////////////////////////////////////////////////////////
  /// GETTERS to implement in collection class
  /// ////////////////////////////////////////////////////////////////////

  /// Function to retrieve the primary key value for a given model object.
  String getPrimaryKey(T model);

  /// Function to convert a Map<String, dynamic> to a model object.
  T mapToModel(Map<String, dynamic> json);

  /// Function to convert a model object to a Map<String, dynamic>.
  Map<String, dynamic> modelToMap(T model);

  // method to implement in concrete class using mixing method
  Future<void> addToFirestore(T model);

  /// ////////////////////////////////////////////////////////////////////
  /// Methods of abstract class
  /// ////////////////////////////////////////////////////////////////////

  // Getter for the Firestore collection reference
  CollectionReference<Map<String, dynamic>> get collectionRef =>
      firestore.collection(path); // Construct collection path

  // Retrieves a single item from Realm based on its primary key
  T? getSingle(String primaryKey) => realm.find<T>(primaryKey);

  // Retrieves all items from Realm, optionally sorted by a specific field
  RealmResults<T> getAll({
    String? orderByField,
    OrderByType orderByType = OrderByType.descending,
  }) {
    return orderByField == null
        ? realm.all<T>()
        : realm
            .query<T>('TRUEPREDICATE SORT($orderByField ${orderByType.type})');
  }

  // Retrieves all items from Realm, optionally sorted by a specific field
  RealmResults<T> getAllNotRemoved() {
    return realm.all<T>().query(r'removed == $0', [0]);
  }

  // Returns the total count of items in Realm for this collection
  int count({int removed = 0}) =>
      realm.all<T>().query(r'removed == $0', [removed]).length;

  // Add to databse to be implemented individually
  Future<void> add(T model);

  // Convenience method to use callback for updating a model instance directly
  Future<T> upsert(T Function() upsertCallback) async {
    return realm.writeAsync<T>(() {
      final model = realm.add<T>(
        upsertCallback.call(),
        update: true,
      );

      addToFirestore(model);
      return model;
    });
  }
}
