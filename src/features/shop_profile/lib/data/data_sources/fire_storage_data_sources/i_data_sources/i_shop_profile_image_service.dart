import 'package:cross_file/cross_file.dart';

abstract class IShopProfileImageService {
  Future<String?> uploadShopProfileImage({
    String? fileName,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteShopProfileImage({required String imgUrl});
}
