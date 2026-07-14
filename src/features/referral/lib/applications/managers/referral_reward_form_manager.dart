import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:referral/domain/entities/referral_reward_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ReferralRewardFormManager {
  ReferralRewardFormManager({
    required this.couponCodeFieldCubit,
    required this.amountFieldCubit,
    required this.expiryDateFieldCubit,
    required this.rewardTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit couponCodeFieldCubit;

  final TextFieldCubit amountFieldCubit;

  final DateTimeCubit expiryDateFieldCubit;

  final EnumOptionCubit<ReferralRewardType> rewardTypeFieldCubit;

  // ------- Getters -------

  TextFieldCubit get couponCodeCubit => couponCodeFieldCubit;

  TextFieldCubit get amountCubit => amountFieldCubit;

  DateTimeCubit get expiryDateCubit => expiryDateFieldCubit;

  EnumOptionCubit<ReferralRewardType> get rewardTypeCubit =>
      rewardTypeFieldCubit;

  // ------- Value getters -------

  String? get couponCode => couponCodeFieldCubit.state.value;

  double? get amount => amountFieldCubit.state.value?.toDouble();

  DateTime? get expiryDate => expiryDateFieldCubit.state.value;

  ReferralRewardType? get rewardType =>
      rewardTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    couponCodeFieldCubit.clear();

    amountFieldCubit.clear();

    expiryDateFieldCubit.clear();

    rewardTypeFieldCubit.unSelectOption();

    debugPrint('ReferralRewardFormManager | clear |'
        '\n couponCode: ${couponCodeFieldCubit.state.value}'
        '\n amount: ${amountFieldCubit.state.value}'
        '\n expiryDate: ${expiryDateFieldCubit.state.value}'
        '\n rewardType: ${rewardTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ReferralRewardEntity from form -------
  ReferralRewardEntity? getReferralRewardEntity({
    String? referralId,
  }) {
    // Validation is only required if creating a new referral
    final bool isCreating = referralId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ReferralRewardEntity(
      couponCode: couponCode,
      amount: amount,
      expiryDate: expiryDate,
      rewardType: rewardType,
    );
  }
}
