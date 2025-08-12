part of 'collections.dart';

class UserCollection extends BaseCollection<UserModel>
    with SyncManager<UserModel> {
  UserCollection(super.realmDatabase);

  /// The path to the user collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.user.name}';

  @override
  String getPrimaryKey(UserModel model) => model.userID;

  @override
  UserModel mapToModel(Map<String, dynamic> json) => UserModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(UserModel model) => model.toJson();

  @override
  Future<void> addToFirestore(UserModel model) => pushToFirestore(model);

  @override
  Future<void> add(UserModel model) {
    return realm.writeAsync(() {
      model.timestamp = ModelUtils.getTimestamp;
      realm.add<UserModel>(model, update: true);
      pushToFirestore(model);
    });
  }
}
