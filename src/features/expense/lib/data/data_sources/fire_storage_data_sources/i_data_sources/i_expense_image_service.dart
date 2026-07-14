import 'package:cross_file/cross_file.dart';

abstract class IExpenseImageService {
  Future<String?> uploadExpenseImage({
    String? fileName,
    required String shopId,
    required String branchId,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteExpenseImage({required String imgUrl});
}
