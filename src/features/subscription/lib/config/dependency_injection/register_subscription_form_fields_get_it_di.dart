import 'package:subscription/data/enums/subscription_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:subscription/data/enums/subscription_source.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:subscription/constants/subscription_di_keys.dart';
import 'package:subscription/applications/managers/subscription_form_manager.dart';

void registerSubscriptionFormFieldsGetItDI() {
  // 🎯 Subscription Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionDIKeys.planNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionDIKeys.currencyFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SubscriptionDIKeys.amountPaidFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SubscriptionDIKeys.autoRenewSwitchCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SubscriptionDIKeys.startAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SubscriptionDIKeys.endAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SubscriptionDIKeys.graceEndAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SubscriptionDIKeys.cancelledAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<SubscriptionStatus>>(
    () => EnumOptionCubit<SubscriptionStatus>(),
    instanceName: SubscriptionDIKeys.subscriptionStatusFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<LockReason>>(
    () => EnumOptionCubit<LockReason>(),
    instanceName: SubscriptionDIKeys.lockReasonFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<SubscriptionSource>>(
    () => EnumOptionCubit<SubscriptionSource>(),
    instanceName: SubscriptionDIKeys.subscriptionSourceFieldCubit,
  );

  // 🛠 Managers
  // 📋 Subscription Form Manager
  sl.registerLazySingleton<SubscriptionFormManager>(
    () => SubscriptionFormManager(
      planNameFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionDIKeys.planNameFieldCubit),
      currencyFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionDIKeys.currencyFieldCubit),
      amountPaidFieldCubit: sl<TextFieldCubit>(
          instanceName: SubscriptionDIKeys.amountPaidFieldCubit),
      autoRenewSwitchCubit: sl<SwitchCubit>(
          instanceName: SubscriptionDIKeys.autoRenewSwitchCubit),
      startAtFieldCubit:
          sl<DateTimeCubit>(instanceName: SubscriptionDIKeys.startAtFieldCubit),
      endAtFieldCubit:
          sl<DateTimeCubit>(instanceName: SubscriptionDIKeys.endAtFieldCubit),
      graceEndAtFieldCubit: sl<DateTimeCubit>(
          instanceName: SubscriptionDIKeys.graceEndAtFieldCubit),
      cancelledAtFieldCubit: sl<DateTimeCubit>(
          instanceName: SubscriptionDIKeys.cancelledAtFieldCubit),
      subscriptionStatusFieldCubit: sl<EnumOptionCubit<SubscriptionStatus>>(
        instanceName: SubscriptionDIKeys.subscriptionStatusFieldCubit,
      ),
      lockReasonFieldCubit: sl<EnumOptionCubit<LockReason>>(
        instanceName: SubscriptionDIKeys.lockReasonFieldCubit,
      ),
      subscriptionSourceFieldCubit: sl<EnumOptionCubit<SubscriptionSource>>(
        instanceName: SubscriptionDIKeys.subscriptionSourceFieldCubit,
      ),
    ),
  );
}
