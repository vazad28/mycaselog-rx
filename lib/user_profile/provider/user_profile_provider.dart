import 'package:data_package/data_package.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/src/annotations/surgery_speciality.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/providers/providers.dart';

part '../../generated/user_profile/provider/user_profile_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class UserProfileNotifier extends _$UserProfileNotifier {
  @override
  UserModel build() {
    final sub =
        ref.watch(dbProvider).userCollection.getAll().changes.listen((data) {
      print(data.toEJson());
      if (data.results.isNotEmpty) {
        state = data.results.last.toUnmanaged();
      }
    });

    ref.onDispose(sub.cancel);

    return UserModelX.fromUser(ref.read(authUserProvider));
  }

  UserCollection get userCollection => ref.watch(dbProvider).userCollection;

  void updateSpeciality(SurgicalSpeciality speciality) {
    userCollection.upsert(() => state..speciality = speciality.name);
  }
}
