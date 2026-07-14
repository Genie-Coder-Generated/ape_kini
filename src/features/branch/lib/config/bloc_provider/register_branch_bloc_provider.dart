import 'package:branch/view_models/branch_list_cubit/branch_list_cubit.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';
import 'package:branch/view_models/edit_branch_cubit/edit_branch_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/branch.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:branch/view_models/save_branch_list_cubit/save_branch_list_cubit.dart';



abstract final class BranchBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Branch Bloc Provider ------
    BlocProvider<BranchSelectionCubit>.value(
      value: sl<BranchSelectionCubit>(),
    ),
    BlocProvider<EditBranchCubit>(
      create: (BuildContext context) => sl<EditBranchCubit>(),
    ),
    BlocProvider<BranchListCubit>(
      create: (BuildContext context) => sl<BranchListCubit>(),
    ),
    BlocProvider<SaveBranchListCubit>(
      create: (BuildContext context) => sl<SaveBranchListCubit>(),
    ),
    
  ];
}