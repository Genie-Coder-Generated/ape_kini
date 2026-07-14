import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_repository.dart';

class UpdateExpense implements IEitherUseCase<bool, ExpenseFormData> {
  final IExpenseRepository _iExpenseRepository;

  UpdateExpense(this._iExpenseRepository);

  @override
  Future<Either<IFailure, bool>> call(ExpenseFormData params) async =>
      _iExpenseRepository.updateExpense(params);
}
