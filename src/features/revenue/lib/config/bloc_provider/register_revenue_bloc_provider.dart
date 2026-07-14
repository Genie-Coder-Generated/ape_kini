import 'package:revenue/view_models/revenue_list_cubit/revenue_list_cubit.dart';
import 'package:revenue/view_models/revenue_selection_cubit/revenue_selection_cubit.dart';
import 'package:revenue/view_models/edit_revenue_cubit/edit_revenue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/revenue.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:revenue/view_models/save_revenue_list_cubit/save_revenue_list_cubit.dart';


import 'package:revenue/view_models/revenue_search_cubit/revenue_search_cubit.dart';


abstract final class RevenueBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Revenue Bloc Provider ------
    BlocProvider<RevenueSelectionCubit>.value(
      value: sl<RevenueSelectionCubit>(),
    ),
    BlocProvider<EditRevenueCubit>(
      create: (BuildContext context) => sl<EditRevenueCubit>(),
    ),
    BlocProvider<RevenueListCubit>(
      create: (BuildContext context) => sl<RevenueListCubit>(),
    ),
    BlocProvider<SaveRevenueListCubit>(
      create: (BuildContext context) => sl<SaveRevenueListCubit>(),
    ),
    
    BlocProvider<RevenueSearchCubit>(
      create: (BuildContext context) => sl<RevenueSearchCubit>(),
    ),
    
  ];
}