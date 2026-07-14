import 'package:product_sub_category/view_models/product_sub_category_list_cubit/product_sub_category_list_cubit.dart';
import 'package:product_sub_category/view_models/product_sub_category_selection_cubit/product_sub_category_selection_cubit.dart';
import 'package:product_sub_category/view_models/edit_product_sub_category_cubit/edit_product_sub_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/product_sub_category.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:product_sub_category/view_models/save_product_sub_category_list_cubit/save_product_sub_category_list_cubit.dart';



abstract final class ProductSubCategoryBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- ProductSubCategory Bloc Provider ------
    BlocProvider<ProductSubCategorySelectionCubit>.value(
      value: sl<ProductSubCategorySelectionCubit>(),
    ),
    BlocProvider<EditProductSubCategoryCubit>(
      create: (BuildContext context) => sl<EditProductSubCategoryCubit>(),
    ),
    BlocProvider<ProductSubCategoryListCubit>(
      create: (BuildContext context) => sl<ProductSubCategoryListCubit>(),
    ),
    BlocProvider<SaveProductSubCategoryListCubit>(
      create: (BuildContext context) => sl<SaveProductSubCategoryListCubit>(),
    ),
    
  ];
}