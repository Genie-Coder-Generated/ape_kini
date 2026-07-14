import 'package:cross_file/cross_file.dart';

abstract class IRiderImageService {
  Future<String?> uploadRiderImage({
    String? fileName,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteRiderImage({required String imgUrl});
}
