// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_payment_get_it_di.dart';
import 'register_payment_form_fields_get_it_di.dart';

import 'register_payment_get_it_di_fire_store_data_source.dart';

import 'package:payment/payment.dart';
import 'package:payment/constants/payment_di_keys.dart';

import 'package:payment/applications/data/builders/i_builder/i_payment_data_builder.dart';
import 'package:payment/applications/data/builders/payment_data_builder.dart';

import 'package:payment/applications/managers/payment_data_manager.dart';
import 'package:payment/applications/managers/payment_form_manager.dart';

import 'package:payment/domain/usecases/save_payment.dart';
import 'package:payment/domain/usecases/update_payment.dart';
import 'package:payment/domain/usecases/delete_payment.dart';

import 'package:payment/domain/usecases/get_stream_all_payments.dart';

import 'package:payment/view_models/payment_list_cubit/payment_list_cubit.dart';
import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';
import 'package:payment/view_models/edit_payment_cubit/edit_payment_cubit.dart';
import 'package:payment/view_models/payment_delete_cubit/payment_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:payment/config/dependency_injection/register_payment_form_fields_get_it_di.dart';

void registerPaymentGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Payment Dependency Injection ----------------

  // 🗄 Data Sources

  registerPaymentGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SavePayment>(() => SavePayment(sl()));
  sl.registerLazySingleton<UpdatePayment>(() => UpdatePayment(sl()));
  sl.registerLazySingleton<DeletePayment>(() => DeletePayment(sl()));

  sl.registerLazySingleton<GetStreamAllPayments>(
      () => GetStreamAllPayments(sl()));

  // 🎯 Form Fields & Manager register
  registerPaymentFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<PaymentDataManager>(
    () => PaymentDataManager(
      savePayment: sl<SavePayment>(),
      updatePayment: sl<UpdatePayment>(),
      deletePayment: sl<DeletePayment>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IPaymentDataBuilder>(() => PaymentDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakePaymentGetItDI();

  // 📡 View Models

  sl.registerFactory<PaymentListCubit>(
      () => PaymentListCubit(getStreamAllPayments: sl<GetStreamAllPayments>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<PaymentSelectionCubit>(
      () => PaymentSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<PaymentDeleteCubit>(
    () => PaymentDeleteCubit(
      paymentFormManager: sl<PaymentFormManager>(),
      paymentDataBuilder: sl<IPaymentDataBuilder>(),
      paymentDataManager: sl<PaymentDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditPaymentCubit>(
    () => EditPaymentCubit(
      paymentDataBuilder: sl<IPaymentDataBuilder>(),
      paymentFormManager: sl<PaymentFormManager>(),
      paymentDataManager: sl<PaymentDataManager>(),
    ),
  );
}
