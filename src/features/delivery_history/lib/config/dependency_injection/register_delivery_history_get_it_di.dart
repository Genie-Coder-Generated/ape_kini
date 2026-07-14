// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_delivery_history_get_it_di.dart';
import 'register_delivery_history_form_fields_get_it_di.dart';

import 'register_delivery_history_get_it_di_fire_store_data_source.dart';

import 'package:delivery_history/delivery_history.dart';
import 'package:delivery_history/constants/delivery_history_di_keys.dart';

import 'package:delivery_history/applications/data/builders/i_builder/i_delivery_history_data_builder.dart';
import 'package:delivery_history/applications/data/builders/delivery_history_data_builder.dart';

import 'package:delivery_history/applications/managers/delivery_history_data_manager.dart';
import 'package:delivery_history/applications/managers/delivery_history_form_manager.dart';

import 'package:delivery_history/domain/usecases/save_delivery_history.dart';
import 'package:delivery_history/domain/usecases/update_delivery_history.dart';
import 'package:delivery_history/domain/usecases/delete_delivery_history.dart';

import 'package:delivery_history/domain/usecases/get_stream_all_delivery_histories.dart';

import 'package:delivery_history/view_models/delivery_history_list_cubit/delivery_history_list_cubit.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';
import 'package:delivery_history/view_models/edit_delivery_history_cubit/edit_delivery_history_cubit.dart';
import 'package:delivery_history/view_models/delivery_history_delete_cubit/delivery_history_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:delivery_history/config/dependency_injection/register_delivery_item_form_fields_get_it_di.dart';
import 'package:delivery_history/config/dependency_injection/register_delivery_shop_form_fields_get_it_di.dart';
import 'package:delivery_history/config/dependency_injection/register_delivery_customer_form_fields_get_it_di.dart';
import 'package:delivery_history/config/dependency_injection/register_delivery_history_form_fields_get_it_di.dart';

void registerDeliveryHistoryGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- DeliveryHistory Dependency Injection ----------------

  // 🗄 Data Sources

  registerDeliveryHistoryGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveDeliveryHistory>(
      () => SaveDeliveryHistory(sl()));
  sl.registerLazySingleton<UpdateDeliveryHistory>(
      () => UpdateDeliveryHistory(sl()));
  sl.registerLazySingleton<DeleteDeliveryHistory>(
      () => DeleteDeliveryHistory(sl()));

  sl.registerLazySingleton<GetStreamAllDeliveryHistories>(
      () => GetStreamAllDeliveryHistories(sl()));

  // 🎯 Form Fields & Manager register
  registerDeliveryItemFormFieldsGetItDI();
  registerDeliveryShopFormFieldsGetItDI();
  registerDeliveryCustomerFormFieldsGetItDI();
  registerDeliveryHistoryFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<DeliveryHistoryDataManager>(
    () => DeliveryHistoryDataManager(
      saveDeliveryHistory: sl<SaveDeliveryHistory>(),
      updateDeliveryHistory: sl<UpdateDeliveryHistory>(),
      deleteDeliveryHistory: sl<DeleteDeliveryHistory>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IDeliveryHistoryDataBuilder>(
      () => DeliveryHistoryDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeDeliveryHistoryGetItDI();

  // 📡 View Models

  sl.registerFactory<DeliveryHistoryListCubit>(() => DeliveryHistoryListCubit(
      riderSelectionCubit: sl(),
      getStreamAllDeliveryHistories: sl<GetStreamAllDeliveryHistories>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<DeliveryHistorySelectionCubit>(
      () => DeliveryHistorySelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<DeliveryHistoryDeleteCubit>(
    () => DeliveryHistoryDeleteCubit(
      deliveryHistoryFormManager: sl<DeliveryHistoryFormManager>(),
      deliveryHistoryDataBuilder: sl<IDeliveryHistoryDataBuilder>(),
      deliveryHistoryDataManager: sl<DeliveryHistoryDataManager>(),
      riderSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditDeliveryHistoryCubit>(
    () => EditDeliveryHistoryCubit(
      deliveryHistoryDataBuilder: sl<IDeliveryHistoryDataBuilder>(),
      deliveryHistoryFormManager: sl<DeliveryHistoryFormManager>(),
      deliveryHistoryDataManager: sl<DeliveryHistoryDataManager>(),
      riderSelectionCubit: sl(),
    ),
  );
}
