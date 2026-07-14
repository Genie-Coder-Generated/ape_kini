import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:expense/constants/expense_router_path_const.dart';

// Expense selection state class
part 'expense_selection_state.dart';

// Start Expense Selection Cubit from here
class ExpenseSelectionCubit extends Cubit<ExpenseSelectionState>
    implements Disposable {
  ExpenseSelectionCubit() : super(ExpenseSelectInitial());

  void selectExpense({required ExpenseEntity expenseEntity}) {
    debugPrint(
        'SelectExpenseCubit | selectExpense | ${expenseEntity.toString()}');
    emit(ExpenseSelected(expenseEntity));
  }

  void unSelectExpense() => emit(ExpenseUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
