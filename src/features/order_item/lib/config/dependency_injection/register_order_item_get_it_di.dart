// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_order_item_get_it_di.dart';
import 'register_order_item_form_fields_get_it_di.dart';

import 'register_order_item_get_it_di_fire_store_data_source.dart';

import 'package:order_item/order_item.dart';
import 'package:order_item/constants/order_item_di_keys.dart';

import 'package:order_item/applications/data/builders/i_builder/i_order_item_data_builder.dart';
import 'package:order_item/applications/data/builders/order_item_data_builder.dart';

import 'package:order_item/applications/managers/order_item_data_manager.dart';
import 'package:order_item/applications/managers/order_item_form_manager.dart';

import 'package:order_item/domain/usecases/save_order_item.dart';
import 'package:order_item/domain/usecases/update_order_item.dart';
import 'package:order_item/domain/usecases/delete_order_item.dart';

import 'package:order_item/domain/usecases/get_stream_all_order_items.dart';

import 'package:order_item/view_models/order_item_list_cubit/order_item_list_cubit.dart';
import 'package:order_item/view_models/order_item_selection_cubit/order_item_selection_cubit.dart';
import 'package:order_item/view_models/edit_order_item_cubit/edit_order_item_cubit.dart';
import 'package:order_item/view_models/order_item_delete_cubit/order_item_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:order_item/config/dependency_injection/register_order_item_form_fields_get_it_di.dart';

void registerOrderItemGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- OrderItem Dependency Injection ----------------

  // 🗄 Data Sources

  registerOrderItemGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveOrderItem>(() => SaveOrderItem(sl()));
  sl.registerLazySingleton<UpdateOrderItem>(() => UpdateOrderItem(sl()));
  sl.registerLazySingleton<DeleteOrderItem>(() => DeleteOrderItem(sl()));

  sl.registerLazySingleton<GetStreamAllOrderItems>(
      () => GetStreamAllOrderItems(sl()));

  // 🎯 Form Fields & Manager register
  registerOrderItemFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<OrderItemDataManager>(
    () => OrderItemDataManager(
      saveOrderItem: sl<SaveOrderItem>(),
      updateOrderItem: sl<UpdateOrderItem>(),
      deleteOrderItem: sl<DeleteOrderItem>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IOrderItemDataBuilder>(() => OrderItemDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeOrderItemGetItDI();

  // 📡 View Models

  sl.registerFactory<OrderItemListCubit>(() => OrderItemListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      orderSelectionCubit: sl(),
      getStreamAllOrderItems: sl<GetStreamAllOrderItems>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<OrderItemSelectionCubit>(
      () => OrderItemSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<OrderItemDeleteCubit>(
    () => OrderItemDeleteCubit(
      orderItemFormManager: sl<OrderItemFormManager>(),
      orderItemDataBuilder: sl<IOrderItemDataBuilder>(),
      orderItemDataManager: sl<OrderItemDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      orderSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditOrderItemCubit>(
    () => EditOrderItemCubit(
      orderItemDataBuilder: sl<IOrderItemDataBuilder>(),
      orderItemFormManager: sl<OrderItemFormManager>(),
      orderItemDataManager: sl<OrderItemDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      orderSelectionCubit: sl(),
    ),
  );
}
