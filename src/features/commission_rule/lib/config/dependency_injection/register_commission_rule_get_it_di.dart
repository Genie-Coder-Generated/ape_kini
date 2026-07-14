// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_commission_rule_get_it_di.dart';
import 'register_commission_rule_form_fields_get_it_di.dart';

import 'register_commission_rule_get_it_di_fire_store_data_source.dart';

import 'package:commission_rule/commission_rule.dart';
import 'package:commission_rule/constants/commission_rule_di_keys.dart';

import 'package:commission_rule/applications/data/builders/i_builder/i_commission_rule_data_builder.dart';
import 'package:commission_rule/applications/data/builders/commission_rule_data_builder.dart';

import 'package:commission_rule/applications/managers/commission_rule_data_manager.dart';
import 'package:commission_rule/applications/managers/commission_rule_form_manager.dart';

import 'package:commission_rule/domain/usecases/save_commission_rule.dart';
import 'package:commission_rule/domain/usecases/update_commission_rule.dart';
import 'package:commission_rule/domain/usecases/delete_commission_rule.dart';

import 'package:commission_rule/domain/usecases/get_stream_all_commission_rules.dart';

import 'package:commission_rule/view_models/commission_rule_list_cubit/commission_rule_list_cubit.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';
import 'package:commission_rule/view_models/edit_commission_rule_cubit/edit_commission_rule_cubit.dart';
import 'package:commission_rule/view_models/commission_rule_delete_cubit/commission_rule_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:commission_rule/config/dependency_injection/register_commission_condition_form_fields_get_it_di.dart';
import 'package:commission_rule/config/dependency_injection/register_commission_rule_form_fields_get_it_di.dart';

void registerCommissionRuleGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- CommissionRule Dependency Injection ----------------

  // 🗄 Data Sources

  registerCommissionRuleGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveCommissionRule>(() => SaveCommissionRule(sl()));
  sl.registerLazySingleton<UpdateCommissionRule>(
      () => UpdateCommissionRule(sl()));
  sl.registerLazySingleton<DeleteCommissionRule>(
      () => DeleteCommissionRule(sl()));

  sl.registerLazySingleton<GetStreamAllCommissionRules>(
      () => GetStreamAllCommissionRules(sl()));

  // 🎯 Form Fields & Manager register
  registerCommissionConditionFormFieldsGetItDI();
  registerCommissionRuleFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<CommissionRuleDataManager>(
    () => CommissionRuleDataManager(
      saveCommissionRule: sl<SaveCommissionRule>(),
      updateCommissionRule: sl<UpdateCommissionRule>(),
      deleteCommissionRule: sl<DeleteCommissionRule>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ICommissionRuleDataBuilder>(
      () => CommissionRuleDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeCommissionRuleGetItDI();

  // 📡 View Models

  sl.registerFactory<CommissionRuleListCubit>(() => CommissionRuleListCubit(
      getStreamAllCommissionRules: sl<GetStreamAllCommissionRules>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<CommissionRuleSelectionCubit>(
      () => CommissionRuleSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<CommissionRuleDeleteCubit>(
    () => CommissionRuleDeleteCubit(
      commissionRuleFormManager: sl<CommissionRuleFormManager>(),
      commissionRuleDataBuilder: sl<ICommissionRuleDataBuilder>(),
      commissionRuleDataManager: sl<CommissionRuleDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditCommissionRuleCubit>(
    () => EditCommissionRuleCubit(
      commissionRuleDataBuilder: sl<ICommissionRuleDataBuilder>(),
      commissionRuleFormManager: sl<CommissionRuleFormManager>(),
      commissionRuleDataManager: sl<CommissionRuleDataManager>(),
    ),
  );
}
