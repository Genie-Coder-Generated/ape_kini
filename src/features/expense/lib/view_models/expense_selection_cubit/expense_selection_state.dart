part of 'expense_selection_cubit.dart';

abstract class ExpenseSelectionState extends Equatable {
  const ExpenseSelectionState();
}

class ExpenseSelectInitial extends ExpenseSelectionState {
  @override
  List<Object> get props => [];
}

class ExpenseSelected extends ExpenseSelectionState {
  final ExpenseEntity expenseEntity;

  const ExpenseSelected(this.expenseEntity);

  @override
  List<Object> get props => [expenseEntity];
}

class ExpenseUnSelect extends ExpenseSelectionState {
  @override
  List<Object> get props => [];
}
