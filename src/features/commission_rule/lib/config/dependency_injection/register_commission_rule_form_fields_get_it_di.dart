import 'package:commission_rule/data/enums/commission_applies_to.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:commission_rule/constants/commission_rule_di_keys.dart';
import 'package:commission_rule/applications/managers/commission_rule_form_manager.dart';

void registerCommissionRuleFormFieldsGetItDI() {
  // 🎯 CommissionRule Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CommissionRuleDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CommissionRuleDIKeys.descriptionFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: CommissionRuleDIKeys.commissionPercentFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CommissionRuleDIKeys.minAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CommissionRuleDIKeys.maxAmountFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: CommissionRuleDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<CommissionAppliesTo>>(
    () => EnumOptionCubit<CommissionAppliesTo>(),
    instanceName: CommissionRuleDIKeys.appliesToFieldCubit,
  );

  // 🛠 Managers
  // 📋 CommissionRule Form Manager
  sl.registerLazySingleton<CommissionRuleFormManager>(
    () => CommissionRuleFormManager(
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: CommissionRuleDIKeys.nameFieldCubit),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: CommissionRuleDIKeys.descriptionFieldCubit),
      commissionPercentFieldCubit: sl<TextFieldCubit>(
          instanceName: CommissionRuleDIKeys.commissionPercentFieldCubit),
      minAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: CommissionRuleDIKeys.minAmountFieldCubit),
      maxAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: CommissionRuleDIKeys.maxAmountFieldCubit),
      isActiveSwitchCubit: sl<SwitchCubit>(
          instanceName: CommissionRuleDIKeys.isActiveSwitchCubit),
      appliesToFieldCubit: sl<EnumOptionCubit<CommissionAppliesTo>>(
        instanceName: CommissionRuleDIKeys.appliesToFieldCubit,
      ),
    ),
  );
}
