import 'package:cross_file/cross_file.dart';
import 'package:product_sub_category/applications/data/builders/i_builder/i_product_sub_category_data_builder.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_image_data.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ProductSubCategoryImageStateManager {
  ProductSubCategoryImageStateManager({
    required this.productSubCategoryImageManager,
    required this.productSubCategoryDataBuilder,
  });

  final ProductSubCategoryImageManager productSubCategoryImageManager;
  final IProductSubCategoryDataBuilder productSubCategoryDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? productSubCategoryId,
    required String? shopCategoryId,
    required String? productCategoryId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = productSubCategoryDataBuilder.buildImageData(
      productSubCategoryId: productSubCategoryId,
      shopCategoryId: shopCategoryId,
      productCategoryId: productCategoryId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await productSubCategoryImageManager.uploadImage(
        productSubCategoryImageData: imageData,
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
      await productSubCategoryImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
