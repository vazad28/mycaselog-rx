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

  void crudSimple({
    required T? oldValue,
    required T? newValue,
  }) {
    if (oldValue == null && newValue == null) {
      return;
    }

    if (oldValue != null && newValue != null) {
      // Replace old value with new value if old value exists
      final index = indexOf(oldValue);
      if (index != -1) {
        this[index] = newValue;
      } else {
        add(newValue); // If old value doesn't exist, add the new value
      }
    } else if (oldValue == null && newValue != null) {
      // Add new value if old value is null
      add(newValue);
    } else if (oldValue != null && newValue == null) {
      // Delete old value if new value is null and old value exists
      remove(oldValue);
    }
  }
}
