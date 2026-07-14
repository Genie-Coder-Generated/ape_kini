import 'package:expense/data/models/expense_model.dart';
import 'package:expense/domain/entities/expense_entity.dart';

abstract class IExpenseServiceFireStoreDataSource {
  Future<String?> saveExpense({
    required ExpenseModel expense,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateExpense({
    required ExpenseModel expense,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteExpense({
    required String expenseId,
    required String shopId,
    required String branchId,
  });

  Future<ExpenseEntity?> getExpense({
    required String expenseId,
    required String shopId,
    required String branchId,
  });

  Stream<List<ExpenseEntity>>? getStreamAllExpenses({
    required String shopId,
    required String branchId,
  });
}
