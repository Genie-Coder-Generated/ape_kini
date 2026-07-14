// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_order_get_it_di.dart';
import 'register_order_form_fields_get_it_di.dart';

import 'register_order_get_it_di_fire_store_data_source.dart';

import 'package:order/order.dart';
import 'package:order/constants/order_di_keys.dart';

import 'package:order/applications/data/builders/i_builder/i_order_data_builder.dart';
import 'package:order/applications/data/builders/order_data_builder.dart';

import 'package:order/applications/managers/order_data_manager.dart';
import 'package:order/applications/managers/order_form_manager.dart';

import 'package:order/domain/usecases/save_order.dart';
import 'package:order/domain/usecases/update_order.dart';
import 'package:order/domain/usecases/delete_order.dart';

import 'package:order/domain/usecases/get_stream_all_orders.dart';

import 'package:order/view_models/order_list_cubit/order_list_cubit.dart';
import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';
import 'package:order/view_models/edit_order_cubit/edit_order_cubit.dart';
import 'package:order/view_models/order_delete_cubit/order_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:order/config/dependency_injection/register_order_form_fields_get_it_di.dart';

void registerOrderGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Order Dependency Injection ----------------

  // 🗄 Data Sources

  registerOrderGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveOrder>(() => SaveOrder(sl()));
  sl.registerLazySingleton<UpdateOrder>(() => UpdateOrder(sl()));
  sl.registerLazySingleton<DeleteOrder>(() => DeleteOrder(sl()));

  sl.registerLazySingleton<GetStreamAllOrders>(() => GetStreamAllOrders(sl()));

  // 🎯 Form Fields & Manager register
  registerOrderFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<OrderDataManager>(
    () => OrderDataManager(
      saveOrder: sl<SaveOrder>(),
      updateOrder: sl<UpdateOrder>(),
      deleteOrder: sl<DeleteOrder>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IOrderDataBuilder>(() => OrderDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeOrderGetItDI();

  // 📡 View Models

  sl.registerFactory<OrderListCubit>(() => OrderListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      getStreamAllOrders: sl<GetStreamAllOrders>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<OrderSelectionCubit>(() => OrderSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<OrderDeleteCubit>(
    () => OrderDeleteCubit(
      orderFormManager: sl<OrderFormManager>(),
      orderDataBuilder: sl<IOrderDataBuilder>(),
      orderDataManager: sl<OrderDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditOrderCubit>(
    () => EditOrderCubit(
      orderDataBuilder: sl<IOrderDataBuilder>(),
      orderFormManager: sl<OrderFormManager>(),
      orderDataManager: sl<OrderDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      deliveryAddressSelectionCubit: sl(),
    ),
  );
}
