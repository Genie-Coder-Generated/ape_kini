import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:expense/constants/expense_fire_storage_path_const.dart';
import 'package:expense/constants/expense_txt_const.dart';
import 'package:expense/data/data_sources/fire_storage_data_sources/i_data_sources/i_expense_image_service.dart';

class ExpenseImageServiceFireStorageDataSourceImpl
    implements IExpenseImageService {
  ExpenseImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadExpenseImage({
    String? fileName,
    required String shopId,
    required String branchId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          ExpenseFireStoragePathConst.expenseCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: ExpenseTxtConst.expenseImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'ExpenseImageServiceFireStorageDataSourceImpl | uploadExpenseImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteExpenseImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: ExpenseTxtConst.expenseDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'ExpenseImageServiceFireStorageDataSourceImpl | deleteExpenseImage | Error: $e');
      return false;
    }
  }
}
