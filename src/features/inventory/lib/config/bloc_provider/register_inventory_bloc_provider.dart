import 'package:inventory/view_models/inventory_list_cubit/inventory_list_cubit.dart';
import 'package:inventory/view_models/inventory_selection_cubit/inventory_selection_cubit.dart';
import 'package:inventory/view_models/edit_inventory_cubit/edit_inventory_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/inventory.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:inventory/view_models/save_inventory_list_cubit/save_inventory_list_cubit.dart';


import 'package:inventory/view_models/inventory_search_cubit/inventory_search_cubit.dart';


abstract final class InventoryBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Inventory Bloc Provider ------
    BlocProvider<InventorySelectionCubit>.value(
      value: sl<InventorySelectionCubit>(),
    ),
    BlocProvider<EditInventoryCubit>(
      create: (BuildContext context) => sl<EditInventoryCubit>(),
    ),
    BlocProvider<InventoryListCubit>(
      create: (BuildContext context) => sl<InventoryListCubit>(),
    ),
    BlocProvider<SaveInventoryListCubit>(
      create: (BuildContext context) => sl<SaveInventoryListCubit>(),
    ),
    
    BlocProvider<InventorySearchCubit>(
      create: (BuildContext context) => sl<InventorySearchCubit>(),
    ),
    
  ];
}