import 'package:realm/realm.dart';
import 'package:ulid/ulid.dart';

import '../model_utils.dart';

part 'error_log.realm.dart';

@RealmModel()
class _ErrorLog {
  @PrimaryKey()
  late String id; // Initialize directly with the getter
  late String? code;
  late String? message;
  late String? stackTrace;
  late int? timestamp;
  late bool synced = false; // Default to false, assuming unsynced initially
}

extension ErrorLogX on ErrorLog {
  static ErrorLog zero() {
    final timestamp = ModelUtils.getTimestamp;

    return ErrorLog(
      ModelUtils.uniqueID,
      timestamp: timestamp,
    );
  }
}
