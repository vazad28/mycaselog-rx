part of 'media_page.dart';

class MediaView extends ConsumerWidget {
  const MediaView({
    required this.mediaModels,
    super.key,
  });

  final RealmResults<MediaModel> mediaModels;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaTileStyle = ref.watch(mediaGridTileStyleProvider);

    return SliverLayoutBuilder(
      builder: (BuildContext context, SliverConstraints constraints) {
        final widgetKey = constraints.crossAxisExtent <= Breakpoints.mobile
            ? const Key('__MediasView_list_key__')
            : const Key('__MediasView_grid_key__');

        final crossAxisCount = constraints.crossAxisExtent ~/ 90;

        return SliverGrid.builder(
          key: widgetKey,
          itemCount: mediaModels.length,
          gridDelegate: mediaTileStyle == 0
              ? SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: AppSpacing.xs,
                  crossAxisSpacing: AppSpacing.xs,
                )
              : SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: AppSpacing.sm,
                  crossAxisSpacing: AppSpacing.sm,
                ),
          itemBuilder: (context, int index) {
            final mediaModel = mediaModels[index];
            return OpenContainer<MediaModel>(
              tappable: false,
              closedColor: context.colorScheme.surfaceContainerLow,
              closedElevation: 0,
              openColor: context.colorScheme.surface,
              closedBuilder: (_, action) => Thumbnail(
                mediaModel: mediaModel,
                onTap: () => action.call(),
              ),
              openBuilder: (_, action) {
                final mediaGalleryModel = MediaGalleryModel(
                  mediaModels: mediaModels,
                  index: mediaModels.indexOf(mediaModel),
                  // routeObserver:
                  //     ref.read(shellRoutesObserversProvider).mediaRouteObserver,
                );
                return MediaGalleryPage(mediaGalleryModel: mediaGalleryModel);
              },
            );
          },
        );
      },
    );
  }
}
