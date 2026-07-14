part of 'save_expense_list_cubit.dart';

abstract class SaveExpenseListState extends Equatable {
  const SaveExpenseListState();
}

class SaveExpenseListInitial extends SaveExpenseListState {
  @override
  List<Object> get props => [];
}

class ExpenseSaving extends SaveExpenseListState {
  @override
  List<Object?> get props => [];
}

class ExpenseSaved extends SaveExpenseListState {
  final String? expenseId;

  const ExpenseSaved({this.expenseId});
  @override
  List<Object?> get props => [expenseId];
}

class ExpenseListSaving extends SaveExpenseListState {
  @override
  List<Object?> get props => [];
}

class ExpenseListSaved extends SaveExpenseListState {
  @override
  List<Object?> get props => [];
}

class ExpenseSavingFailed extends SaveExpenseListState {
  final String message;

  const ExpenseSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ExpenseSubmissionFailed extends SaveExpenseListState {
  final String message;

  const ExpenseSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
