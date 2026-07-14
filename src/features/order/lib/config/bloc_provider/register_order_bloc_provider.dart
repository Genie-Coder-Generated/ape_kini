import 'package:order/view_models/order_list_cubit/order_list_cubit.dart';
import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';
import 'package:order/view_models/edit_order_cubit/edit_order_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/order.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:order/view_models/save_order_list_cubit/save_order_list_cubit.dart';



abstract final class OrderBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Order Bloc Provider ------
    BlocProvider<OrderSelectionCubit>.value(
      value: sl<OrderSelectionCubit>(),
    ),
    BlocProvider<EditOrderCubit>(
      create: (BuildContext context) => sl<EditOrderCubit>(),
    ),
    BlocProvider<OrderListCubit>(
      create: (BuildContext context) => sl<OrderListCubit>(),
    ),
    BlocProvider<SaveOrderListCubit>(
      create: (BuildContext context) => sl<SaveOrderListCubit>(),
    ),
    
  ];
}