import 'package:favourite_shop/view_models/favourite_shop_list_cubit/favourite_shop_list_cubit.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';
import 'package:favourite_shop/view_models/edit_favourite_shop_cubit/edit_favourite_shop_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/favourite_shop.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:favourite_shop/view_models/save_favourite_shop_list_cubit/save_favourite_shop_list_cubit.dart';


import 'package:favourite_shop/view_models/favourite_shop_search_cubit/favourite_shop_search_cubit.dart';


abstract final class FavouriteShopBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- FavouriteShop Bloc Provider ------
    BlocProvider<FavouriteShopSelectionCubit>.value(
      value: sl<FavouriteShopSelectionCubit>(),
    ),
    BlocProvider<EditFavouriteShopCubit>(
      create: (BuildContext context) => sl<EditFavouriteShopCubit>(),
    ),
    BlocProvider<FavouriteShopListCubit>(
      create: (BuildContext context) => sl<FavouriteShopListCubit>(),
    ),
    BlocProvider<SaveFavouriteShopListCubit>(
      create: (BuildContext context) => sl<SaveFavouriteShopListCubit>(),
    ),
    
    BlocProvider<FavouriteShopSearchCubit>(
      create: (BuildContext context) => sl<FavouriteShopSearchCubit>(),
    ),
    
  ];
}