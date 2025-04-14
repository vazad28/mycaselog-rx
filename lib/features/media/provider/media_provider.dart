import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../../core/exceptions/exception_handler_mixin.dart';

part '../../../generated/features/media/provider/media_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class MediaNotifier extends _$MediaNotifier with ExceptionHandlingMixin {
  @override
  StateOf<MediaModel> build() {
    return const StateOf<MediaModel>.init();
  }
}
