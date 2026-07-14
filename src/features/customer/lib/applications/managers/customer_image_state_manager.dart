import 'package:cross_file/cross_file.dart';
import 'package:customer/applications/data/builders/i_builder/i_customer_data_builder.dart';
import 'package:customer/applications/data/models/customer_image_data.dart';
import 'package:customer/applications/managers/customer_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class CustomerImageStateManager {
  CustomerImageStateManager({
    required this.customerImageManager,
    required this.customerDataBuilder,
  });

  final CustomerImageManager customerImageManager;
  final ICustomerDataBuilder customerDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? customerId,
    required String? shopId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = customerDataBuilder.buildImageData(
      customerId: customerId,
      shopId: shopId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await customerImageManager.uploadImage(
        customerImageData: imageData,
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
      await customerImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
