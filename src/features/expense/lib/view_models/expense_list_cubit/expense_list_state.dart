part of 'expense_list_cubit.dart';

abstract class ExpenseListState extends Equatable {
  const ExpenseListState();
}

class ExpenseListInitial extends ExpenseListState {
  @override
  List<Object> get props => [];
}

class ExpenseListLoading extends ExpenseListState {
  @override
  List<Object?> get props => [];
}

class ExpenseListEmpty extends ExpenseListState {
  @override
  List<Object> get props => [];
}

class ExpenseListLoaded extends ExpenseListState {
  final List<ExpenseEntity> expenseList;

  const ExpenseListLoaded({required this.expenseList});

  @override
  List<Object> get props => [expenseList];
}

class ExpenseListLoadingFailed extends ExpenseListState {
  final String message;

  const ExpenseListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
