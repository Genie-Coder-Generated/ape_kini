import 'package:delivery/view_models/delivery_list_cubit/delivery_list_cubit.dart';
import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';
import 'package:delivery/view_models/edit_delivery_cubit/edit_delivery_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery/delivery.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:delivery/view_models/save_delivery_list_cubit/save_delivery_list_cubit.dart';



abstract final class DeliveryBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Delivery Bloc Provider ------
    BlocProvider<DeliverySelectionCubit>.value(
      value: sl<DeliverySelectionCubit>(),
    ),
    BlocProvider<EditDeliveryCubit>(
      create: (BuildContext context) => sl<EditDeliveryCubit>(),
    ),
    BlocProvider<DeliveryListCubit>(
      create: (BuildContext context) => sl<DeliveryListCubit>(),
    ),
    BlocProvider<SaveDeliveryListCubit>(
      create: (BuildContext context) => sl<SaveDeliveryListCubit>(),
    ),
    
  ];
}