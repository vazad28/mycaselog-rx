import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/failure/logger.dart';
import '../../core/providers/providers.dart';
import '../../media_manager/media_cache/media_cache_manager.dart';

class UserAvatarMiniWidget extends ConsumerWidget {
  const UserAvatarMiniWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authenticationUser = ref.watch(authUserProvider);

    final avatarWidget = authenticationUser.photo == null
        ? const Icon(
            Icons.person,
            size: kMinInteractiveDimension,
          )
        : FadeInImageWithPlaceholder(
            image: MediaCacheManager(
              authenticationUser.photo!,
              errorListener: (err) {
                logger.e(err);
              },
            ),
            placeholder: const Spinner(
              dimension: kMinInteractiveDimension * 0.5,
            ),
            fit: BoxFit.cover,
          );

    return ClipOval(
      child: ColoredBox(
        color: Theme.of(context).colorScheme.primaryContainer.withAlpha(50),
        child: SizedBox.square(
          dimension: kMinInteractiveDimension,
          child: avatarWidget,
        ),
      ),
    );
  }
}
