import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ui_package/ui_package.dart';

import 'user_profile_provider.dart';

mixin UserProfileMixin {
  // Notifier getter
  UserProfileNotifier _notifier(WidgetRef ref) =>
      ref.watch(userProfileNotifierProvider.notifier);

  /// Event based actions
  void updateDisplayName(WidgetRef ref, String? displayName) =>
      _notifier(ref).updateDisplayName(displayName);

  void updateUserSpeciality(WidgetRef ref, SurgicalSpeciality speciality) =>
      _notifier(ref).updateSpeciality(speciality);

  void updateSubSpeciality(WidgetRef ref, String? subSpeciality) => ref
      .watch(userProfileNotifierProvider.notifier)
      .updateSubSpeciality(subSpeciality);

  void uploadAvatar(WidgetRef ref, ImageSource imageSource) =>
      _notifier(ref).uploadAvatar(imageSource);

  void updateAbout(WidgetRef ref, String? aboutText) =>
      _notifier(ref).updateAbout(aboutText);

  /// State based getters
  String? userProfilePhotoUrl(WidgetRef ref) => ref.watch(
        userProfileNotifierProvider.select((value) => value.photoUrl),
      );
  String? userDisplayName(WidgetRef ref) => ref.watch(
        userProfileNotifierProvider.select((value) => value.displayName),
      );

  String? userSpeciality(WidgetRef ref) => ref.watch(
        userProfileNotifierProvider.select((value) => value.speciality),
      );
  String? userSubSpeciality(WidgetRef ref) => ref.watch(
        userProfileNotifierProvider.select((value) => value.subSpeciality),
      );
  int? userMemberSince(WidgetRef ref) => ref.watch(
        userProfileNotifierProvider.select((value) => value.creationTime),
      );
  String? userAboutMe(WidgetRef ref) => ref.watch(
        userProfileNotifierProvider.select((value) => value.about),
      );
}
