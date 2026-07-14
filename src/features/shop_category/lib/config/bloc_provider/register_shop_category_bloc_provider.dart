import 'package:shop_category/view_models/shop_category_list_cubit/shop_category_list_cubit.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:shop_category/view_models/edit_shop_category_cubit/edit_shop_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/shop_category.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:shop_category/view_models/save_shop_category_list_cubit/save_shop_category_list_cubit.dart';


import 'package:shop_category/view_models/shop_category_search_cubit/shop_category_search_cubit.dart';


abstract final class ShopCategoryBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- ShopCategory Bloc Provider ------
    BlocProvider<ShopCategorySelectionCubit>.value(
      value: sl<ShopCategorySelectionCubit>(),
    ),
    BlocProvider<EditShopCategoryCubit>(
      create: (BuildContext context) => sl<EditShopCategoryCubit>(),
    ),
    BlocProvider<ShopCategoryListCubit>(
      create: (BuildContext context) => sl<ShopCategoryListCubit>(),
    ),
    BlocProvider<SaveShopCategoryListCubit>(
      create: (BuildContext context) => sl<SaveShopCategoryListCubit>(),
    ),
    
    BlocProvider<ShopCategorySearchCubit>(
      create: (BuildContext context) => sl<ShopCategorySearchCubit>(),
    ),
    
  ];
}