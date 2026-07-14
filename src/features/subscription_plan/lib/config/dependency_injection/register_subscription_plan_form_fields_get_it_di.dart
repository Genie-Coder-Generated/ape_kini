import 'package:shop/data/enums/seller_type.dart';

import 'package:subscription_plan/data/enums/billing_cycle.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:subscription_plan/constants/subscription_plan_di_keys.dart';
import 'package:subscription_plan/applications/managers/subscription_plan_form_manager.dart';

void registerSubscriptionPlanFormFieldsGetItDI() {
  // 🎯 SubscriptionPlan Form Field Cubits

  sl.registerFactory<MultiEnumOptionCubit<SellerType>>(
    () => MultiEnumOptionCubit<SellerType>(),
    instanceName: SubscriptionPlanDIKeys.forSellersFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionPlanDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionPlanDIKeys.displayNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionPlanDIKeys.descriptionFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionPlanDIKeys.priceFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionPlanDIKeys.currencyFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionPlanDIKeys.durationDaysFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionPlanDIKeys.trialDaysFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<BillingCycle>>(
    () => EnumOptionCubit<BillingCycle>(),
    instanceName: SubscriptionPlanDIKeys.billingCycleFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SubscriptionPlanDIKeys.isActiveSwitchCubit,
  );

  // 🛠 Managers
  // 📋 SubscriptionPlan Form Manager
  sl.registerLazySingleton<SubscriptionPlanFormManager>(
    () => SubscriptionPlanFormManager(
      forSellersFieldCubit: sl<MultiEnumOptionCubit<SellerType>>(
        instanceName: SubscriptionPlanDIKeys.forSellersFieldCubit,
      ),
      nameFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionPlanDIKeys.nameFieldCubit),
      displayNameFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionPlanDIKeys.displayNameFieldCubit),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionPlanDIKeys.descriptionFieldCubit),
      priceFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionPlanDIKeys.priceFieldCubit),
      currencyFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionPlanDIKeys.currencyFieldCubit),
      durationDaysFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionPlanDIKeys.durationDaysFieldCubit),
      trialDaysFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionPlanDIKeys.trialDaysFieldCubit),
      billingCycleFieldCubit: sl<EnumOptionCubit<BillingCycle>>(
        instanceName: SubscriptionPlanDIKeys.billingCycleFieldCubit,
      ),
      isActiveSwitchCubit: sl<SwitchCubit>(
          instanceName: SubscriptionPlanDIKeys.isActiveSwitchCubit),
    ),
  );
}
