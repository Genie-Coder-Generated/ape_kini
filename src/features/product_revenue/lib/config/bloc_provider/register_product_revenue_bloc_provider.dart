import 'package:product_revenue/view_models/product_revenue_list_cubit/product_revenue_list_cubit.dart';
import 'package:product_revenue/view_models/product_revenue_selection_cubit/product_revenue_selection_cubit.dart';
import 'package:product_revenue/view_models/edit_product_revenue_cubit/edit_product_revenue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/product_revenue.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:product_revenue/view_models/save_product_revenue_list_cubit/save_product_revenue_list_cubit.dart';


import 'package:product_revenue/view_models/product_revenue_search_cubit/product_revenue_search_cubit.dart';


abstract final class ProductRevenueBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- ProductRevenue Bloc Provider ------
    BlocProvider<ProductRevenueSelectionCubit>.value(
      value: sl<ProductRevenueSelectionCubit>(),
    ),
    BlocProvider<EditProductRevenueCubit>(
      create: (BuildContext context) => sl<EditProductRevenueCubit>(),
    ),
    BlocProvider<ProductRevenueListCubit>(
      create: (BuildContext context) => sl<ProductRevenueListCubit>(),
    ),
    BlocProvider<SaveProductRevenueListCubit>(
      create: (BuildContext context) => sl<SaveProductRevenueListCubit>(),
    ),
    
    BlocProvider<ProductRevenueSearchCubit>(
      create: (BuildContext context) => sl<ProductRevenueSearchCubit>(),
    ),
    
  ];
}