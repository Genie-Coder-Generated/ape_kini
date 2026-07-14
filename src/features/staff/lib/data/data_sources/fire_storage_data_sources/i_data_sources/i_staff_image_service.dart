import 'package:cross_file/cross_file.dart';

abstract class IStaffImageService {
  Future<String?> uploadStaffImage({
    String? fileName,
    required String shopId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteStaffImage({required String imgUrl});
}
