import 'package:expense/view_models/expense_list_cubit/expense_list_cubit.dart';
import 'package:expense/view_models/expense_selection_cubit/expense_selection_cubit.dart';
import 'package:expense/view_models/edit_expense_cubit/edit_expense_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/expense.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:expense/view_models/save_expense_list_cubit/save_expense_list_cubit.dart';


import 'package:expense/view_models/expense_search_cubit/expense_search_cubit.dart';


abstract final class ExpenseBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Expense Bloc Provider ------
    BlocProvider<ExpenseSelectionCubit>.value(
      value: sl<ExpenseSelectionCubit>(),
    ),
    BlocProvider<EditExpenseCubit>(
      create: (BuildContext context) => sl<EditExpenseCubit>(),
    ),
    BlocProvider<ExpenseListCubit>(
      create: (BuildContext context) => sl<ExpenseListCubit>(),
    ),
    BlocProvider<SaveExpenseListCubit>(
      create: (BuildContext context) => sl<SaveExpenseListCubit>(),
    ),
    
    BlocProvider<ExpenseSearchCubit>(
      create: (BuildContext context) => sl<ExpenseSearchCubit>(),
    ),
    
  ];
}