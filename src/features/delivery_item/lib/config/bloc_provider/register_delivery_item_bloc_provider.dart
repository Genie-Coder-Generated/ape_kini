import 'package:delivery_item/view_models/delivery_item_list_cubit/delivery_item_list_cubit.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';
import 'package:delivery_item/view_models/edit_delivery_item_cubit/edit_delivery_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/delivery_item.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:delivery_item/view_models/save_delivery_item_list_cubit/save_delivery_item_list_cubit.dart';



abstract final class DeliveryItemBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- DeliveryItem Bloc Provider ------
    BlocProvider<DeliveryItemSelectionCubit>.value(
      value: sl<DeliveryItemSelectionCubit>(),
    ),
    BlocProvider<EditDeliveryItemCubit>(
      create: (BuildContext context) => sl<EditDeliveryItemCubit>(),
    ),
    BlocProvider<DeliveryItemListCubit>(
      create: (BuildContext context) => sl<DeliveryItemListCubit>(),
    ),
    BlocProvider<SaveDeliveryItemListCubit>(
      create: (BuildContext context) => sl<SaveDeliveryItemListCubit>(),
    ),
    
  ];
}