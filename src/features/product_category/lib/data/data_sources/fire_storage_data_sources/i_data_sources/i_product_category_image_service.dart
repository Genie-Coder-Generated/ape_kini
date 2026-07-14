import 'package:cross_file/cross_file.dart';

abstract class IProductCategoryImageService {
  Future<String?> uploadProductCategoryImage({
    String? fileName,
    required String shopCategoryId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteProductCategoryImage({required String imgUrl});
}
