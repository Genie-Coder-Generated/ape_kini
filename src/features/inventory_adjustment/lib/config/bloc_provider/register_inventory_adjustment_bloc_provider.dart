import 'package:inventory_adjustment/view_models/inventory_adjustment_list_cubit/inventory_adjustment_list_cubit.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_selection_cubit/inventory_adjustment_selection_cubit.dart';
import 'package:inventory_adjustment/view_models/edit_inventory_adjustment_cubit/edit_inventory_adjustment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/inventory_adjustment.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:inventory_adjustment/view_models/save_inventory_adjustment_list_cubit/save_inventory_adjustment_list_cubit.dart';



abstract final class InventoryAdjustmentBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- InventoryAdjustment Bloc Provider ------
    BlocProvider<InventoryAdjustmentSelectionCubit>.value(
      value: sl<InventoryAdjustmentSelectionCubit>(),
    ),
    BlocProvider<EditInventoryAdjustmentCubit>(
      create: (BuildContext context) => sl<EditInventoryAdjustmentCubit>(),
    ),
    BlocProvider<InventoryAdjustmentListCubit>(
      create: (BuildContext context) => sl<InventoryAdjustmentListCubit>(),
    ),
    BlocProvider<SaveInventoryAdjustmentListCubit>(
      create: (BuildContext context) => sl<SaveInventoryAdjustmentListCubit>(),
    ),
    
  ];
}