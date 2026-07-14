// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_referral_get_it_di.dart';
import 'register_referral_form_fields_get_it_di.dart';

import 'register_referral_get_it_di_fire_store_data_source.dart';

import 'package:referral/referral.dart';
import 'package:referral/constants/referral_di_keys.dart';

import 'package:referral/applications/data/builders/i_builder/i_referral_data_builder.dart';
import 'package:referral/applications/data/builders/referral_data_builder.dart';

import 'package:referral/applications/managers/referral_data_manager.dart';
import 'package:referral/applications/managers/referral_form_manager.dart';

import 'package:referral/domain/usecases/save_referral.dart';
import 'package:referral/domain/usecases/update_referral.dart';
import 'package:referral/domain/usecases/delete_referral.dart';

import 'package:referral/domain/usecases/get_stream_all_referrals.dart';

import 'package:referral/view_models/referral_list_cubit/referral_list_cubit.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';
import 'package:referral/view_models/edit_referral_cubit/edit_referral_cubit.dart';
import 'package:referral/view_models/referral_delete_cubit/referral_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:referral/config/dependency_injection/register_referral_reward_form_fields_get_it_di.dart';
import 'package:referral/config/dependency_injection/register_referral_form_fields_get_it_di.dart';

void registerReferralGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Referral Dependency Injection ----------------

  // 🗄 Data Sources

  registerReferralGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveReferral>(() => SaveReferral(sl()));
  sl.registerLazySingleton<UpdateReferral>(() => UpdateReferral(sl()));
  sl.registerLazySingleton<DeleteReferral>(() => DeleteReferral(sl()));

  sl.registerLazySingleton<GetStreamAllReferrals>(
      () => GetStreamAllReferrals(sl()));

  // 🎯 Form Fields & Manager register
  registerReferralRewardFormFieldsGetItDI();
  registerReferralFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ReferralDataManager>(
    () => ReferralDataManager(
      saveReferral: sl<SaveReferral>(),
      updateReferral: sl<UpdateReferral>(),
      deleteReferral: sl<DeleteReferral>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IReferralDataBuilder>(() => ReferralDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeReferralGetItDI();

  // 📡 View Models

  sl.registerFactory<ReferralListCubit>(() =>
      ReferralListCubit(getStreamAllReferrals: sl<GetStreamAllReferrals>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ReferralSelectionCubit>(
      () => ReferralSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ReferralDeleteCubit>(
    () => ReferralDeleteCubit(
      referralFormManager: sl<ReferralFormManager>(),
      referralDataBuilder: sl<IReferralDataBuilder>(),
      referralDataManager: sl<ReferralDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditReferralCubit>(
    () => EditReferralCubit(
      referralDataBuilder: sl<IReferralDataBuilder>(),
      referralFormManager: sl<ReferralFormManager>(),
      referralDataManager: sl<ReferralDataManager>(),
    ),
  );
}
