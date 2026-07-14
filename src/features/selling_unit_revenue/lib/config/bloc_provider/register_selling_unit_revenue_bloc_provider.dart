import 'package:selling_unit_revenue/view_models/selling_unit_revenue_list_cubit/selling_unit_revenue_list_cubit.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_selection_cubit/selling_unit_revenue_selection_cubit.dart';
import 'package:selling_unit_revenue/view_models/edit_selling_unit_revenue_cubit/edit_selling_unit_revenue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/selling_unit_revenue.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:selling_unit_revenue/view_models/save_selling_unit_revenue_list_cubit/save_selling_unit_revenue_list_cubit.dart';



abstract final class SellingUnitRevenueBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- SellingUnitRevenue Bloc Provider ------
    BlocProvider<SellingUnitRevenueSelectionCubit>.value(
      value: sl<SellingUnitRevenueSelectionCubit>(),
    ),
    BlocProvider<EditSellingUnitRevenueCubit>(
      create: (BuildContext context) => sl<EditSellingUnitRevenueCubit>(),
    ),
    BlocProvider<SellingUnitRevenueListCubit>(
      create: (BuildContext context) => sl<SellingUnitRevenueListCubit>(),
    ),
    BlocProvider<SaveSellingUnitRevenueListCubit>(
      create: (BuildContext context) => sl<SaveSellingUnitRevenueListCubit>(),
    ),
    
  ];
}