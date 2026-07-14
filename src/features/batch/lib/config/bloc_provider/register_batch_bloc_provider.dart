import 'package:batch/view_models/batch_list_cubit/batch_list_cubit.dart';
import 'package:batch/view_models/batch_selection_cubit/batch_selection_cubit.dart';
import 'package:batch/view_models/edit_batch_cubit/edit_batch_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/batch.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:batch/view_models/save_batch_list_cubit/save_batch_list_cubit.dart';


import 'package:batch/view_models/batch_search_cubit/batch_search_cubit.dart';


abstract final class BatchBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Batch Bloc Provider ------
    BlocProvider<BatchSelectionCubit>.value(
      value: sl<BatchSelectionCubit>(),
    ),
    BlocProvider<EditBatchCubit>(
      create: (BuildContext context) => sl<EditBatchCubit>(),
    ),
    BlocProvider<BatchListCubit>(
      create: (BuildContext context) => sl<BatchListCubit>(),
    ),
    BlocProvider<SaveBatchListCubit>(
      create: (BuildContext context) => sl<SaveBatchListCubit>(),
    ),
    
    BlocProvider<BatchSearchCubit>(
      create: (BuildContext context) => sl<BatchSearchCubit>(),
    ),
    
  ];
}