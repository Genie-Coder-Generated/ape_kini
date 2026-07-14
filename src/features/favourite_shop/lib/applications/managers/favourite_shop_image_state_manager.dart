import 'package:cross_file/cross_file.dart';
import 'package:favourite_shop/applications/data/builders/i_builder/i_favourite_shop_data_builder.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_image_data.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class FavouriteShopImageStateManager {
  FavouriteShopImageStateManager({
    required this.favouriteShopImageManager,
    required this.favouriteShopDataBuilder,
  });

  final FavouriteShopImageManager favouriteShopImageManager;
  final IFavouriteShopDataBuilder favouriteShopDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? favouriteShopId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = favouriteShopDataBuilder.buildImageData(
      favouriteShopId: favouriteShopId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await favouriteShopImageManager.uploadImage(
        favouriteShopImageData: imageData,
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
      await favouriteShopImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
