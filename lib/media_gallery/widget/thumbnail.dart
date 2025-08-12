import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:media_manager/media_manager.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_mixins.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';

enum ThumbnailActionsEnum { deleteMedia, shareMedia, changeDate, retry }

final thumbnailActions = [
  BottomSheetAction<ThumbnailActionsEnum>(
    value: ThumbnailActionsEnum.deleteMedia,
    title: ThumbnailActionsEnum.deleteMedia.titleCase,
    icon: Icons.delete,
  ),
  BottomSheetAction<ThumbnailActionsEnum>(
    value: ThumbnailActionsEnum.shareMedia,
    title: ThumbnailActionsEnum.shareMedia.titleCase,
    icon: Icons.share,
  ),
  BottomSheetAction<ThumbnailActionsEnum>(
    value: ThumbnailActionsEnum.retry,
    title: ThumbnailActionsEnum.retry.titleCase,
    icon: Icons.upload,
  ),
  BottomSheetAction<ThumbnailActionsEnum>(
    value: ThumbnailActionsEnum.changeDate,
    title: ThumbnailActionsEnum.retry.titleCase,
    icon: Icons.calendar_month,
  ),
];

final mediaModelProvider =
    StreamProvider.autoDispose.family<MediaModel, String>((ref, id) async* {
  final mediaObject = ref.watch(dbProvider).mediaCollection.getSingle(id);

  yield* mediaObject?.changes.map((event) => event.object) ??
      const Stream.empty();
});

class Thumbnail extends ConsumerWidget with AppMixins {
  const Thumbnail({
    required this.mediaModel,
    this.fit = BoxFit.cover,
    this.width,
    this.onTap,
    this.onLongPress,
    super.key,
  });

  final MediaModel mediaModel;
  final double? width;
  final BoxFit? fit;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (mediaModel.status == MediaStatus.success) {
      return _Thumbnail(
        mediaModel: mediaModel,
        fit: fit,
        width: width,
        onTap: onTap,
        onLongPress: onLongPress,
      );
    }

    return Consumer(
      builder: (context, ref, child) {
        final mediaModelAsync =
            ref.watch(mediaModelProvider(mediaModel.mediaID));

        return AsyncValueWidget(
          value: mediaModelAsync,
          data: (model) => Stack(
            alignment: AlignmentDirectional.center,
            children: [
              _Thumbnail(
                mediaModel: model,
                fit: fit,
                width: width,
                onTap: onTap,
                onLongPress: onLongPress,
              ),
              if (model.status == MediaStatus.failed)
                Center(
                  child: Icon(Icons.error, color: Colors.red.shade400),
                ),

              /// important else it will be a loop
              /// If we are saying failed, we cant keep uploading
              if (mediaModel.status != MediaStatus.failed &&
                  mediaModel.status != MediaStatus.cancelled &&
                  mediaModel.status != MediaStatus.removed)
                MediaUploadOverlayWidget(
                  key: Key(
                    '__media_upload_overlay_widget_${mediaModel.mediaID}__',
                  ),
                  mediaModel: model,
                  width: width,
                  uploadController: MediaManager.getUploadController(
                    mediaModel: mediaModel,
                    mediaUploadService: ref.read(imageUploadServiceProvider),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Thumbnail extends ConsumerWidget with AppMixins {
  const _Thumbnail({
    required this.mediaModel,
    this.fit = BoxFit.cover,
    this.width,
    this.onTap,
    this.onLongPress,
  });

  final MediaModel mediaModel;
  final double? width;
  final BoxFit? fit;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress ??
          () async {
            final appAction =
                await context.openBottomActionSheet<ThumbnailActionsEnum>(
              actionSheet: BottomActionSheet<ThumbnailActionsEnum>(
                actions: thumbnailActions,
                title: S.of(context).selectAction,
              ),
            );
            if (appAction == null) return;
            if (!context.mounted) return;
            return switch (appAction) {
              ThumbnailActionsEnum.deleteMedia => context
                    .showConfirmDialog(S.current.contentHardDeleteWarning)
                    .then((res) {
                  if (res) deleteMedia(ref, mediaModel);
                }),
              ThumbnailActionsEnum.shareMedia =>
                shareMedia(ref, mediaModels: [mediaModel]),
              ThumbnailActionsEnum.retry => retryMediaUpload(ref, mediaModel),
              ThumbnailActionsEnum.changeDate =>
                changeMediaDate(ref, mediaModel),
            };
          },
      child: CachedImage(
        key: ValueKey(mediaModel),
        mediaModel: mediaModel,
        fit: fit,
        width: width,
      ),
    );
  }
}
