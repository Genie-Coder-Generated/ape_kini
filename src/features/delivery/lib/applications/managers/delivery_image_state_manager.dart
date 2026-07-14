import 'package:cross_file/cross_file.dart';
import 'package:delivery/applications/data/builders/i_builder/i_delivery_data_builder.dart';
import 'package:delivery/applications/data/models/delivery_image_data.dart';
import 'package:delivery/applications/managers/delivery_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class DeliveryImageStateManager {
  DeliveryImageStateManager({
    required this.deliveryImageManager,
    required this.deliveryDataBuilder,
  });

  final DeliveryImageManager deliveryImageManager;
  final IDeliveryDataBuilder deliveryDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? deliveryId,
    required String? shopId,
    required String? branchId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = deliveryDataBuilder.buildImageData(
      deliveryId: deliveryId,
      shopId: shopId,
      branchId: branchId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await deliveryImageManager.uploadImage(
        deliveryImageData: imageData,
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
      await deliveryImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
