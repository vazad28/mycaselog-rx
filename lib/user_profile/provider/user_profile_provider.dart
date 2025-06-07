import 'dart:io' show File;

import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';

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
      //print(data.toString());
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

  void updateDisplayName(String? displayName) {
    userCollection.upsert(() => state..displayName = displayName);
  }

  void updateSubSpeciality(String? subSpeciality) {
    userCollection.upsert(() => state..subSpeciality = subSpeciality);
  }

  void updateAbout(String? aboutText) {
    userCollection.upsert(() => state..about = aboutText);
  }

  /// Upload user avatar photo
  Future<void> uploadAvatar(ImageSource imageSource) async {
    final localFile = await ImagePicker().pickImage(
      source: imageSource,
      imageQuality: 90,
      maxHeight: 600,
      maxWidth: 600,
    );

    if (localFile == null) return; //like a pick was cancelled

    final file = File(localFile.path);

    await ref
        .watch(dbProvider)
        .storageCollection
        .uploadAvatar(file)
        .then((value) {
      ref.watch(dialogServiceProvider).showSnackBar('success');
      state = state..photoUrl = value;
    }).catchError((err) async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      ref
          .watch(dialogServiceProvider)
          .showSnackBar('Error in uploading new avatar');
    });
  }
}

@riverpod
UserStatsModel userMiniStats(Ref ref) {
  return UserStatsModel(
    cases: ref.watch(dbProvider).casesCollection.count(),
    media: ref.watch(dbProvider).mediaCollection.count(),
    notes: ref.watch(dbProvider).notesCollection.count(),
  );
}
