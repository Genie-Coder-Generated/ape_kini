import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_repository.dart';
import 'package:expense/applications/data/models/expense_list_query.dart';

class GetStreamAllExpenses
    implements IOptionStreamUseCase<List<ExpenseEntity>, ExpenseListQuery> {
  final IExpenseRepository _iExpenseRepository;

  GetStreamAllExpenses(this._iExpenseRepository);

  @override
  Option<Stream<List<ExpenseEntity>>> call(ExpenseListQuery params) =>
      _iExpenseRepository.getStreamAllExpenses(params);
}
