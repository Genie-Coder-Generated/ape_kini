import 'package:flutter/material.dart';
import 'package:referral/constants/referral_txt_const.dart';
import 'referral_text_field.dart';
import 'referral_form_submit_button.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/view_models/edit_referral_cubit/edit_referral_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ReferralEditForm extends StatelessWidget {
  const ReferralEditForm({super.key, this.referral});

  final ReferralEntity? referral;

  @override
  Widget build(BuildContext context) {
    final editReferralCubit = context.read<EditReferralCubit>();
    final formKey = editReferralCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditReferralCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editReferralCubit.state.isUpdate || referral?.id != null
                  ? ReferralTxtConst.updateReferral
                  : ReferralTxtConst.newReferral,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Referral Referral Code input Field -------
            ReferralTextField(
              labelText: ReferralTxtConst.referralReferralCode,
              hintText: ReferralTxtConst.enterReferralReferralCode,
              fieldCubit: editReferralCubit.referralCodeFieldCubit,
            ),

            // ----- Referral Reward Amount input Field -------
            ReferralTextField(
              labelText: ReferralTxtConst.referralRewardAmount,
              hintText: ReferralTxtConst.enterReferralRewardAmount,
              fieldCubit: editReferralCubit.rewardAmountFieldCubit,
            ),

            // ----- Referral Reward Granted At Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditReferralCubit>().rewardGrantedAtFieldCubit,
              labelText: 'Select Reward Granted At',
              placeholderText: 'Tap to pick Reward Granted At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Referral Referred User ID input Field -------
            ReferralTextField(
              labelText: ReferralTxtConst.referralReferredUserId,
              hintText: ReferralTxtConst.enterReferralReferredUserId,
              fieldCubit: editReferralCubit.referredUserIdFieldCubit,
            ),

            // ----- Referral Referred User Name input Field -------
            ReferralTextField(
              labelText: ReferralTxtConst.referralReferredUserName,
              hintText: ReferralTxtConst.enterReferralReferredUserName,
              fieldCubit: editReferralCubit.referredUserNameFieldCubit,
            ),

            // ----- Referral Referred User Img Url input Field -------
            ReferralTextField(
              labelText: ReferralTxtConst.referralReferredUserImgUrl,
              hintText: ReferralTxtConst.enterReferralReferredUserImgUrl,
              fieldCubit: editReferralCubit.referredUserImgUrlFieldCubit,
            ),

            const SizedBox(height: 8),

            ReferralFormSubmitButton(referralId: referral?.id),
          ],
        ),
      ),
    );
  }
}
