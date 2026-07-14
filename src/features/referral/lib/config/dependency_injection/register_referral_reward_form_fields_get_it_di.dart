import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:referral/constants/referral_reward_di_keys.dart';
import 'package:referral/applications/managers/referral_reward_form_manager.dart';

void registerReferralRewardFormFieldsGetItDI() {
  // 🎯 ReferralReward Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReferralRewardDIKeys.couponCodeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReferralRewardDIKeys.amountFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ReferralRewardDIKeys.expiryDateFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ReferralRewardType>>(
    () => EnumOptionCubit<ReferralRewardType>(),
    instanceName: ReferralRewardDIKeys.rewardTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 ReferralReward Form Manager
  sl.registerLazySingleton<ReferralRewardFormManager>(
    () => ReferralRewardFormManager(
      couponCodeFieldCubit: sl<TextFieldCubit>(
          instanceName: ReferralRewardDIKeys.couponCodeFieldCubit),
      amountFieldCubit: sl<TextFieldCubit>(
          instanceName: ReferralRewardDIKeys.amountFieldCubit),
      expiryDateFieldCubit: sl<DateTimeCubit>(
          instanceName: ReferralRewardDIKeys.expiryDateFieldCubit),
      rewardTypeFieldCubit: sl<EnumOptionCubit<ReferralRewardType>>(
        instanceName: ReferralRewardDIKeys.rewardTypeFieldCubit,
      ),
    ),
  );
}
