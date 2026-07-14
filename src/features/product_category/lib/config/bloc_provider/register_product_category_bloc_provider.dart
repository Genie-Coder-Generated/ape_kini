import 'package:product_category/view_models/product_category_list_cubit/product_category_list_cubit.dart';
import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';
import 'package:product_category/view_models/edit_product_category_cubit/edit_product_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_category/product_category.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:product_category/view_models/save_product_category_list_cubit/save_product_category_list_cubit.dart';



abstract final class ProductCategoryBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- ProductCategory Bloc Provider ------
    BlocProvider<ProductCategorySelectionCubit>.value(
      value: sl<ProductCategorySelectionCubit>(),
    ),
    BlocProvider<EditProductCategoryCubit>(
      create: (BuildContext context) => sl<EditProductCategoryCubit>(),
    ),
    BlocProvider<ProductCategoryListCubit>(
      create: (BuildContext context) => sl<ProductCategoryListCubit>(),
    ),
    BlocProvider<SaveProductCategoryListCubit>(
      create: (BuildContext context) => sl<SaveProductCategoryListCubit>(),
    ),
    
  ];
}