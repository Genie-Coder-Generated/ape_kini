import 'package:cross_file/cross_file.dart';
import 'package:product_category/applications/data/builders/i_builder/i_product_category_data_builder.dart';
import 'package:product_category/applications/data/models/product_category_image_data.dart';
import 'package:product_category/applications/managers/product_category_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ProductCategoryImageStateManager {
  ProductCategoryImageStateManager({
    required this.productCategoryImageManager,
    required this.productCategoryDataBuilder,
  });

  final ProductCategoryImageManager productCategoryImageManager;
  final IProductCategoryDataBuilder productCategoryDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? productCategoryId,
    required String? shopCategoryId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = productCategoryDataBuilder.buildImageData(
      productCategoryId: productCategoryId,
      shopCategoryId: shopCategoryId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await productCategoryImageManager.uploadImage(
        productCategoryImageData: imageData,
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
      await productCategoryImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
