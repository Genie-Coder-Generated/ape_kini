// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_delivery_get_it_di.dart';
import 'register_delivery_form_fields_get_it_di.dart';

import 'register_delivery_get_it_di_fire_store_data_source.dart';

import 'package:delivery/delivery.dart';
import 'package:delivery/constants/delivery_di_keys.dart';

import 'package:delivery/applications/data/builders/i_builder/i_delivery_data_builder.dart';
import 'package:delivery/applications/data/builders/delivery_data_builder.dart';

import 'package:delivery/applications/managers/delivery_data_manager.dart';
import 'package:delivery/applications/managers/delivery_form_manager.dart';

import 'package:delivery/domain/usecases/save_delivery.dart';
import 'package:delivery/domain/usecases/update_delivery.dart';
import 'package:delivery/domain/usecases/delete_delivery.dart';

import 'package:delivery/domain/usecases/get_stream_all_deliveries.dart';

import 'package:delivery/view_models/delivery_list_cubit/delivery_list_cubit.dart';
import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';
import 'package:delivery/view_models/edit_delivery_cubit/edit_delivery_cubit.dart';
import 'package:delivery/view_models/delivery_delete_cubit/delivery_delete_cubit.dart';

import 'package:delivery/domain/usecases/upload_delivery_image.dart';
import 'package:delivery/domain/usecases/delete_delivery_image.dart';
import 'package:delivery/applications/managers/delivery_image_manager.dart';
import 'package:delivery/applications/managers/delivery_image_state_manager.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_image_repository.dart';

import 'package:delivery/data/data_sources/fire_storage_data_sources/i_data_sources/i_delivery_image_service.dart';
import 'package:delivery/data/data_sources/fire_storage_data_sources/delivery_image_service_fire_storage_data_source_impl.dart';
import 'package:delivery/domain/repositories/delivery_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:delivery/config/dependency_injection/register_delivery_order_snapshot_form_fields_get_it_di.dart';
import 'package:delivery/config/dependency_injection/register_delivery_form_fields_get_it_di.dart';

void registerDeliveryGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Delivery Dependency Injection ----------------

  // 🗄 Data Sources

  registerDeliveryGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveDelivery>(() => SaveDelivery(sl()));
  sl.registerLazySingleton<UpdateDelivery>(() => UpdateDelivery(sl()));
  sl.registerLazySingleton<DeleteDelivery>(() => DeleteDelivery(sl()));

  sl.registerLazySingleton<GetStreamAllDeliveries>(
      () => GetStreamAllDeliveries(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadDeliveryImage>(
      () => UploadDeliveryImage(sl()));
  sl.registerLazySingleton<DeleteDeliveryImage>(
      () => DeleteDeliveryImage(sl()));

  // 🎯 Form Fields & Manager register
  registerDeliveryOrderSnapshotFormFieldsGetItDI();
  registerDeliveryFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<DeliveryDataManager>(
    () => DeliveryDataManager(
      saveDelivery: sl<SaveDelivery>(),
      updateDelivery: sl<UpdateDelivery>(),
      deleteDelivery: sl<DeleteDelivery>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<DeliveryImageManager>(
    () => DeliveryImageManager(
      uploadDeliveryImage: sl<UploadDeliveryImage>(),
      deleteDeliveryImage: sl<DeleteDeliveryImage>(),
    ),
  );

  sl.registerFactory<DeliveryImageStateManager>(
    () => DeliveryImageStateManager(
      deliveryDataBuilder: sl<IDeliveryDataBuilder>(),
      deliveryImageManager: sl<DeliveryImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IDeliveryDataBuilder>(() => DeliveryDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeDeliveryGetItDI();

  // 📡 View Models

  sl.registerFactory<DeliveryListCubit>(() => DeliveryListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      getStreamAllDeliveries: sl<GetStreamAllDeliveries>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<DeliverySelectionCubit>(
      () => DeliverySelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<DeliveryDeleteCubit>(
    () => DeliveryDeleteCubit(
      deliveryFormManager: sl<DeliveryFormManager>(),
      deliveryDataBuilder: sl<IDeliveryDataBuilder>(),
      deliveryDataManager: sl<DeliveryDataManager>(),
      deliveryImageStateManager: sl<DeliveryImageStateManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditDeliveryCubit>(
    () => EditDeliveryCubit(
      deliveryDataBuilder: sl<IDeliveryDataBuilder>(),
      deliveryFormManager: sl<DeliveryFormManager>(),
      deliveryDataManager: sl<DeliveryDataManager>(),
      deliveryImageStateManager: sl<DeliveryImageStateManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );
}
