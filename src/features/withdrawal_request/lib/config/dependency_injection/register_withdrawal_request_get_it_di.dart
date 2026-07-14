// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_withdrawal_request_get_it_di.dart';
import 'register_withdrawal_request_form_fields_get_it_di.dart';

import 'register_withdrawal_request_get_it_di_fire_store_data_source.dart';

import 'package:withdrawal_request/withdrawal_request.dart';
import 'package:withdrawal_request/constants/withdrawal_request_di_keys.dart';

import 'package:withdrawal_request/applications/data/builders/i_builder/i_withdrawal_request_data_builder.dart';
import 'package:withdrawal_request/applications/data/builders/withdrawal_request_data_builder.dart';

import 'package:withdrawal_request/applications/managers/withdrawal_request_data_manager.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_request_form_manager.dart';

import 'package:withdrawal_request/domain/usecases/save_withdrawal_request.dart';
import 'package:withdrawal_request/domain/usecases/update_withdrawal_request.dart';
import 'package:withdrawal_request/domain/usecases/delete_withdrawal_request.dart';

import 'package:withdrawal_request/domain/usecases/get_stream_all_withdrawal_requests.dart';

import 'package:withdrawal_request/view_models/withdrawal_request_list_cubit/withdrawal_request_list_cubit.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';
import 'package:withdrawal_request/view_models/edit_withdrawal_request_cubit/edit_withdrawal_request_cubit.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_delete_cubit/withdrawal_request_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:withdrawal_request/config/dependency_injection/register_withdrawal_account_form_fields_get_it_di.dart';
import 'package:withdrawal_request/config/dependency_injection/register_withdrawal_request_form_fields_get_it_di.dart';

void registerWithdrawalRequestGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- WithdrawalRequest Dependency Injection ----------------

  // 🗄 Data Sources

  registerWithdrawalRequestGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveWithdrawalRequest>(
      () => SaveWithdrawalRequest(sl()));
  sl.registerLazySingleton<UpdateWithdrawalRequest>(
      () => UpdateWithdrawalRequest(sl()));
  sl.registerLazySingleton<DeleteWithdrawalRequest>(
      () => DeleteWithdrawalRequest(sl()));

  sl.registerLazySingleton<GetStreamAllWithdrawalRequests>(
      () => GetStreamAllWithdrawalRequests(sl()));

  // 🎯 Form Fields & Manager register
  registerWithdrawalAccountFormFieldsGetItDI();
  registerWithdrawalRequestFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<WithdrawalRequestDataManager>(
    () => WithdrawalRequestDataManager(
      saveWithdrawalRequest: sl<SaveWithdrawalRequest>(),
      updateWithdrawalRequest: sl<UpdateWithdrawalRequest>(),
      deleteWithdrawalRequest: sl<DeleteWithdrawalRequest>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IWithdrawalRequestDataBuilder>(
      () => WithdrawalRequestDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeWithdrawalRequestGetItDI();

  // 📡 View Models

  sl.registerFactory<WithdrawalRequestListCubit>(() =>
      WithdrawalRequestListCubit(
          getStreamAllWithdrawalRequests:
              sl<GetStreamAllWithdrawalRequests>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<WithdrawalRequestSelectionCubit>(
      () => WithdrawalRequestSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<WithdrawalRequestDeleteCubit>(
    () => WithdrawalRequestDeleteCubit(
      withdrawalRequestFormManager: sl<WithdrawalRequestFormManager>(),
      withdrawalRequestDataBuilder: sl<IWithdrawalRequestDataBuilder>(),
      withdrawalRequestDataManager: sl<WithdrawalRequestDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditWithdrawalRequestCubit>(
    () => EditWithdrawalRequestCubit(
      withdrawalRequestDataBuilder: sl<IWithdrawalRequestDataBuilder>(),
      withdrawalRequestFormManager: sl<WithdrawalRequestFormManager>(),
      withdrawalRequestDataManager: sl<WithdrawalRequestDataManager>(),
    ),
  );
}
