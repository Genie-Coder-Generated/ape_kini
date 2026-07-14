// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_delivery_address_get_it_di.dart';
import 'register_delivery_address_form_fields_get_it_di.dart';

import 'register_delivery_address_get_it_di_fire_store_data_source.dart';

import 'package:delivery_address/delivery_address.dart';
import 'package:delivery_address/constants/delivery_address_di_keys.dart';

import 'package:delivery_address/applications/data/builders/i_builder/i_delivery_address_data_builder.dart';
import 'package:delivery_address/applications/data/builders/delivery_address_data_builder.dart';

import 'package:delivery_address/applications/managers/delivery_address_data_manager.dart';
import 'package:delivery_address/applications/managers/delivery_address_form_manager.dart';

import 'package:delivery_address/domain/usecases/save_delivery_address.dart';
import 'package:delivery_address/domain/usecases/update_delivery_address.dart';
import 'package:delivery_address/domain/usecases/delete_delivery_address.dart';

import 'package:delivery_address/domain/usecases/get_stream_all_delivery_addresss.dart';

import 'package:delivery_address/view_models/delivery_address_list_cubit/delivery_address_list_cubit.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';
import 'package:delivery_address/view_models/edit_delivery_address_cubit/edit_delivery_address_cubit.dart';
import 'package:delivery_address/view_models/delivery_address_delete_cubit/delivery_address_delete_cubit.dart';

import 'package:delivery_address/view_models/delivery_address_search_cubit/delivery_address_search_cubit.dart';

import 'package:location_reader/location_reader.dart';

// Form Fields & Manager imports
import 'package:delivery_address/config/dependency_injection/register_delivery_address_form_fields_get_it_di.dart';

void registerDeliveryAddressGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- DeliveryAddress Dependency Injection ----------------

  // 🗄 Data Sources

  registerDeliveryAddressGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveDeliveryAddress>(
      () => SaveDeliveryAddress(sl()));
  sl.registerLazySingleton<UpdateDeliveryAddress>(
      () => UpdateDeliveryAddress(sl()));
  sl.registerLazySingleton<DeleteDeliveryAddress>(
      () => DeleteDeliveryAddress(sl()));

  sl.registerLazySingleton<GetStreamAllDeliveryAddresss>(
      () => GetStreamAllDeliveryAddresss(sl()));

  // 🎯 Form Fields & Manager register
  registerDeliveryAddressFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<DeliveryAddressDataManager>(
    () => DeliveryAddressDataManager(
      saveDeliveryAddress: sl<SaveDeliveryAddress>(),
      updateDeliveryAddress: sl<UpdateDeliveryAddress>(),
      deleteDeliveryAddress: sl<DeleteDeliveryAddress>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IDeliveryAddressDataBuilder>(
      () => DeliveryAddressDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeDeliveryAddressGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<DeliveryAddressListCubit>(() =>
      DeliveryAddressListCubit(
          getStreamAllDeliveryAddresss: sl<GetStreamAllDeliveryAddresss>()));
  sl.registerFactory<DeliveryAddressSearchCubit>(() =>
      DeliveryAddressSearchCubit(
          deliveryAddressListCubit: sl<DeliveryAddressListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<DeliveryAddressSelectionCubit>(
      () => DeliveryAddressSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<DeliveryAddressDeleteCubit>(
    () => DeliveryAddressDeleteCubit(
      deliveryAddressFormManager: sl<DeliveryAddressFormManager>(),
      deliveryAddressDataBuilder: sl<IDeliveryAddressDataBuilder>(),
      deliveryAddressDataManager: sl<DeliveryAddressDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditDeliveryAddressCubit>(
    () => EditDeliveryAddressCubit(
      deliveryAddressDataBuilder: sl<IDeliveryAddressDataBuilder>(),
      deliveryAddressFormManager: sl<DeliveryAddressFormManager>(),
      deliveryAddressDataManager: sl<DeliveryAddressDataManager>(),
    ),
  );
}
