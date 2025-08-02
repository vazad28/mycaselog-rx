import 'package:data_package/data_package.dart';

import '../media_manager.dart';
import 'image_picker/s_image_picker.dart';

/// The core manager of this package, providing methods for
/// accessing and managing assets.
class MediaManager {
  static final ImagePickerService imagePickerService =
      ImagePickerService.defaultImpl();

  static final ImageUploadControllersList imageUploadControllersList =
      ImageUploadControllersList();

  static UploadController? getUploadController({
    required MediaModel mediaModel,
    required MediaUploadService mediaUploadService,
  }) {
    return imageUploadControllersList.getUploadController(
      mediaModel,
      mediaUploadService,
    );
  }
}
