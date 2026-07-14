// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_customer_get_it_di.dart';
import 'register_customer_form_fields_get_it_di.dart';

import 'register_customer_get_it_di_fire_store_data_source.dart';

import 'package:customer/customer.dart';
import 'package:customer/constants/customer_di_keys.dart';

import 'package:customer/applications/data/builders/i_builder/i_customer_data_builder.dart';
import 'package:customer/applications/data/builders/customer_data_builder.dart';

import 'package:customer/applications/managers/customer_data_manager.dart';
import 'package:customer/applications/managers/customer_form_manager.dart';

import 'package:customer/domain/usecases/save_customer.dart';
import 'package:customer/domain/usecases/update_customer.dart';
import 'package:customer/domain/usecases/delete_customer.dart';

import 'package:customer/domain/usecases/get_stream_all_customers.dart';

import 'package:customer/view_models/customer_list_cubit/customer_list_cubit.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';
import 'package:customer/view_models/edit_customer_cubit/edit_customer_cubit.dart';
import 'package:customer/view_models/customer_delete_cubit/customer_delete_cubit.dart';

import 'package:customer/view_models/customer_search_cubit/customer_search_cubit.dart';

import 'package:customer/domain/usecases/upload_customer_image.dart';
import 'package:customer/domain/usecases/delete_customer_image.dart';
import 'package:customer/applications/managers/customer_image_manager.dart';
import 'package:customer/applications/managers/customer_image_state_manager.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_image_repository.dart';

import 'package:customer/data/data_sources/fire_storage_data_sources/i_data_sources/i_customer_image_service.dart';
import 'package:customer/data/data_sources/fire_storage_data_sources/customer_image_service_fire_storage_data_source_impl.dart';
import 'package:customer/domain/repositories/customer_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:customer/config/dependency_injection/register_customer_form_fields_get_it_di.dart';

void registerCustomerGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Customer Dependency Injection ----------------

  // 🗄 Data Sources

  registerCustomerGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveCustomer>(() => SaveCustomer(sl()));
  sl.registerLazySingleton<UpdateCustomer>(() => UpdateCustomer(sl()));
  sl.registerLazySingleton<DeleteCustomer>(() => DeleteCustomer(sl()));

  sl.registerLazySingleton<GetStreamAllCustomers>(
      () => GetStreamAllCustomers(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadCustomerImage>(
      () => UploadCustomerImage(sl()));
  sl.registerLazySingleton<DeleteCustomerImage>(
      () => DeleteCustomerImage(sl()));

  // 🎯 Form Fields & Manager register
  registerCustomerFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<CustomerDataManager>(
    () => CustomerDataManager(
      saveCustomer: sl<SaveCustomer>(),
      updateCustomer: sl<UpdateCustomer>(),
      deleteCustomer: sl<DeleteCustomer>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<CustomerImageManager>(
    () => CustomerImageManager(
      uploadCustomerImage: sl<UploadCustomerImage>(),
      deleteCustomerImage: sl<DeleteCustomerImage>(),
    ),
  );

  sl.registerFactory<CustomerImageStateManager>(
    () => CustomerImageStateManager(
      customerDataBuilder: sl<ICustomerDataBuilder>(),
      customerImageManager: sl<CustomerImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ICustomerDataBuilder>(() => CustomerDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeCustomerGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<CustomerListCubit>(() => CustomerListCubit(
      shopSelectionCubit: sl(),
      getStreamAllCustomers: sl<GetStreamAllCustomers>()));
  sl.registerFactory<CustomerSearchCubit>(
      () => CustomerSearchCubit(customerListCubit: sl<CustomerListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<CustomerSelectionCubit>(
      () => CustomerSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<CustomerDeleteCubit>(
    () => CustomerDeleteCubit(
      customerFormManager: sl<CustomerFormManager>(),
      customerDataBuilder: sl<ICustomerDataBuilder>(),
      customerDataManager: sl<CustomerDataManager>(),
      customerImageStateManager: sl<CustomerImageStateManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditCustomerCubit>(
    () => EditCustomerCubit(
      customerDataBuilder: sl<ICustomerDataBuilder>(),
      customerFormManager: sl<CustomerFormManager>(),
      customerDataManager: sl<CustomerDataManager>(),
      customerImageStateManager: sl<CustomerImageStateManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
