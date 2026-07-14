import 'package:cross_file/cross_file.dart';

abstract class IDueImageService {
  Future<String?> uploadDueImage({
    String? fileName,
    required String shopId,
    required String customerId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteDueImage({required String imgUrl});
}
