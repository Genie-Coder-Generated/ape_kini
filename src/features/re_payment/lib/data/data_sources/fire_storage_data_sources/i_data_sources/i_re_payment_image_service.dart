import 'package:cross_file/cross_file.dart';

abstract class IRePaymentImageService {
  Future<String?> uploadRePaymentImage({
    String? fileName,
    required String shopId,
    required String customerId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteRePaymentImage({required String imgUrl});
}
