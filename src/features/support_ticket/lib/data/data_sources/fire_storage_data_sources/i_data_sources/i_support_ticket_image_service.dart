import 'package:cross_file/cross_file.dart';

abstract class ISupportTicketImageService {
  Future<String?> uploadSupportTicketImage({
    String? fileName,
    required String userId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteSupportTicketImage({required String imgUrl});
}
