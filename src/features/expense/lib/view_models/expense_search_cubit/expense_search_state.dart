part of 'expense_search_cubit.dart';

abstract class ExpenseSearchState extends Equatable {
  const ExpenseSearchState();
}

class ExpenseSearchInitial extends ExpenseSearchState {
  @override
  List<Object> get props => [];
}

class ExpenseSearchListLoaded extends ExpenseSearchState {
  final List<ExpenseEntity> expenseSearchList;

  const ExpenseSearchListLoaded({required this.expenseSearchList});

  @override
  List<Object> get props => [expenseSearchList];
}
