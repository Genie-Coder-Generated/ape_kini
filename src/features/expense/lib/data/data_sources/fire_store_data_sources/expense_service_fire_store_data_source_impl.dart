import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:expense/constants/expense_fire_store_path_const.dart';
import 'i_data_sources/i_expense_service_fire_store_data_source.dart';

import '../../../domain/entities/expense_entity.dart';
import '../../models/expense_model.dart';

class ExpenseServiceFireStoreDataSourceImpl
    implements IExpenseServiceFireStoreDataSource {
  ExpenseServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveExpense({
    required ExpenseModel expense,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = ExpenseFireStorePathConst.expenseCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? expenseId = await iFireStoreDbCrudService.saveDocument(
        data: expense.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Expense Saved Successfully',
      );
      debugPrint(
          'ExpenseServiceFireStoreDataSourceImpl | saveExpense | expenseId: $expenseId');

      if (expenseId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ExpenseModel(id: expenseId).toJson(),
          collectionPath: collectionPath,
          id: expenseId,
        );
        return expenseId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ExpenseServiceFireStoreDataSourceImpl | saveExpense | Error saving Expense: $e');
      return null;
    }
  }

  @override
  Future<bool> updateExpense({
    required ExpenseModel expense,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? expenseId = expense.id;

      if (expenseId != null) {
        final String collectionPath =
            ExpenseFireStorePathConst.expenseCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: expense.toJson(),
          collectionPath: collectionPath,
          id: expenseId,
          successTxt: 'Expense updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ExpenseServiceFireStoreDataSourceImpl | updateExpense | Error updating Expense: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteExpense({
    required String expenseId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = ExpenseFireStorePathConst.expenseCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: expenseId,
        successTxt: 'Expense deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ExpenseServiceFireStoreDataSourceImpl | deleteExpense | Error deleting Expense: $e');
      return false;
    }
  }

  @override
  Future<ExpenseEntity?> getExpense({
    required String expenseId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = ExpenseFireStorePathConst.expenseById(
        expenseId: expenseId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: expenseId);

      return json != null ? ExpenseModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ExpenseServiceFireStoreDataSourceImpl | getExpense | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ExpenseEntity>>? getStreamAllExpenses({
    required String shopId,
    required String branchId,
  }) {
    try {
      final String collectionPath = ExpenseFireStorePathConst.expenseCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => ExpenseModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ExpenseServiceFireStoreDataSourceImpl | getStreamAllExpenses | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'expenseDate',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
