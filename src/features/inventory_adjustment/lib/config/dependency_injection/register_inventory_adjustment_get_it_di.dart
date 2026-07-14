// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_inventory_adjustment_get_it_di.dart';
import 'register_inventory_adjustment_form_fields_get_it_di.dart';

import 'register_inventory_adjustment_get_it_di_fire_store_data_source.dart';

import 'package:inventory_adjustment/inventory_adjustment.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_di_keys.dart';

import 'package:inventory_adjustment/applications/data/builders/i_builder/i_inventory_adjustment_data_builder.dart';
import 'package:inventory_adjustment/applications/data/builders/inventory_adjustment_data_builder.dart';

import 'package:inventory_adjustment/applications/managers/inventory_adjustment_data_manager.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_form_manager.dart';

import 'package:inventory_adjustment/domain/usecases/save_inventory_adjustment.dart';
import 'package:inventory_adjustment/domain/usecases/update_inventory_adjustment.dart';
import 'package:inventory_adjustment/domain/usecases/delete_inventory_adjustment.dart';

import 'package:inventory_adjustment/domain/usecases/get_stream_all_inventory_adjustments.dart';

import 'package:inventory_adjustment/view_models/inventory_adjustment_list_cubit/inventory_adjustment_list_cubit.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_selection_cubit/inventory_adjustment_selection_cubit.dart';
import 'package:inventory_adjustment/view_models/edit_inventory_adjustment_cubit/edit_inventory_adjustment_cubit.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_delete_cubit/inventory_adjustment_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:inventory_adjustment/config/dependency_injection/register_inventory_adjustment_item_form_fields_get_it_di.dart';
import 'package:inventory_adjustment/config/dependency_injection/register_inventory_adjustment_form_fields_get_it_di.dart';

void registerInventoryAdjustmentGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- InventoryAdjustment Dependency Injection ----------------

  // 🗄 Data Sources

  registerInventoryAdjustmentGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveInventoryAdjustment>(
      () => SaveInventoryAdjustment(sl()));
  sl.registerLazySingleton<UpdateInventoryAdjustment>(
      () => UpdateInventoryAdjustment(sl()));
  sl.registerLazySingleton<DeleteInventoryAdjustment>(
      () => DeleteInventoryAdjustment(sl()));

  sl.registerLazySingleton<GetStreamAllInventoryAdjustments>(
      () => GetStreamAllInventoryAdjustments(sl()));

  // 🎯 Form Fields & Manager register
  registerInventoryAdjustmentItemFormFieldsGetItDI();
  registerInventoryAdjustmentFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<InventoryAdjustmentDataManager>(
    () => InventoryAdjustmentDataManager(
      saveInventoryAdjustment: sl<SaveInventoryAdjustment>(),
      updateInventoryAdjustment: sl<UpdateInventoryAdjustment>(),
      deleteInventoryAdjustment: sl<DeleteInventoryAdjustment>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IInventoryAdjustmentDataBuilder>(
      () => InventoryAdjustmentDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeInventoryAdjustmentGetItDI();

  // 📡 View Models

  sl.registerFactory<InventoryAdjustmentListCubit>(() =>
      InventoryAdjustmentListCubit(
          shopSelectionCubit: sl(),
          getStreamAllInventoryAdjustments:
              sl<GetStreamAllInventoryAdjustments>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<InventoryAdjustmentSelectionCubit>(
      () => InventoryAdjustmentSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<InventoryAdjustmentDeleteCubit>(
    () => InventoryAdjustmentDeleteCubit(
      inventoryAdjustmentFormManager: sl<InventoryAdjustmentFormManager>(),
      inventoryAdjustmentDataBuilder: sl<IInventoryAdjustmentDataBuilder>(),
      inventoryAdjustmentDataManager: sl<InventoryAdjustmentDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditInventoryAdjustmentCubit>(
    () => EditInventoryAdjustmentCubit(
      inventoryAdjustmentDataBuilder: sl<IInventoryAdjustmentDataBuilder>(),
      inventoryAdjustmentFormManager: sl<InventoryAdjustmentFormManager>(),
      inventoryAdjustmentDataManager: sl<InventoryAdjustmentDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
