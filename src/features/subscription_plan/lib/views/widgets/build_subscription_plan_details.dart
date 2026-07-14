import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/view_models/subscription_plan_selection_cubit/subscription_plan_selection_cubit.dart';
import 'package:subscription_plan/view_models/edit_subscription_plan_cubit/edit_subscription_plan_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:subscription_plan/constants/subscription_plan_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

class BuildSubscriptionPlanDetails extends StatelessWidget {
  const BuildSubscriptionPlanDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionPlanSelectionCubit,
        SubscriptionPlanSelectionState>(
      builder: (context, state) {
        if (state is SubscriptionPlanSelected) {
          final SubscriptionPlanEntity subscriptionPlan =
              state.subscriptionPlanEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- SubscriptionPlan Name Info -------
              Text(subscriptionPlan.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- SubscriptionPlan DisplayName Info -------
              Text(subscriptionPlan.displayName ?? 'No displayName Available',
                  style: AppTextStyles.titleLarge),

              // ----- SubscriptionPlan Description Info -------
              Text(subscriptionPlan.description ?? 'No description Available',
                  style: AppTextStyles.titleLarge),

              // ----- SubscriptionPlan Price Info -------
              Text(subscriptionPlan.price.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SubscriptionPlan Currency Info -------
              Text(subscriptionPlan.currency ?? 'No currency Available',
                  style: AppTextStyles.titleLarge),

              // ----- SubscriptionPlan DurationDays Info -------
              Text(subscriptionPlan.durationDays.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SubscriptionPlan TrialDays Info -------
              Text(subscriptionPlan.trialDays.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SubscriptionPlan IsActive Switch Button -------
              AppSwitchCard(
                title: SubscriptionPlanTxtConst.setSubscriptionPlanIsActive,
                activeTxt: SubscriptionPlanTxtConst.subscriptionPlanIsActive,
                disableTxt:
                    SubscriptionPlanTxtConst.subscriptionPlanNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditSubscriptionPlanCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditSubscriptionPlanCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No subscriptionPlan selected.');
        }
      },
    );
  }
}
