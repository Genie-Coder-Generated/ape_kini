import 'package:cross_file/cross_file.dart';

abstract class IBatchLossImageService {
  Future<String?> uploadBatchLossImage({
    String? fileName,
    required String shopId,
    required String branchId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteBatchLossImage({required String imgUrl});
}
