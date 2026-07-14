import 'package:subscription/data/enums/subscription_source.dart';

import 'package:subscription/data/enums/subscription_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:subscription/constants/current_subscription_di_keys.dart';
import 'package:subscription/applications/managers/current_subscription_form_manager.dart';

void registerCurrentSubscriptionFormFieldsGetItDI() {
  // 🎯 CurrentSubscription Form Field Cubits

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: CurrentSubscriptionDIKeys.startAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: CurrentSubscriptionDIKeys.endAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: CurrentSubscriptionDIKeys.graceEndAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<SubscriptionSource>>(
    () => EnumOptionCubit<SubscriptionSource>(),
    instanceName: CurrentSubscriptionDIKeys.subscriptionSourceFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<SubscriptionStatus>>(
    () => EnumOptionCubit<SubscriptionStatus>(),
    instanceName: CurrentSubscriptionDIKeys.subscriptionStatusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CurrentSubscriptionDIKeys.planIdFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CurrentSubscriptionDIKeys.planNameFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: CurrentSubscriptionDIKeys.autoRenewSwitchCubit,
  );

  // 🛠 Managers
  // 📋 CurrentSubscription Form Manager
  sl.registerLazySingleton<CurrentSubscriptionFormManager>(
    () => CurrentSubscriptionFormManager(
      startAtFieldCubit: sl<DateTimeCubit>(
          instanceName: CurrentSubscriptionDIKeys.startAtFieldCubit),
      endAtFieldCubit: sl<DateTimeCubit>(
          instanceName: CurrentSubscriptionDIKeys.endAtFieldCubit),
      graceEndAtFieldCubit: sl<DateTimeCubit>(
          instanceName: CurrentSubscriptionDIKeys.graceEndAtFieldCubit),
      subscriptionSourceFieldCubit: sl<EnumOptionCubit<SubscriptionSource>>(
        instanceName: CurrentSubscriptionDIKeys.subscriptionSourceFieldCubit,
      ),
      subscriptionStatusFieldCubit: sl<EnumOptionCubit<SubscriptionStatus>>(
        instanceName: CurrentSubscriptionDIKeys.subscriptionStatusFieldCubit,
      ),
      planIdFieldCubit: sl<TextFieldCubit>(
          instanceName: CurrentSubscriptionDIKeys.planIdFieldCubit),
      planNameFieldCubit: sl<TextFieldCubit>(
          instanceName: CurrentSubscriptionDIKeys.planNameFieldCubit),
      autoRenewSwitchCubit: sl<SwitchCubit>(
          instanceName: CurrentSubscriptionDIKeys.autoRenewSwitchCubit),
    ),
  );
}
