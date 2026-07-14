import 'package:cross_file/cross_file.dart';
import 'package:product/applications/data/builders/i_builder/i_product_data_builder.dart';
import 'package:product/applications/data/models/product_image_data.dart';
import 'package:product/applications/managers/product_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ProductImageStateManager {
  ProductImageStateManager({
    required this.productImageManager,
    required this.productDataBuilder,
  });

  final ProductImageManager productImageManager;
  final IProductDataBuilder productDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? productId,
    required String? shopId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = productDataBuilder.buildImageData(
      productId: productId,
      shopId: shopId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await productImageManager.uploadImage(
        productImageData: imageData,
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
      await productImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
