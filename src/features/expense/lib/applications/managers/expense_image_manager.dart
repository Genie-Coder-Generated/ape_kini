import 'package:expense/applications/data/models/expense_image_data.dart';
import 'package:expense/constants/expense_txt_const.dart';
import 'package:expense/domain/usecases/delete_expense_image.dart';
import 'package:expense/domain/usecases/upload_expense_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class ExpenseImageManager {
  final DeleteExpenseImage deleteExpenseImage;
  final UploadExpenseImage uploadExpenseImage;

  ExpenseImageManager({
    required this.uploadExpenseImage,
    required this.deleteExpenseImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required ExpenseImageData expenseImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadExpenseImage(expenseImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: ExpenseTxtConst.expenseImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteExpenseImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
