// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_subscription_get_it_di.dart';
import 'register_subscription_form_fields_get_it_di.dart';

import 'register_subscription_get_it_di_fire_store_data_source.dart';

import 'package:subscription/subscription.dart';
import 'package:subscription/constants/subscription_di_keys.dart';

import 'package:subscription/applications/data/builders/i_builder/i_subscription_data_builder.dart';
import 'package:subscription/applications/data/builders/subscription_data_builder.dart';

import 'package:subscription/applications/managers/subscription_data_manager.dart';
import 'package:subscription/applications/managers/subscription_form_manager.dart';

import 'package:subscription/domain/usecases/save_subscription.dart';
import 'package:subscription/domain/usecases/update_subscription.dart';
import 'package:subscription/domain/usecases/delete_subscription.dart';

import 'package:subscription/domain/usecases/get_all_subscriptions.dart';

import 'package:subscription/view_models/subscription_list_cubit/subscription_list_cubit.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';
import 'package:subscription/view_models/edit_subscription_cubit/edit_subscription_cubit.dart';
import 'package:subscription/view_models/subscription_delete_cubit/subscription_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:subscription/config/dependency_injection/register_access_control_form_fields_get_it_di.dart';
import 'package:subscription/config/dependency_injection/register_current_subscription_form_fields_get_it_di.dart';
import 'package:subscription/config/dependency_injection/register_subscription_form_fields_get_it_di.dart';

void registerSubscriptionGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Subscription Dependency Injection ----------------

  // 🗄 Data Sources

  registerSubscriptionGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveSubscription>(() => SaveSubscription(sl()));
  sl.registerLazySingleton<UpdateSubscription>(() => UpdateSubscription(sl()));
  sl.registerLazySingleton<DeleteSubscription>(() => DeleteSubscription(sl()));

  sl.registerLazySingleton<GetAllSubscriptions>(
      () => GetAllSubscriptions(sl()));

  // 🎯 Form Fields & Manager register
  registerAccessControlFormFieldsGetItDI();
  registerCurrentSubscriptionFormFieldsGetItDI();
  registerSubscriptionFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<SubscriptionDataManager>(
    () => SubscriptionDataManager(
      saveSubscription: sl<SaveSubscription>(),
      updateSubscription: sl<UpdateSubscription>(),
      deleteSubscription: sl<DeleteSubscription>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ISubscriptionDataBuilder>(
      () => SubscriptionDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeSubscriptionGetItDI();

  // 📡 View Models

  sl.registerFactory<SubscriptionListCubit>(() => SubscriptionListCubit(
      shopSelectionCubit: sl(),
      getAllSubscriptions: sl<GetAllSubscriptions>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<SubscriptionSelectionCubit>(
      () => SubscriptionSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<SubscriptionDeleteCubit>(
    () => SubscriptionDeleteCubit(
      subscriptionFormManager: sl<SubscriptionFormManager>(),
      subscriptionDataBuilder: sl<ISubscriptionDataBuilder>(),
      subscriptionDataManager: sl<SubscriptionDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditSubscriptionCubit>(
    () => EditSubscriptionCubit(
      subscriptionDataBuilder: sl<ISubscriptionDataBuilder>(),
      subscriptionFormManager: sl<SubscriptionFormManager>(),
      subscriptionDataManager: sl<SubscriptionDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
