// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_delivery_item_get_it_di.dart';
import 'register_delivery_item_form_fields_get_it_di.dart';

import 'register_delivery_item_get_it_di_fire_store_data_source.dart';

import 'package:delivery_item/delivery_item.dart';
import 'package:delivery_item/constants/delivery_item_di_keys.dart';

import 'package:delivery_item/applications/data/builders/i_builder/i_delivery_item_data_builder.dart';
import 'package:delivery_item/applications/data/builders/delivery_item_data_builder.dart';

import 'package:delivery_item/applications/managers/delivery_item_data_manager.dart';
import 'package:delivery_item/applications/managers/delivery_item_form_manager.dart';

import 'package:delivery_item/domain/usecases/save_delivery_item.dart';
import 'package:delivery_item/domain/usecases/update_delivery_item.dart';
import 'package:delivery_item/domain/usecases/delete_delivery_item.dart';

import 'package:delivery_item/domain/usecases/get_stream_all_delivery_items.dart';

import 'package:delivery_item/view_models/delivery_item_list_cubit/delivery_item_list_cubit.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';
import 'package:delivery_item/view_models/edit_delivery_item_cubit/edit_delivery_item_cubit.dart';
import 'package:delivery_item/view_models/delivery_item_delete_cubit/delivery_item_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:delivery_item/config/dependency_injection/register_delivery_item_form_fields_get_it_di.dart';

void registerDeliveryItemGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- DeliveryItem Dependency Injection ----------------

  // 🗄 Data Sources

  registerDeliveryItemGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveDeliveryItem>(() => SaveDeliveryItem(sl()));
  sl.registerLazySingleton<UpdateDeliveryItem>(() => UpdateDeliveryItem(sl()));
  sl.registerLazySingleton<DeleteDeliveryItem>(() => DeleteDeliveryItem(sl()));

  sl.registerLazySingleton<GetStreamAllDeliveryItems>(
      () => GetStreamAllDeliveryItems(sl()));

  // 🎯 Form Fields & Manager register
  registerDeliveryItemFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<DeliveryItemDataManager>(
    () => DeliveryItemDataManager(
      saveDeliveryItem: sl<SaveDeliveryItem>(),
      updateDeliveryItem: sl<UpdateDeliveryItem>(),
      deleteDeliveryItem: sl<DeleteDeliveryItem>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IDeliveryItemDataBuilder>(
      () => DeliveryItemDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeDeliveryItemGetItDI();

  // 📡 View Models

  sl.registerFactory<DeliveryItemListCubit>(() => DeliveryItemListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      deliverySelectionCubit: sl(),
      getStreamAllDeliveryItems: sl<GetStreamAllDeliveryItems>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<DeliveryItemSelectionCubit>(
      () => DeliveryItemSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<DeliveryItemDeleteCubit>(
    () => DeliveryItemDeleteCubit(
      deliveryItemFormManager: sl<DeliveryItemFormManager>(),
      deliveryItemDataBuilder: sl<IDeliveryItemDataBuilder>(),
      deliveryItemDataManager: sl<DeliveryItemDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      deliverySelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditDeliveryItemCubit>(
    () => EditDeliveryItemCubit(
      deliveryItemDataBuilder: sl<IDeliveryItemDataBuilder>(),
      deliveryItemFormManager: sl<DeliveryItemFormManager>(),
      deliveryItemDataManager: sl<DeliveryItemDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      deliverySelectionCubit: sl(),
    ),
  );
}
