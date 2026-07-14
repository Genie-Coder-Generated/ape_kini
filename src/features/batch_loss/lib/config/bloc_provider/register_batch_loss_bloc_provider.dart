import 'package:batch_loss/view_models/batch_loss_list_cubit/batch_loss_list_cubit.dart';
import 'package:batch_loss/view_models/batch_loss_selection_cubit/batch_loss_selection_cubit.dart';
import 'package:batch_loss/view_models/edit_batch_loss_cubit/edit_batch_loss_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/batch_loss.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:batch_loss/view_models/save_batch_loss_list_cubit/save_batch_loss_list_cubit.dart';


import 'package:batch_loss/view_models/batch_loss_search_cubit/batch_loss_search_cubit.dart';


abstract final class BatchLossBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- BatchLoss Bloc Provider ------
    BlocProvider<BatchLossSelectionCubit>.value(
      value: sl<BatchLossSelectionCubit>(),
    ),
    BlocProvider<EditBatchLossCubit>(
      create: (BuildContext context) => sl<EditBatchLossCubit>(),
    ),
    BlocProvider<BatchLossListCubit>(
      create: (BuildContext context) => sl<BatchLossListCubit>(),
    ),
    BlocProvider<SaveBatchLossListCubit>(
      create: (BuildContext context) => sl<SaveBatchLossListCubit>(),
    ),
    
    BlocProvider<BatchLossSearchCubit>(
      create: (BuildContext context) => sl<BatchLossSearchCubit>(),
    ),
    
  ];
}