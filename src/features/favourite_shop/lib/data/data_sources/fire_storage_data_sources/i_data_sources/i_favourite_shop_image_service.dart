import 'package:cross_file/cross_file.dart';

abstract class IFavouriteShopImageService {
  Future<String?> uploadFavouriteShopImage({
    String? fileName,
    required String userId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteFavouriteShopImage({required String imgUrl});
}
