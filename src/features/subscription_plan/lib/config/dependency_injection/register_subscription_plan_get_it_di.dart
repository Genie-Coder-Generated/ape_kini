// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_subscription_plan_get_it_di.dart';
import 'register_subscription_plan_form_fields_get_it_di.dart';

import 'register_subscription_plan_get_it_di_fire_store_data_source.dart';

import 'package:subscription_plan/subscription_plan.dart';
import 'package:subscription_plan/constants/subscription_plan_di_keys.dart';

import 'package:subscription_plan/applications/data/builders/i_builder/i_subscription_plan_data_builder.dart';
import 'package:subscription_plan/applications/data/builders/subscription_plan_data_builder.dart';

import 'package:subscription_plan/applications/managers/subscription_plan_data_manager.dart';
import 'package:subscription_plan/applications/managers/subscription_plan_form_manager.dart';

import 'package:subscription_plan/domain/usecases/save_subscription_plan.dart';
import 'package:subscription_plan/domain/usecases/update_subscription_plan.dart';
import 'package:subscription_plan/domain/usecases/delete_subscription_plan.dart';

import 'package:subscription_plan/domain/usecases/get_all_subscription_plans.dart';

import 'package:subscription_plan/view_models/subscription_plan_list_cubit/subscription_plan_list_cubit.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';
import 'package:subscription_plan/view_models/edit_subscription_plan_cubit/edit_subscription_plan_cubit.dart';
import 'package:subscription_plan/view_models/subscription_plan_delete_cubit/subscription_plan_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:subscription_plan/config/dependency_injection/register_plan_features_form_fields_get_it_di.dart';
import 'package:subscription_plan/config/dependency_injection/register_subscription_plan_form_fields_get_it_di.dart';

void registerSubscriptionPlanGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- SubscriptionPlan Dependency Injection ----------------

  // 🗄 Data Sources

  registerSubscriptionPlanGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveSubscriptionPlan>(
      () => SaveSubscriptionPlan(sl()));
  sl.registerLazySingleton<UpdateSubscriptionPlan>(
      () => UpdateSubscriptionPlan(sl()));
  sl.registerLazySingleton<DeleteSubscriptionPlan>(
      () => DeleteSubscriptionPlan(sl()));

  sl.registerLazySingleton<GetAllSubscriptionPlans>(
      () => GetAllSubscriptionPlans(sl()));

  // 🎯 Form Fields & Manager register
  registerPlanFeaturesFormFieldsGetItDI();
  registerSubscriptionPlanFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<SubscriptionPlanDataManager>(
    () => SubscriptionPlanDataManager(
      saveSubscriptionPlan: sl<SaveSubscriptionPlan>(),
      updateSubscriptionPlan: sl<UpdateSubscriptionPlan>(),
      deleteSubscriptionPlan: sl<DeleteSubscriptionPlan>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ISubscriptionPlanDataBuilder>(
      () => SubscriptionPlanDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeSubscriptionPlanGetItDI();

  // 📡 View Models

  sl.registerFactory<SubscriptionPlanListCubit>(() => SubscriptionPlanListCubit(
      getAllSubscriptionPlans: sl<GetAllSubscriptionPlans>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<SubscriptionPlanSelectionCubit>(
      () => SubscriptionPlanSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<SubscriptionPlanDeleteCubit>(
    () => SubscriptionPlanDeleteCubit(
      subscriptionPlanFormManager: sl<SubscriptionPlanFormManager>(),
      subscriptionPlanDataBuilder: sl<ISubscriptionPlanDataBuilder>(),
      subscriptionPlanDataManager: sl<SubscriptionPlanDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditSubscriptionPlanCubit>(
    () => EditSubscriptionPlanCubit(
      subscriptionPlanDataBuilder: sl<ISubscriptionPlanDataBuilder>(),
      subscriptionPlanFormManager: sl<SubscriptionPlanFormManager>(),
      subscriptionPlanDataManager: sl<SubscriptionPlanDataManager>(),
    ),
  );
}
