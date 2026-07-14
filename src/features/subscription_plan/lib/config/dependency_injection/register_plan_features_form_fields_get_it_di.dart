import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:subscription_plan/constants/plan_features_di_keys.dart';
import 'package:subscription_plan/applications/managers/plan_features_form_manager.dart';

void registerPlanFeaturesFormFieldsGetItDI() {
  // 🎯 PlanFeatures Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PlanFeaturesDIKeys.maxProductsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PlanFeaturesDIKeys.maxStaffFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PlanFeaturesDIKeys.maxOrdersFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PlanFeaturesDIKeys.storageGBFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: PlanFeaturesDIKeys.analyticsEnabledSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: PlanFeaturesDIKeys.prioritySupportSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: PlanFeaturesDIKeys.customDomainSwitchCubit,
  );

  // 🛠 Managers
  // 📋 PlanFeatures Form Manager
  sl.registerLazySingleton<PlanFeaturesFormManager>(
    () => PlanFeaturesFormManager(
      maxProductsFieldCubit: sl<TextFieldCubit>(
          instanceName: PlanFeaturesDIKeys.maxProductsFieldCubit),
      maxStaffFieldCubit: sl<TextFieldCubit>(
          instanceName: PlanFeaturesDIKeys.maxStaffFieldCubit),
      maxOrdersFieldCubit: sl<TextFieldCubit>(
          instanceName: PlanFeaturesDIKeys.maxOrdersFieldCubit),
      storageGBFieldCubit: sl<TextFieldCubit>(
          instanceName: PlanFeaturesDIKeys.storageGBFieldCubit),
      analyticsEnabledSwitchCubit: sl<SwitchCubit>(
          instanceName: PlanFeaturesDIKeys.analyticsEnabledSwitchCubit),
      prioritySupportSwitchCubit: sl<SwitchCubit>(
          instanceName: PlanFeaturesDIKeys.prioritySupportSwitchCubit),
      customDomainSwitchCubit: sl<SwitchCubit>(
          instanceName: PlanFeaturesDIKeys.customDomainSwitchCubit),
    ),
  );
}
