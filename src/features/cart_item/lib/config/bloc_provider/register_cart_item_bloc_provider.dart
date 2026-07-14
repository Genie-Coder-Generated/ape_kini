import 'package:cart_item/view_models/cart_item_list_cubit/cart_item_list_cubit.dart';
import 'package:cart_item/view_models/cart_item_selection_cubit/cart_item_selection_cubit.dart';
import 'package:cart_item/view_models/edit_cart_item_cubit/edit_cart_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart_item/cart_item.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:cart_item/view_models/save_cart_item_list_cubit/save_cart_item_list_cubit.dart';



abstract final class CartItemBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- CartItem Bloc Provider ------
    BlocProvider<CartItemSelectionCubit>.value(
      value: sl<CartItemSelectionCubit>(),
    ),
    BlocProvider<EditCartItemCubit>(
      create: (BuildContext context) => sl<EditCartItemCubit>(),
    ),
    BlocProvider<CartItemListCubit>(
      create: (BuildContext context) => sl<CartItemListCubit>(),
    ),
    BlocProvider<SaveCartItemListCubit>(
      create: (BuildContext context) => sl<SaveCartItemListCubit>(),
    ),
    
  ];
}