import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_repository.dart';
import 'package:expense/applications/data/models/expense_query.dart';

class GetExpense implements IEitherUseCase<ExpenseEntity, ExpenseQuery> {
  final IExpenseRepository _iExpenseRepository;

  GetExpense(this._iExpenseRepository);

  @override
  Future<Either<IFailure, ExpenseEntity>> call(ExpenseQuery params) async =>
      _iExpenseRepository.getExpense(params);
}
