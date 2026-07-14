import 'package:expense/applications/data/models/expense_delete_data.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/constants/expense_txt_const.dart';
import 'package:expense/domain/usecases/delete_expense.dart';
import 'package:expense/domain/usecases/save_expense.dart';
import 'package:expense/domain/usecases/update_expense.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ExpenseDataManager {
  final SaveExpense saveExpense;
  final UpdateExpense updateExpense;
  final DeleteExpense deleteExpense;

  ExpenseDataManager({
    required this.saveExpense,
    required this.updateExpense,
    required this.deleteExpense,
  });

  Future<String?> saveExpenseInfo({
    required ExpenseFormData expenseFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveExpense(
      expenseFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ExpenseTxtConst.expenseSavedSuccessfully,
    );
  }

  Future<void> updateExpenseInfo({
    required ExpenseFormData expenseFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateExpense(
      expenseFormData,
    );

    eitherResponse.handleReport(
      successMsg: ExpenseTxtConst.expenseUpdatedSuccessfully,
    );
  }

  Future<void> deleteExpenseInfo({
    required ExpenseDeleteData expenseDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteExpense(
      expenseDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ExpenseTxtConst.expenseDeletedSuccessfully,
    );
  }
}
