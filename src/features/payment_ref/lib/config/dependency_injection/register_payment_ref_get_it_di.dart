// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_payment_ref_get_it_di.dart';
import 'register_payment_ref_form_fields_get_it_di.dart';

import 'register_payment_ref_get_it_di_fire_store_data_source.dart';

import 'package:payment_ref/payment_ref.dart';
import 'package:payment_ref/constants/payment_ref_di_keys.dart';

import 'package:payment_ref/applications/data/builders/i_builder/i_payment_ref_data_builder.dart';
import 'package:payment_ref/applications/data/builders/payment_ref_data_builder.dart';

import 'package:payment_ref/applications/managers/payment_ref_data_manager.dart';
import 'package:payment_ref/applications/managers/payment_ref_form_manager.dart';

import 'package:payment_ref/domain/usecases/save_payment_ref.dart';
import 'package:payment_ref/domain/usecases/update_payment_ref.dart';
import 'package:payment_ref/domain/usecases/delete_payment_ref.dart';

import 'package:payment_ref/domain/usecases/get_stream_all_payment_refs.dart';

import 'package:payment_ref/view_models/payment_ref_list_cubit/payment_ref_list_cubit.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';
import 'package:payment_ref/view_models/edit_payment_ref_cubit/edit_payment_ref_cubit.dart';
import 'package:payment_ref/view_models/payment_ref_delete_cubit/payment_ref_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:payment_ref/config/dependency_injection/register_payment_ref_form_fields_get_it_di.dart';

void registerPaymentRefGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- PaymentRef Dependency Injection ----------------

  // 🗄 Data Sources

  registerPaymentRefGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SavePaymentRef>(() => SavePaymentRef(sl()));
  sl.registerLazySingleton<UpdatePaymentRef>(() => UpdatePaymentRef(sl()));
  sl.registerLazySingleton<DeletePaymentRef>(() => DeletePaymentRef(sl()));

  sl.registerLazySingleton<GetStreamAllPaymentRefs>(
      () => GetStreamAllPaymentRefs(sl()));

  // 🎯 Form Fields & Manager register
  registerPaymentRefFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<PaymentRefDataManager>(
    () => PaymentRefDataManager(
      savePaymentRef: sl<SavePaymentRef>(),
      updatePaymentRef: sl<UpdatePaymentRef>(),
      deletePaymentRef: sl<DeletePaymentRef>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IPaymentRefDataBuilder>(
      () => PaymentRefDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakePaymentRefGetItDI();

  // 📡 View Models

  sl.registerFactory<PaymentRefListCubit>(() => PaymentRefListCubit(
      shopSelectionCubit: sl(),
      getStreamAllPaymentRefs: sl<GetStreamAllPaymentRefs>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<PaymentRefSelectionCubit>(
      () => PaymentRefSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<PaymentRefDeleteCubit>(
    () => PaymentRefDeleteCubit(
      paymentRefFormManager: sl<PaymentRefFormManager>(),
      paymentRefDataBuilder: sl<IPaymentRefDataBuilder>(),
      paymentRefDataManager: sl<PaymentRefDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditPaymentRefCubit>(
    () => EditPaymentRefCubit(
      paymentRefDataBuilder: sl<IPaymentRefDataBuilder>(),
      paymentRefFormManager: sl<PaymentRefFormManager>(),
      paymentRefDataManager: sl<PaymentRefDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
