import 'package:realm/realm.dart';

import 'models.dart';

extension RealmListX<T> on List<T> {
  RealmList<T> get toRealmList => RealmList<T>(this);
}
