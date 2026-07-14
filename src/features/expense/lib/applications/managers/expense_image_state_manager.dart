import 'package:cross_file/cross_file.dart';
import 'package:expense/applications/data/builders/i_builder/i_expense_data_builder.dart';
import 'package:expense/applications/data/models/expense_image_data.dart';
import 'package:expense/applications/managers/expense_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ExpenseImageStateManager {
  ExpenseImageStateManager({
    required this.expenseImageManager,
    required this.expenseDataBuilder,
  });

  final ExpenseImageManager expenseImageManager;
  final IExpenseDataBuilder expenseDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? expenseId,
    required String? shopId,
    required String? branchId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = expenseDataBuilder.buildImageData(
      expenseId: expenseId,
      shopId: shopId,
      branchId: branchId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await expenseImageManager.uploadImage(
        expenseImageData: imageData,
        onSuccess: (imgUrl) => cubit?.finishUpload(imageUrl: imgUrl),
        onFailure: (errorMessage) => cubit?.failUpload(error: errorMessage),
      );
    } catch (e) {
      cubit?.failUpload(error: e.toString());
    }
  }

  /// Deletes a single image field reference safely
  Future<void> deleteImage({
    required String? imgUrl,
    ImageFieldCubit? cubit,
  }) async {
    if (imgUrl == null) return;

    cubit?.startDelete();

    try {
      await expenseImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
