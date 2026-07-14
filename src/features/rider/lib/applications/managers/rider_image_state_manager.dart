import 'package:cross_file/cross_file.dart';
import 'package:rider/applications/data/builders/i_builder/i_rider_data_builder.dart';
import 'package:rider/applications/data/models/rider_image_data.dart';
import 'package:rider/applications/managers/rider_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class RiderImageStateManager {
  RiderImageStateManager({
    required this.riderImageManager,
    required this.riderDataBuilder,
  });

  final RiderImageManager riderImageManager;
  final IRiderDataBuilder riderDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? riderId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = riderDataBuilder.buildImageData(
      riderId: riderId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await riderImageManager.uploadImage(
        riderImageData: imageData,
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
      await riderImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
