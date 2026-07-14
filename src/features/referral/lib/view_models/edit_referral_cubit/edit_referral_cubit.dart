import 'package:referral/data/enums/referral_status.dart';

import 'package:referral/data/enums/referral_reward_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:referral/applications/data/builders/i_builder/i_referral_data_builder.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';
import 'package:referral/applications/managers/referral_data_manager.dart';
import 'package:referral/applications/managers/referral_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:referral/referral.dart';

part 'edit_referral_state.dart';

class EditReferralCubit extends Cubit<EditReferralState> {
  EditReferralCubit({
    required this.referralFormManager,
    required this.referralDataManager,
    required this.referralDataBuilder,
  }) : super(const EditReferralState());

  // ------- Field declarations -------
  final ReferralFormManager referralFormManager;
  final ReferralDataManager referralDataManager;
  final IReferralDataBuilder referralDataBuilder;

  TextFieldCubit get referralCodeFieldCubit =>
      referralFormManager.referralCodeCubit;

  TextFieldCubit get rewardAmountFieldCubit =>
      referralFormManager.rewardAmountCubit;

  DateTimeCubit get rewardGrantedAtFieldCubit =>
      referralFormManager.rewardGrantedAtCubit;

  TextFieldCubit get referredUserIdFieldCubit =>
      referralFormManager.referredUserManager.idCubit;

  TextFieldCubit get referredUserNameFieldCubit =>
      referralFormManager.referredUserManager.nameCubit;

  TextFieldCubit get referredUserImgUrlFieldCubit =>
      referralFormManager.referredUserManager.imgUrlCubit;

  EnumOptionCubit<ReferralStatus> get statusNameFieldCubit =>
      referralFormManager.statusManager.nameCubit;

  EnumOptionCubit<ReferralRewardType> get rewardTypeNameFieldCubit =>
      referralFormManager.rewardTypeManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    referralFormManager.clear();
    emit(const EditReferralState());
  }

  void initialize(ReferralEntity? referral) {
    final bool isUpdate = referral?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        referralId: referral?.id,
      ),
    );

    if (!isUpdate || referral == null) return;

    referralCodeFieldCubit.onChanged(referral.referralCode);

    rewardAmountFieldCubit
        .onChanged(referral.rewardAmount?.toFormattedString());

    referredUserIdFieldCubit.onChanged(referral.referredUser?.id);

    referredUserNameFieldCubit.onChanged(referral.referredUser?.name);

    referredUserImgUrlFieldCubit.onChanged(referral.referredUser?.imgUrl);
  }

  // -------- Submit Referral Edit Form -------------
  void submitReferralForm({String? referralId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        referralFormManager.validate(isCreating: referralId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Referral Form validation failed')));
      return;
    }

    submit(referralId: referralId);
  }

  // ----- Save / Update the Referral Entity -------
  Future<void> submit({String? referralId}) async {
    final ReferralFormData? referralFormData =
        _buildReferralFormData(referralId: referralId);

    if (referralFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Referral Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (referralId == null) {
        referralId = await referralDataManager.saveReferralInfo(
            referralFormData: referralFormData);
      } else {
        await referralDataManager.updateReferralInfo(
            referralFormData: referralFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ReferralFormData? _buildReferralFormData({String? referralId}) {
    final ReferralEntity? referralEntity =
        referralFormManager.getReferralEntity(
      referralId: referralId ?? state.referralId,
    );

    return referralDataBuilder.buildFormData(
      referralEntity: referralEntity,
    );
  }
}
