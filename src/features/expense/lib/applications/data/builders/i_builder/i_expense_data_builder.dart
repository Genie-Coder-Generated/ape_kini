import 'package:cross_file/cross_file.dart';
import 'package:expense/applications/data/models/expense_delete_image.dart';
import 'package:expense/applications/data/models/expense_image_data.dart';

import 'package:expense/applications/data/models/expense_delete_data.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/domain/entities/expense_entity.dart';

abstract class IExpenseDataBuilder {
  /// Builds form data for saving or updating
  ExpenseFormData? buildFormData({
    required ExpenseEntity? expenseEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  ExpenseDeleteData? buildDeleteData({
    required String? expenseId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  });

  /// Builds image upload request data
  ExpenseImageData? buildImageData({
    required String? expenseId,
    required XFile? pickedFile,
    required String? shopId,
    required String? branchId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  ExpenseDeleteImage? buildDeleteImage({
    required String? expenseId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  });
}
