import 'package:product/view_models/product_list_cubit/product_list_cubit.dart';
import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';
import 'package:product/view_models/edit_product_cubit/edit_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/product.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:product/view_models/save_product_list_cubit/save_product_list_cubit.dart';



abstract final class ProductBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Product Bloc Provider ------
    BlocProvider<ProductSelectionCubit>.value(
      value: sl<ProductSelectionCubit>(),
    ),
    BlocProvider<EditProductCubit>(
      create: (BuildContext context) => sl<EditProductCubit>(),
    ),
    BlocProvider<ProductListCubit>(
      create: (BuildContext context) => sl<ProductListCubit>(),
    ),
    BlocProvider<SaveProductListCubit>(
      create: (BuildContext context) => sl<SaveProductListCubit>(),
    ),
    
  ];
}