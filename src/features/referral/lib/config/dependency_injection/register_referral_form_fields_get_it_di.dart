import 'package:referral/data/enums/referral_status.dart';

import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:referral/constants/referral_di_keys.dart';
import 'package:referral/applications/managers/referral_form_manager.dart';

void registerReferralFormFieldsGetItDI() {
  // 🎯 Referral Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReferralDIKeys.referralCodeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReferralDIKeys.rewardAmountFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ReferralDIKeys.rewardGrantedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ReferralStatus>>(
    () => EnumOptionCubit<ReferralStatus>(),
    instanceName: ReferralDIKeys.statusFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ReferralRewardType>>(
    () => EnumOptionCubit<ReferralRewardType>(),
    instanceName: ReferralDIKeys.rewardTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 Referral Form Manager
  sl.registerLazySingleton<ReferralFormManager>(
    () => ReferralFormManager(
      referralCodeFieldCubit: sl<TextFieldCubit>(
          instanceName: ReferralDIKeys.referralCodeFieldCubit),
      rewardAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: ReferralDIKeys.rewardAmountFieldCubit),
      rewardGrantedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: ReferralDIKeys.rewardGrantedAtFieldCubit),
      statusFieldCubit: sl<EnumOptionCubit<ReferralStatus>>(
        instanceName: ReferralDIKeys.statusFieldCubit,
      ),
      rewardTypeFieldCubit: sl<EnumOptionCubit<ReferralRewardType>>(
        instanceName: ReferralDIKeys.rewardTypeFieldCubit,
      ),
    ),
  );
}
