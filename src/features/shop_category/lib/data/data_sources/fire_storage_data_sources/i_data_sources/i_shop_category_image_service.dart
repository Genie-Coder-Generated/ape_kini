import 'package:cross_file/cross_file.dart';

abstract class IShopCategoryImageService {
  Future<String?> uploadShopCategoryImage({
    String? fileName,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteShopCategoryImage({required String imgUrl});
}
