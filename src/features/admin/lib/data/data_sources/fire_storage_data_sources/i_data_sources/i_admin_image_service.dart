import 'package:cross_file/cross_file.dart';

abstract class IAdminImageService {
  Future<String?> uploadAdminImage({
    String? fileName,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteAdminImage({required String imgUrl});
}
