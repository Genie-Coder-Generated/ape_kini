import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/applications/data/models/expense_delete_data.dart';
import 'package:expense/applications/data/models/expense_list_query.dart';
import 'package:expense/applications/data/models/expense_query.dart';
import 'package:expense/data/data_sources/fire_store_data_sources/i_data_sources/i_expense_service_fire_store_data_source.dart';

import '../../data/models/expense_model.dart';
import '../entities/expense_entity.dart';
import 'i_repositories/i_expense_repository.dart';

class ExpenseRepositoryFireStoreDataSourceImpl implements IExpenseRepository {
  ExpenseRepositoryFireStoreDataSourceImpl(
      {required this.iExpenseServiceFireStoreDataSource});

  final IExpenseServiceFireStoreDataSource iExpenseServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveExpense(
      ExpenseFormData expenseFormData) async {
    try {
      ExpenseEntity expenseEntity = expenseFormData.expenseEntity;
      final ExpenseModel expenseModel =
          ExpenseModel.fromJson(expenseEntity.toJson());

      final String shopId = expenseFormData.shopId;

      final String branchId = expenseFormData.branchId;

      final String? expenseId =
          await iExpenseServiceFireStoreDataSource.saveExpense(
        expense: expenseModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (expenseId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(expenseId);
    } catch (e) {
      debugPrint(
          'ExpenseRepositoryFireStoreDataSourceImpl | saveExpense | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateExpense(
      ExpenseFormData expenseFormData) async {
    try {
      ExpenseEntity expenseEntity = expenseFormData.expenseEntity;
      final ExpenseModel expenseModel =
          ExpenseModel.fromJson(expenseEntity.toJson());

      final String shopId = expenseFormData.shopId;

      final String branchId = expenseFormData.branchId;

      bool isUpdated = await iExpenseServiceFireStoreDataSource.updateExpense(
        expense: expenseModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ExpenseRepositoryFireStoreDataSourceImpl | updateExpense | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteExpense(
      ExpenseDeleteData expenseDeleteData) async {
    try {
      String expenseId = expenseDeleteData.expenseId;

      String shopId = expenseDeleteData.shopId;

      String branchId = expenseDeleteData.branchId;

      bool hasDeleted = await iExpenseServiceFireStoreDataSource.deleteExpense(
        expenseId: expenseId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ExpenseRepositoryFireStoreDataSourceImpl | deleteExpense | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ExpenseEntity>> getExpense(
      ExpenseQuery expenseQuery) async {
    try {
      final String? expenseId = expenseQuery.expenseId;

      final String? shopId = expenseQuery.shopId;

      final String? branchId = expenseQuery.branchId;

      if (expenseId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, ExpenseEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ExpenseEntity? expense =
          await iExpenseServiceFireStoreDataSource.getExpense(
        expenseId: expenseId,
        shopId: shopId,
        branchId: branchId,
      );

      if (expense == null) {
        return const Left<DbFailure, ExpenseEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ExpenseEntity>(expense);
    } catch (e) {
      debugPrint(
          'ExpenseRepositoryFireStoreDataSourceImpl | getExpense | error: $e');
      return const Left<DbFailure, ExpenseEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ExpenseEntity>>> getStreamAllExpenses(
      ExpenseListQuery expenseListQuery) {
    try {
      final String? shopId = expenseListQuery.shopId;

      final String? branchId = expenseListQuery.branchId;

      if (shopId == null || branchId == null) {
        return none();
      }

      return optionOf<Stream<List<ExpenseEntity>>>(
          iExpenseServiceFireStoreDataSource.getStreamAllExpenses(
        shopId: shopId,
        branchId: branchId,
      ));
    } catch (e) {
      debugPrint(
          'ExpenseRepositoryFireStoreDataSourceImpl | getStreamAllExpenses | error: $e');
      return none();
    }
  }
}
