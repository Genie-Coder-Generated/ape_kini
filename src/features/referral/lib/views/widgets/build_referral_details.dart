import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';
import 'package:referral/view_models/edit_referral_cubit/edit_referral_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:referral/constants/referral_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildReferralDetails extends StatelessWidget {
  const BuildReferralDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReferralSelectionCubit, ReferralSelectionState>(
      builder: (context, state) {
        if (state is ReferralSelected) {
          final ReferralEntity referral = state.referralEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Referral ReferralCode Info -------
              Text(referral.referralCode ?? 'No referralCode Available',
                  style: AppTextStyles.titleLarge),

              // ----- Referral RewardAmount Info -------
              Text(referral.rewardAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Referral RewardGrantedAt Date Time Picker -------
              // ---- todo! make ReferralDatePicker widget
              AppDatePicker(
                cubit:
                    context.read<EditReferralCubit>().rewardGrantedAtFieldCubit,
                labelText: 'Select Reward Granted At',
                placeholderText: 'Tap to pick Reward Granted At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No referral selected.');
        }
      },
    );
  }
}
