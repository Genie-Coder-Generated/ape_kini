import 'package:due/view_models/due_list_cubit/due_list_cubit.dart';
import 'package:due/view_models/due_selection_cubit/due_selection_cubit.dart';
import 'package:due/view_models/edit_due_cubit/edit_due_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/due.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:due/view_models/save_due_list_cubit/save_due_list_cubit.dart';



abstract final class DueBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Due Bloc Provider ------
    BlocProvider<DueSelectionCubit>.value(
      value: sl<DueSelectionCubit>(),
    ),
    BlocProvider<EditDueCubit>(
      create: (BuildContext context) => sl<EditDueCubit>(),
    ),
    BlocProvider<DueListCubit>(
      create: (BuildContext context) => sl<DueListCubit>(),
    ),
    BlocProvider<SaveDueListCubit>(
      create: (BuildContext context) => sl<SaveDueListCubit>(),
    ),
    
  ];
}