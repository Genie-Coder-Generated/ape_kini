import 'package:cross_file/cross_file.dart';

abstract class IDocumentImageService {
  Future<String?> uploadDocumentImage({
    String? fileName,
    required String riderId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteDocumentImage({required String imgUrl});
}
