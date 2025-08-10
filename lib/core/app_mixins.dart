import 'package:data_package/data_package.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:media_manager/media_manager.dart';
import 'package:share_plus/share_plus.dart';
import 'package:ui_package/ui_package.dart';

import '../router/router.dart';
import '../support_data/support_data.dart';
import 'app_vars.dart';
import 'enums/app_enums.dart';
import 'providers/providers.dart';

mixin AppMixins {
  /// ////////////////////////////////////////////////////////////////////
  /// Collections Mixins
  /// ////////////////////////////////////////////////////////////////////
  StorageCollection storageCollection(WidgetRef ref) =>
      ref.watch(dbProvider).storageCollection;

  MediaCollection mediaCollection(WidgetRef ref) =>
      ref.watch(dbProvider).mediaCollection;

  CasesCollection casesCollection(WidgetRef ref) =>
      ref.watch(dbProvider).casesCollection;

  SettingsCollection settingsCollection(WidgetRef ref) =>
      ref.watch(dbProvider).settingsCollection;

  SupportDataCollection supportDataCollection(WidgetRef ref) =>
      ref.watch(dbProvider).supportDataCollection;

  LocalStorage localStore(WidgetRef ref) => ref.read(localStorageProvider);

  /// ////////////////////////////////////////////////////////////////////
  /// Show hide bottom nav bar Mixins
  /// ////////////////////////////////////////////////////////////////////
  void showBottomNavbar(WidgetRef ref) => updateBottomNavbar(ref, show: true);

  void hideBottomNavbar(WidgetRef ref) => updateBottomNavbar(ref, show: false);

  void updateBottomNavbar(WidgetRef ref, {required bool show}) {
    ref.watch(bottomNavVisibilityProvider.notifier).update(value: show);
  }

  /// ////////////////////////////////////////////////////////////////////
  /// Media Mixins
  /// ////////////////////////////////////////////////////////////////////
  /// share Media List
  Future<void> shareMedia(
    WidgetRef ref, {
    required List<MediaModel> mediaModels,
  }) async {
    final mediaFiles = await Future.wait(
      mediaModels.map((e) {
        return AppCacheManager.instance.getSingleFile(e.mediumUri!);
      }),
    );

    await SharePlus.instance.share(
      ShareParams(
        files: mediaFiles.map((e) => XFile(e.path)).toList(),
        subject: S.current.mediaShareSubjectLine,
        text: '${S.current.media} ${S.current.media}',
      ),
    );
  }

  /// delete case media
  Future<void> deleteMedia(
    WidgetRef ref,
    MediaModel mediaModel,
  ) async {
    try {
      /// delete media from storage
      await storageCollection(ref).deleteMedia(mediaModel);
    } on FirebaseException catch (error) {
      debugPrint(error.toString());
    } finally {
      /// delete from firestore because we need to make sure the error deleting
      /// files does not compromise this part
      await ref
          .watch(dbProvider)
          .mediaCollection
          .upsert(() => mediaModel..removed = 1);
    }
  }

  void retryMediaUpload(WidgetRef ref, MediaModel mediaModel) {
    mediaCollection(ref)
        .add(mediaModel.toUnmanaged()..status = MediaStatus.queued);
  }

  Future<void> changeMediaDate(WidgetRef ref, MediaModel mediaModel) async {
    final dateTimePicked = await ref.read(dialogServiceProvider).openDatePicker(
          initialDate:
              DateTime.fromMillisecondsSinceEpoch(mediaModel.createdAt),
        );

    /// of no date time selected - nothing doing
    if (dateTimePicked == null) return;

    return mediaCollection(ref).changeTimelineMediaTimestamp(
      [mediaModel],
      dateTimePicked.millisecondsSinceEpoch,
    );
  }

  /// Active fields list to watch in multiple pages
  List<ActivableCaseField> watchActiveFieldsList(WidgetRef ref) {
    return ref.watch(
      supportDataNotifierProvider.select((supportData) {
        return supportData.activeBasicFields.isEmpty
            ? ActivableCaseField.values
            : supportData.activeBasicFields
                .map((name) => ActivableCaseField.values.byName(name))
                .whereType<ActivableCaseField>()
                .toList();
      }),
    );
  }

  /// ////////////////////////////////////////////////////////////////////
  /// Speciality Picker
  /// ////////////////////////////////////////////////////////////////////
  Future<SurgicalSpeciality?> showSpecialityPicker({
    required BuildContext context,
    required WidgetRef ref,
  }) async {
    final speciality = ref
        .read(dbProvider)
        .userCollection
        .getSingle(ref.read(authUserProvider).id)
        ?.speciality;

    final specialitiesMap = SurgicalSpeciality.values.asNameMap();

    final items = specialitiesMap.entries
        .map(
          (e) => RadioSelectOption(
            title: e.value.titleCase,
            value: e.key,
          ),
        )
        .toList();

    final selected = await AppVars.rootContext.openAnimationModal<String>(
      RadioSelectModal(
        selectedOption: speciality == null ? [] : [speciality],
        options: items,
        title: '${S.of(context).select} ${S.of(context).speciality}',
      ),
    );

    if (selected == null) return null;

    final selectedEnum = SurgicalSpeciality.values.byName(selected);
    if (selectedEnum == null) return null;

    return selectedEnum;
  }
}
