import 'package:cross_file/cross_file.dart';

abstract class IProductSubCategoryImageService {
  Future<String?> uploadProductSubCategoryImage({
    String? fileName,
    required String shopCategoryId,
    required String productCategoryId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteProductSubCategoryImage({required String imgUrl});
}
