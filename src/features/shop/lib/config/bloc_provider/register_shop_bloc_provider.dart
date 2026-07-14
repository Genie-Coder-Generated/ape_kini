import 'package:shop/view_models/shop_list_cubit/shop_list_cubit.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';
import 'package:shop/view_models/edit_shop_cubit/edit_shop_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/shop.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:shop/view_models/save_shop_list_cubit/save_shop_list_cubit.dart';


import 'package:shop/view_models/shop_search_cubit/shop_search_cubit.dart';


abstract final class ShopBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Shop Bloc Provider ------
    BlocProvider<ShopSelectionCubit>.value(
      value: sl<ShopSelectionCubit>(),
    ),
    BlocProvider<EditShopCubit>(
      create: (BuildContext context) => sl<EditShopCubit>(),
    ),
    BlocProvider<ShopListCubit>(
      create: (BuildContext context) => sl<ShopListCubit>(),
    ),
    BlocProvider<SaveShopListCubit>(
      create: (BuildContext context) => sl<SaveShopListCubit>(),
    ),
    
    BlocProvider<ShopSearchCubit>(
      create: (BuildContext context) => sl<ShopSearchCubit>(),
    ),
    
  ];
}