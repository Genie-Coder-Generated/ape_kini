import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/business_settings_di_keys.dart';
import 'package:shop/applications/managers/business_settings_form_manager.dart';

import 'package:shop/applications/managers/contact_visibility_form_manager.dart';

void registerBusinessSettingsFormFieldsGetItDI() {
  // 🎯 BusinessSettings Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BusinessSettingsDIKeys.deliveryChargeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BusinessSettingsDIKeys.minimumOrderFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.allowCashOnDeliverySwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.allowOnlinePaymentSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.allowDuePaymentSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.allowSelfPickUpSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.allowHomeDeliverySwitchCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BusinessSettingsDIKeys.currencyFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BusinessSettingsDIKeys.timezoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BusinessSettingsDIKeys.languageFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.autoAcceptOrdersSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.emailNotificationsSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BusinessSettingsDIKeys.smsNotificationsSwitchCubit,
  );

  // 🛠 Managers
  // 📋 BusinessSettings Form Manager
  sl.registerLazySingleton<BusinessSettingsFormManager>(
    () => BusinessSettingsFormManager(
      deliveryChargeFieldCubit: sl<TextFieldCubit>(
          instanceName: BusinessSettingsDIKeys.deliveryChargeFieldCubit),
      minimumOrderFieldCubit: sl<TextFieldCubit>(
          instanceName: BusinessSettingsDIKeys.minimumOrderFieldCubit),
      contactVisibilityFormManager: sl<ContactVisibilityFormManager>(),
      allowCashOnDeliverySwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.allowCashOnDeliverySwitchCubit),
      allowOnlinePaymentSwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.allowOnlinePaymentSwitchCubit),
      allowDuePaymentSwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.allowDuePaymentSwitchCubit),
      allowSelfPickUpSwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.allowSelfPickUpSwitchCubit),
      allowHomeDeliverySwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.allowHomeDeliverySwitchCubit),
      currencyFieldCubit: sl<TextFieldCubit>(
          instanceName: BusinessSettingsDIKeys.currencyFieldCubit),
      timezoneFieldCubit: sl<TextFieldCubit>(
          instanceName: BusinessSettingsDIKeys.timezoneFieldCubit),
      languageFieldCubit: sl<TextFieldCubit>(
          instanceName: BusinessSettingsDIKeys.languageFieldCubit),
      autoAcceptOrdersSwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.autoAcceptOrdersSwitchCubit),
      emailNotificationsSwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.emailNotificationsSwitchCubit),
      smsNotificationsSwitchCubit: sl<SwitchCubit>(
          instanceName: BusinessSettingsDIKeys.smsNotificationsSwitchCubit),
    ),
  );
}
