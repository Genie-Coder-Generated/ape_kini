import 'package:cart/view_models/cart_list_cubit/cart_list_cubit.dart';
import 'package:cart/view_models/cart_selection_cubit/cart_selection_cubit.dart';
import 'package:cart/view_models/edit_cart_cubit/edit_cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart/cart.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:cart/view_models/save_cart_list_cubit/save_cart_list_cubit.dart';



abstract final class CartBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Cart Bloc Provider ------
    BlocProvider<CartSelectionCubit>.value(
      value: sl<CartSelectionCubit>(),
    ),
    BlocProvider<EditCartCubit>(
      create: (BuildContext context) => sl<EditCartCubit>(),
    ),
    BlocProvider<CartListCubit>(
      create: (BuildContext context) => sl<CartListCubit>(),
    ),
    BlocProvider<SaveCartListCubit>(
      create: (BuildContext context) => sl<SaveCartListCubit>(),
    ),
    
  ];
}