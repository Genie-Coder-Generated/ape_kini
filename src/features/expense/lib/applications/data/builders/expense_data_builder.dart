import 'package:cross_file/cross_file.dart';
import 'package:expense/applications/data/models/expense_delete_image.dart';
import 'package:expense/applications/data/models/expense_image_data.dart';

import 'package:expense/applications/data/models/expense_delete_data.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/domain/entities/expense_entity.dart';

import 'i_builder/i_expense_data_builder.dart';

class ExpenseDataBuilder implements IExpenseDataBuilder {
  const ExpenseDataBuilder();

  @override
  ExpenseFormData? buildFormData({
    required ExpenseEntity? expenseEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? branchId,
  }) {
    if (expenseEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return ExpenseFormData(
      expenseEntity: expenseEntity,
      pickedFile: pickedFile,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  ExpenseDeleteData? buildDeleteData({
    required String? expenseId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  }) {
    if (expenseId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return ExpenseDeleteData(
      expenseId: expenseId,
      imgUrl: imgUrl,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  ExpenseImageData? buildImageData({
    required String? expenseId,
    required XFile? pickedFile,
    required String? shopId,
    required String? branchId,
    void Function(double progress)? onProgress,
  }) {
    if (expenseId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return ExpenseImageData(
      expenseId: expenseId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  ExpenseDeleteImage? buildDeleteImage({
    required String? expenseId,
    String? imgUrl,
    required String? shopId,
    required String? branchId,
  }) {
    if (expenseId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return ExpenseDeleteImage(
      expenseId: expenseId,
      imgUrl: imgUrl,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
