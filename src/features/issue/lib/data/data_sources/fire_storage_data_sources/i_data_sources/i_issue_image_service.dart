import 'package:cross_file/cross_file.dart';

abstract class IIssueImageService {
  Future<String?> uploadIssueImage({
    String? fileName,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteIssueImage({required String imgUrl});
}
