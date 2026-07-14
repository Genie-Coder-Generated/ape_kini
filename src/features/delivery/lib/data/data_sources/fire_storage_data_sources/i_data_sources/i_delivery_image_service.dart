import 'package:cross_file/cross_file.dart';

abstract class IDeliveryImageService {
  Future<String?> uploadDeliveryImage({
    String? fileName,
    required String shopId,
    required String branchId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteDeliveryImage({required String imgUrl});
}
