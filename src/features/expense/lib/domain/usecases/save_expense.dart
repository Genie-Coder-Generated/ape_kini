import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:expense/applications/data/models/expense_form_data.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_repository.dart';

class SaveExpense implements IEitherUseCase<String, ExpenseFormData> {
  final IExpenseRepository _iExpenseRepository;

  SaveExpense(this._iExpenseRepository);

  @override
  Future<Either<IFailure, String>> call(ExpenseFormData params) async =>
      _iExpenseRepository.saveExpense(params);
}
