import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:expense/applications/data/models/expense_image_data.dart';
import 'package:expense/data/data_sources/fire_storage_data_sources/i_data_sources/i_expense_image_service.dart';
import 'package:expense/data/data_sources/fire_store_data_sources/i_data_sources/i_expense_service_fire_store_data_source.dart';
import 'package:expense/data/models/expense_model.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_image_repository.dart';

class ExpenseImageRepositoryFireStorageDataSourceImpl
    extends IExpenseImageRepository {
  ExpenseImageRepositoryFireStorageDataSourceImpl({
    required this.iExpenseImageService,
    required this.iExpenseServiceFireStoreDataSource,
  });

  final IExpenseImageService iExpenseImageService;
  final IExpenseServiceFireStoreDataSource iExpenseServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadExpenseImage(
      ExpenseImageData expenseImageData) async {
    try {
      final String shopId = expenseImageData.shopId;

      final String branchId = expenseImageData.branchId;

      final XFile pickedFile = expenseImageData.pickedFile;

      final String? expenseId = expenseImageData.expenseId;
      final void Function(double progress)? onProgress =
          expenseImageData.onProgress;

      debugPrint(
          'ExpenseImageRepositoryFireStorageDataSourceImpl | uploadExpenseImage | expenseId:$expenseId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iExpenseImageService.uploadExpenseImage(
        pickedFile: pickedFile,
        fileName: expenseId,
        shopId: shopId,
        branchId: branchId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      ExpenseModel expenseModel = ExpenseModel(
        id: expenseId,
      );

      bool isUpdated = await iExpenseServiceFireStoreDataSource.updateExpense(
        expense: expenseModel,
        shopId: shopId,
        branchId: branchId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'ExpenseImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteExpenseImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iExpenseImageService.deleteExpenseImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'ExpenseImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
