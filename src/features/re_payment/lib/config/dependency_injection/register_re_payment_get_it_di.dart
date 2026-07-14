// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_re_payment_get_it_di.dart';
import 'register_re_payment_form_fields_get_it_di.dart';

import 'register_re_payment_get_it_di_fire_store_data_source.dart';

import 'package:re_payment/re_payment.dart';
import 'package:re_payment/constants/re_payment_di_keys.dart';

import 'package:re_payment/applications/data/builders/i_builder/i_re_payment_data_builder.dart';
import 'package:re_payment/applications/data/builders/re_payment_data_builder.dart';

import 'package:re_payment/applications/managers/re_payment_data_manager.dart';
import 'package:re_payment/applications/managers/re_payment_form_manager.dart';

import 'package:re_payment/domain/usecases/save_re_payment.dart';
import 'package:re_payment/domain/usecases/update_re_payment.dart';
import 'package:re_payment/domain/usecases/delete_re_payment.dart';

import 'package:re_payment/domain/usecases/get_stream_all_re_payments.dart';

import 'package:re_payment/view_models/re_payment_list_cubit/re_payment_list_cubit.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';
import 'package:re_payment/view_models/edit_re_payment_cubit/edit_re_payment_cubit.dart';
import 'package:re_payment/view_models/re_payment_delete_cubit/re_payment_delete_cubit.dart';

import 'package:re_payment/domain/usecases/upload_re_payment_image.dart';
import 'package:re_payment/domain/usecases/delete_re_payment_image.dart';
import 'package:re_payment/applications/managers/re_payment_image_manager.dart';
import 'package:re_payment/applications/managers/re_payment_image_state_manager.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_image_repository.dart';

import 'package:re_payment/data/data_sources/fire_storage_data_sources/i_data_sources/i_re_payment_image_service.dart';
import 'package:re_payment/data/data_sources/fire_storage_data_sources/re_payment_image_service_fire_storage_data_source_impl.dart';
import 'package:re_payment/domain/repositories/re_payment_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:re_payment/config/dependency_injection/register_re_payment_form_fields_get_it_di.dart';

void registerRePaymentGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- RePayment Dependency Injection ----------------

  // 🗄 Data Sources

  registerRePaymentGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveRePayment>(() => SaveRePayment(sl()));
  sl.registerLazySingleton<UpdateRePayment>(() => UpdateRePayment(sl()));
  sl.registerLazySingleton<DeleteRePayment>(() => DeleteRePayment(sl()));

  sl.registerLazySingleton<GetStreamAllRePayments>(
      () => GetStreamAllRePayments(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadRePaymentImage>(
      () => UploadRePaymentImage(sl()));
  sl.registerLazySingleton<DeleteRePaymentImage>(
      () => DeleteRePaymentImage(sl()));

  // 🎯 Form Fields & Manager register
  registerRePaymentFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<RePaymentDataManager>(
    () => RePaymentDataManager(
      saveRePayment: sl<SaveRePayment>(),
      updateRePayment: sl<UpdateRePayment>(),
      deleteRePayment: sl<DeleteRePayment>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<RePaymentImageManager>(
    () => RePaymentImageManager(
      uploadRePaymentImage: sl<UploadRePaymentImage>(),
      deleteRePaymentImage: sl<DeleteRePaymentImage>(),
    ),
  );

  sl.registerFactory<RePaymentImageStateManager>(
    () => RePaymentImageStateManager(
      rePaymentDataBuilder: sl<IRePaymentDataBuilder>(),
      rePaymentImageManager: sl<RePaymentImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IRePaymentDataBuilder>(() => RePaymentDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeRePaymentGetItDI();

  // 📡 View Models

  sl.registerFactory<RePaymentListCubit>(() => RePaymentListCubit(
      shopSelectionCubit: sl(),
      customerSelectionCubit: sl(),
      getStreamAllRePayments: sl<GetStreamAllRePayments>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<RePaymentSelectionCubit>(
      () => RePaymentSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<RePaymentDeleteCubit>(
    () => RePaymentDeleteCubit(
      rePaymentFormManager: sl<RePaymentFormManager>(),
      rePaymentDataBuilder: sl<IRePaymentDataBuilder>(),
      rePaymentDataManager: sl<RePaymentDataManager>(),
      rePaymentImageStateManager: sl<RePaymentImageStateManager>(),
      shopSelectionCubit: sl(),
      customerSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditRePaymentCubit>(
    () => EditRePaymentCubit(
      rePaymentDataBuilder: sl<IRePaymentDataBuilder>(),
      rePaymentFormManager: sl<RePaymentFormManager>(),
      rePaymentDataManager: sl<RePaymentDataManager>(),
      rePaymentImageStateManager: sl<RePaymentImageStateManager>(),
      shopSelectionCubit: sl(),
      customerSelectionCubit: sl(),
      receivedBySelectionCubit: sl(),
    ),
  );
}
