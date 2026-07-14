import 'package:earning/view_models/earning_list_cubit/earning_list_cubit.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';
import 'package:earning/view_models/edit_earning_cubit/edit_earning_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/earning.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:earning/view_models/save_earning_list_cubit/save_earning_list_cubit.dart';



abstract final class EarningBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Earning Bloc Provider ------
    BlocProvider<EarningSelectionCubit>.value(
      value: sl<EarningSelectionCubit>(),
    ),
    BlocProvider<EditEarningCubit>(
      create: (BuildContext context) => sl<EditEarningCubit>(),
    ),
    BlocProvider<EarningListCubit>(
      create: (BuildContext context) => sl<EarningListCubit>(),
    ),
    BlocProvider<SaveEarningListCubit>(
      create: (BuildContext context) => sl<SaveEarningListCubit>(),
    ),
    
  ];
}