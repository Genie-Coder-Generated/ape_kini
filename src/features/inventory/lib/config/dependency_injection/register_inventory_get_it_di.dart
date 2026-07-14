// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_inventory_get_it_di.dart';
import 'register_inventory_form_fields_get_it_di.dart';

import 'register_inventory_get_it_di_fire_store_data_source.dart';

import 'package:inventory/inventory.dart';
import 'package:inventory/constants/inventory_di_keys.dart';

import 'package:inventory/applications/data/builders/i_builder/i_inventory_data_builder.dart';
import 'package:inventory/applications/data/builders/inventory_data_builder.dart';

import 'package:inventory/applications/managers/inventory_data_manager.dart';
import 'package:inventory/applications/managers/inventory_form_manager.dart';

import 'package:inventory/domain/usecases/save_inventory.dart';
import 'package:inventory/domain/usecases/update_inventory.dart';
import 'package:inventory/domain/usecases/delete_inventory.dart';

import 'package:inventory/domain/usecases/get_stream_all_inventories.dart';

import 'package:inventory/view_models/inventory_list_cubit/inventory_list_cubit.dart';
import 'package:inventory/view_models/inventory_selection_cubit/inventory_selection_cubit.dart';
import 'package:inventory/view_models/edit_inventory_cubit/edit_inventory_cubit.dart';
import 'package:inventory/view_models/inventory_delete_cubit/inventory_delete_cubit.dart';

import 'package:inventory/view_models/inventory_search_cubit/inventory_search_cubit.dart';

// Form Fields & Manager imports
import 'package:inventory/config/dependency_injection/register_inventory_form_fields_get_it_di.dart';

void registerInventoryGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Inventory Dependency Injection ----------------

  // 🗄 Data Sources

  registerInventoryGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveInventory>(() => SaveInventory(sl()));
  sl.registerLazySingleton<UpdateInventory>(() => UpdateInventory(sl()));
  sl.registerLazySingleton<DeleteInventory>(() => DeleteInventory(sl()));

  sl.registerLazySingleton<GetStreamAllInventories>(
      () => GetStreamAllInventories(sl()));

  // 🎯 Form Fields & Manager register
  registerInventoryFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<InventoryDataManager>(
    () => InventoryDataManager(
      saveInventory: sl<SaveInventory>(),
      updateInventory: sl<UpdateInventory>(),
      deleteInventory: sl<DeleteInventory>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IInventoryDataBuilder>(() => InventoryDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeInventoryGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<InventoryListCubit>(() => InventoryListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      getStreamAllInventories: sl<GetStreamAllInventories>()));
  sl.registerFactory<InventorySearchCubit>(
      () => InventorySearchCubit(inventoryListCubit: sl<InventoryListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<InventorySelectionCubit>(
      () => InventorySelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<InventoryDeleteCubit>(
    () => InventoryDeleteCubit(
      inventoryFormManager: sl<InventoryFormManager>(),
      inventoryDataBuilder: sl<IInventoryDataBuilder>(),
      inventoryDataManager: sl<InventoryDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditInventoryCubit>(
    () => EditInventoryCubit(
      inventoryDataBuilder: sl<IInventoryDataBuilder>(),
      inventoryFormManager: sl<InventoryFormManager>(),
      inventoryDataManager: sl<InventoryDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );
}
