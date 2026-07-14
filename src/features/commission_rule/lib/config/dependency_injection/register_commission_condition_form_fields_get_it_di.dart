import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:commission_rule/constants/commission_condition_di_keys.dart';
import 'package:commission_rule/applications/managers/commission_condition_form_manager.dart';

void registerCommissionConditionFormFieldsGetItDI() {
  // 🎯 CommissionCondition Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CommissionConditionDIKeys.minOrderAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CommissionConditionDIKeys.maxOrderAmountFieldCubit,
  );

  // 🛠 Managers
  // 📋 CommissionCondition Form Manager
  sl.registerLazySingleton<CommissionConditionFormManager>(
    () => CommissionConditionFormManager(
      minOrderAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: CommissionConditionDIKeys.minOrderAmountFieldCubit),
      maxOrderAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: CommissionConditionDIKeys.maxOrderAmountFieldCubit),
    ),
  );
}
