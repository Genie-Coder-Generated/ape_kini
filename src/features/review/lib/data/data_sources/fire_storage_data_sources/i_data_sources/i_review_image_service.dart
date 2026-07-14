import 'package:cross_file/cross_file.dart';

abstract class IReviewImageService {
  Future<String?> uploadReviewImage({
    String? fileName,
    required String shopId,
    required String productId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteReviewImage({required String imgUrl});
}
