import 'package:cross_file/cross_file.dart';

abstract class IProductImageService {
  Future<String?> uploadProductImage({
    String? fileName,
    required String shopId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteProductImage({required String imgUrl});
}
