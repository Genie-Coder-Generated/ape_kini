import 'package:cross_file/cross_file.dart';

abstract class ICustomerImageService {
  Future<String?> uploadCustomerImage({
    String? fileName,
    required String shopId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteCustomerImage({required String imgUrl});
}
