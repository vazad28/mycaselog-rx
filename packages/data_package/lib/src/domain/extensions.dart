import 'package:realm/realm.dart';

enum CrudAction { upsert, delete }

extension RealmListCrud<T extends Object> on RealmList<T> {
  void crud(
    T item, {
    required String Function(T) getId,
    required CrudAction action,
  }) {
    final itemId = getId(item);
    final index = indexWhere((e) => getId(e) == itemId);

    switch (action) {
      case CrudAction.upsert:
        if (index >= 0) {
          this[index] = item;
        } else {
          add(item);
        }
        break;

      case CrudAction.delete:
        if (index >= 0) {
          removeAt(index);
        }
        break;
    }
  }
}
