import 'package:salary/view_models/salary_list_cubit/salary_list_cubit.dart';
import 'package:salary/view_models/salary_selection_cubit/salary_selection_cubit.dart';
import 'package:salary/view_models/edit_salary_cubit/edit_salary_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/salary.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:salary/view_models/save_salary_list_cubit/save_salary_list_cubit.dart';



abstract final class SalaryBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Salary Bloc Provider ------
    BlocProvider<SalarySelectionCubit>.value(
      value: sl<SalarySelectionCubit>(),
    ),
    BlocProvider<EditSalaryCubit>(
      create: (BuildContext context) => sl<EditSalaryCubit>(),
    ),
    BlocProvider<SalaryListCubit>(
      create: (BuildContext context) => sl<SalaryListCubit>(),
    ),
    BlocProvider<SaveSalaryListCubit>(
      create: (BuildContext context) => sl<SaveSalaryListCubit>(),
    ),
    
  ];
}