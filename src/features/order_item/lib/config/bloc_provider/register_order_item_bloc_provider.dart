import 'package:order_item/view_models/order_item_list_cubit/order_item_list_cubit.dart';
import 'package:order_item/view_models/order_item_selection_cubit/order_item_selection_cubit.dart';
import 'package:order_item/view_models/edit_order_item_cubit/edit_order_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/order_item.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:order_item/view_models/save_order_item_list_cubit/save_order_item_list_cubit.dart';



abstract final class OrderItemBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- OrderItem Bloc Provider ------
    BlocProvider<OrderItemSelectionCubit>.value(
      value: sl<OrderItemSelectionCubit>(),
    ),
    BlocProvider<EditOrderItemCubit>(
      create: (BuildContext context) => sl<EditOrderItemCubit>(),
    ),
    BlocProvider<OrderItemListCubit>(
      create: (BuildContext context) => sl<OrderItemListCubit>(),
    ),
    BlocProvider<SaveOrderItemListCubit>(
      create: (BuildContext context) => sl<SaveOrderItemListCubit>(),
    ),
    
  ];
}