import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:expense/expense.dart';
import 'package:expense/utils/search_expenses.dart';

part 'expense_search_state.dart';

class ExpenseSearchCubit extends Cubit<ExpenseSearchState> {
  ExpenseSearchCubit({required this.expenseListCubit})
      : super(ExpenseSearchInitial());

  final ExpenseListCubit expenseListCubit;

  Future<void> filterExpenses(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('ExpenseSearchCubit | filterExpenses | query: $query');

    // Check if the Expense list is available in the ExpenseListLoaded state
    if (expenseListCubit.state is ExpenseListLoaded) {
      final List<ExpenseEntity> allExpenses =
          (expenseListCubit.state as ExpenseListLoaded).expenseList;

      // Perform the search
      final expenseSearchList =
          searchExpenses(allExpenses: allExpenses, query: query);

      emit(ExpenseSearchListLoaded(expenseSearchList: expenseSearchList));
    }
  }
}
