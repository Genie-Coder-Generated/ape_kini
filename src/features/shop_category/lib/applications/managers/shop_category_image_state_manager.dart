import 'package:cross_file/cross_file.dart';
import 'package:shop_category/applications/data/builders/i_builder/i_shop_category_data_builder.dart';
import 'package:shop_category/applications/data/models/shop_category_image_data.dart';
import 'package:shop_category/applications/managers/shop_category_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ShopCategoryImageStateManager {
  ShopCategoryImageStateManager({
    required this.shopCategoryImageManager,
    required this.shopCategoryDataBuilder,
  });

  final ShopCategoryImageManager shopCategoryImageManager;
  final IShopCategoryDataBuilder shopCategoryDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? shopCategoryId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = shopCategoryDataBuilder.buildImageData(
      shopCategoryId: shopCategoryId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await shopCategoryImageManager.uploadImage(
        shopCategoryImageData: imageData,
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
      await shopCategoryImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
