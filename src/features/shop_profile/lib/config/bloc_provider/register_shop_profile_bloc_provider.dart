import 'package:shop_profile/view_models/shop_profile_list_cubit/shop_profile_list_cubit.dart';
import 'package:shop_profile/view_models/shop_profile_selection_cubit/shop_profile_selection_cubit.dart';
import 'package:shop_profile/view_models/edit_shop_profile_cubit/edit_shop_profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/shop_profile.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:shop_profile/view_models/save_shop_profile_list_cubit/save_shop_profile_list_cubit.dart';



abstract final class ShopProfileBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- ShopProfile Bloc Provider ------
    BlocProvider<ShopProfileSelectionCubit>.value(
      value: sl<ShopProfileSelectionCubit>(),
    ),
    BlocProvider<EditShopProfileCubit>(
      create: (BuildContext context) => sl<EditShopProfileCubit>(),
    ),
    BlocProvider<ShopProfileListCubit>(
      create: (BuildContext context) => sl<ShopProfileListCubit>(),
    ),
    BlocProvider<SaveShopProfileListCubit>(
      create: (BuildContext context) => sl<SaveShopProfileListCubit>(),
    ),
    
  ];
}