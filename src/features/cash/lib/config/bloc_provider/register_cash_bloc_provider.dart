import 'package:cash/view_models/cash_list_cubit/cash_list_cubit.dart';
import 'package:cash/view_models/cash_selection_cubit/cash_selection_cubit.dart';
import 'package:cash/view_models/edit_cash_cubit/edit_cash_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/cash.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:cash/view_models/save_cash_list_cubit/save_cash_list_cubit.dart';



abstract final class CashBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Cash Bloc Provider ------
    BlocProvider<CashSelectionCubit>.value(
      value: sl<CashSelectionCubit>(),
    ),
    BlocProvider<EditCashCubit>(
      create: (BuildContext context) => sl<EditCashCubit>(),
    ),
    BlocProvider<CashListCubit>(
      create: (BuildContext context) => sl<CashListCubit>(),
    ),
    BlocProvider<SaveCashListCubit>(
      create: (BuildContext context) => sl<SaveCashListCubit>(),
    ),
    
  ];
}