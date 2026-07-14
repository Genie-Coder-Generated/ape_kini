import 'package:referral/data/enums/referral_status.dart';

import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:referral/domain/entities/referral_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class ReferralFormManager {
  ReferralFormManager({
    required this.referralCodeFieldCubit,
    required this.rewardAmountFieldCubit,
    required this.rewardGrantedAtFieldCubit,
    required this.statusFieldCubit,
    required this.rewardTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit referralCodeFieldCubit;

  final TextFieldCubit rewardAmountFieldCubit;

  final DateTimeCubit rewardGrantedAtFieldCubit;

  final EnumOptionCubit<ReferralStatus> statusFieldCubit;

  final EnumOptionCubit<ReferralRewardType> rewardTypeFieldCubit;

  // ------- Getters -------

  TextFieldCubit get referralCodeCubit => referralCodeFieldCubit;

  TextFieldCubit get rewardAmountCubit => rewardAmountFieldCubit;

  DateTimeCubit get rewardGrantedAtCubit => rewardGrantedAtFieldCubit;

  EnumOptionCubit<ReferralStatus> get statusCubit => statusFieldCubit;

  EnumOptionCubit<ReferralRewardType> get rewardTypeCubit =>
      rewardTypeFieldCubit;

  // ------- Value getters -------

  String? get referralCode => referralCodeFieldCubit.state.value;

  double? get rewardAmount => rewardAmountFieldCubit.state.value?.toDouble();

  DateTime? get rewardGrantedAt => rewardGrantedAtFieldCubit.state.value;

  ReferralStatus? get status => statusFieldCubit.state.selectedOption?.type;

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
    referralCodeFieldCubit.clear();

    rewardAmountFieldCubit.clear();

    rewardGrantedAtFieldCubit.clear();

    statusFieldCubit.unSelectOption();

    rewardTypeFieldCubit.unSelectOption();

    debugPrint('ReferralFormManager | clear |'
        '\n referralCode: ${referralCodeFieldCubit.state.value}'
        '\n rewardAmount: ${rewardAmountFieldCubit.state.value}'
        '\n rewardGrantedAt: ${rewardGrantedAtFieldCubit.state.value}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}'
        '\n rewardType: ${rewardTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ReferralEntity from form -------
  ReferralEntity? getReferralEntity({
    String? referralId,
  }) {
    // Validation is only required if creating a new referral
    final bool isCreating = referralId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ReferralEntity(
      id: referralId,
      referralCode: referralCode,
      rewardAmount: rewardAmount,
      rewardGrantedAt: rewardGrantedAt,
      createdAt: isCreating ? DateTime.now() : null,
      status: status,
      rewardType: rewardType,
    );
  }
}
