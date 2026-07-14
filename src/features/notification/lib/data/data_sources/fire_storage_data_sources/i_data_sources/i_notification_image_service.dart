import 'package:cross_file/cross_file.dart';

abstract class INotificationImageService {
  Future<String?> uploadNotificationImage({
    String? fileName,
    required String userId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteNotificationImage({required String imgUrl});
}
