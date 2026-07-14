import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/view_models/subscription_selection_cubit/subscription_selection_cubit.dart';
import 'package:subscription/view_models/edit_subscription_cubit/edit_subscription_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:subscription/constants/subscription_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildSubscriptionDetails extends StatelessWidget {
  const BuildSubscriptionDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionSelectionCubit, SubscriptionSelectionState>(
      builder: (context, state) {
        if (state is SubscriptionSelected) {
          final SubscriptionEntity subscription = state.subscriptionEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Subscription PlanName Info -------
              Text(subscription.planName ?? 'No planName Available',
                  style: AppTextStyles.titleLarge),

              // ----- Subscription Currency Info -------
              Text(subscription.currency ?? 'No currency Available',
                  style: AppTextStyles.titleLarge),

              // ----- Subscription AmountPaid Info -------
              Text(subscription.amountPaid.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Subscription AutoRenew Switch Button -------
              AppSwitchCard(
                title: SubscriptionTxtConst.setSubscriptionAutoRenew,
                activeTxt: SubscriptionTxtConst.subscriptionAutoRenew,
                disableTxt: SubscriptionTxtConst.subscriptionNotAutoRenew,
                onChanged: (bool autoRenew) => context
                    .read<EditSubscriptionCubit>()
                    .autoRenewSwitchCubit
                    .onChanged(autoRenew),
                initSwitched: context
                    .read<EditSubscriptionCubit>()
                    .autoRenewSwitchCubit
                    .state
                    .value,
              ),

              // ----- Subscription StartAt Date Time Picker -------
              // ---- todo! make SubscriptionDatePicker widget
              AppDatePicker(
                cubit: context.read<EditSubscriptionCubit>().startAtFieldCubit,
                labelText: 'Select Start At',
                placeholderText: 'Tap to pick Start At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Subscription EndAt Date Time Picker -------
              // ---- todo! make SubscriptionDatePicker widget
              AppDatePicker(
                cubit: context.read<EditSubscriptionCubit>().endAtFieldCubit,
                labelText: 'Select End At',
                placeholderText: 'Tap to pick End At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Subscription GraceEndAt Date Time Picker -------
              // ---- todo! make SubscriptionDatePicker widget
              AppDatePicker(
                cubit:
                    context.read<EditSubscriptionCubit>().graceEndAtFieldCubit,
                labelText: 'Select Grace End At',
                placeholderText: 'Tap to pick Grace End At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Subscription CancelledAt Date Time Picker -------
              // ---- todo! make SubscriptionDatePicker widget
              AppDatePicker(
                cubit:
                    context.read<EditSubscriptionCubit>().cancelledAtFieldCubit,
                labelText: 'Select Cancelled At',
                placeholderText: 'Tap to pick Cancelled At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No subscription selected.');
        }
      },
    );
  }
}
