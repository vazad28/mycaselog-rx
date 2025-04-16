import 'package:realm/realm.dart';

import '../sources.dart';

class RealmCollections {
  RealmCollections({
    required this.realm,
    required this.userID,
  });

  final Realm realm;
  final String userID;

  /// a getter of realm instance if needed
  Realm get realmInstance => realm;

  RealmSyncMetadata<T> createMetadata<T extends RealmObject>() {
    return RealmSyncMetadata<T>(realm: realm, userID: userID);
  }

  CasesRealmCollection? _cases;
  CasesRealmCollection get cases =>
      _cases ??= CasesRealmCollection(realm, userID);
}
