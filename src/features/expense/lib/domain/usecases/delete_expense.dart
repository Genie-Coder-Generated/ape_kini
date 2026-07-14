import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:expense/applications/data/models/expense_delete_data.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_repository.dart';

class DeleteExpense implements IEitherUseCase<bool, ExpenseDeleteData> {
  final IExpenseRepository _iExpenseRepository;

  DeleteExpense(this._iExpenseRepository);

  @override
  Future<Either<IFailure, bool>> call(ExpenseDeleteData params) async =>
      _iExpenseRepository.deleteExpense(params);
}
