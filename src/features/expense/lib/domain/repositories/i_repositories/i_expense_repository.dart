import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/applications/data/models/expense_delete_data.dart';
import 'package:expense/applications/data/models/expense_list_query.dart';
import 'package:expense/applications/data/models/expense_query.dart';

import '../../entities/expense_entity.dart';

abstract class IExpenseRepository {
  Future<Either<IFailure, String>> saveExpense(ExpenseFormData expenseFormData);
  Future<Either<IFailure, bool>> updateExpense(ExpenseFormData expenseFormData);
  Future<Either<IFailure, bool>> deleteExpense(
      ExpenseDeleteData expenseDeleteData);
  Future<Either<IFailure, ExpenseEntity>> getExpense(ExpenseQuery expenseQuery);

  Option<Stream<List<ExpenseEntity>>> getStreamAllExpenses(
      ExpenseListQuery expenseListQuery);
}
