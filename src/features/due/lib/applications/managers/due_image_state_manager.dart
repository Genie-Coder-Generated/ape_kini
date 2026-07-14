import 'package:cross_file/cross_file.dart';
import 'package:due/applications/data/builders/i_builder/i_due_data_builder.dart';
import 'package:due/applications/data/models/due_image_data.dart';
import 'package:due/applications/managers/due_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class DueImageStateManager {
  DueImageStateManager({
    required this.dueImageManager,
    required this.dueDataBuilder,
  });

  final DueImageManager dueImageManager;
  final IDueDataBuilder dueDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? dueId,
    required String? shopId,
    required String? customerId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = dueDataBuilder.buildImageData(
      dueId: dueId,
      shopId: shopId,
      customerId: customerId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await dueImageManager.uploadImage(
        dueImageData: imageData,
        onSuccess: (imgUrl) => cubit?.finishUpload(imageUrl: imgUrl),
        onFailure: (errorMessage) => cubit?.failUpload(error: errorMessage),
      );
    } catch (e) {
      cubit?.failUpload(error: e.toString());
    }
  }

  /// Deletes a single image field reference safely
  Future<void> deleteImage({
    required String? imgUrl,
    ImageFieldCubit? cubit,
  }) async {
    if (imgUrl == null) return;

    cubit?.startDelete();

    try {
      await dueImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
