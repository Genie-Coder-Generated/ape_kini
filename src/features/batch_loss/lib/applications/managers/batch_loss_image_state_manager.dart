import 'package:cross_file/cross_file.dart';
import 'package:batch_loss/applications/data/builders/i_builder/i_batch_loss_data_builder.dart';
import 'package:batch_loss/applications/data/models/batch_loss_image_data.dart';
import 'package:batch_loss/applications/managers/batch_loss_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class BatchLossImageStateManager {
  BatchLossImageStateManager({
    required this.batchLossImageManager,
    required this.batchLossDataBuilder,
  });

  final BatchLossImageManager batchLossImageManager;
  final IBatchLossDataBuilder batchLossDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? batchLossId,
    required String? shopId,
    required String? branchId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = batchLossDataBuilder.buildImageData(
      batchLossId: batchLossId,
      shopId: shopId,
      branchId: branchId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await batchLossImageManager.uploadImage(
        batchLossImageData: imageData,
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
      await batchLossImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
