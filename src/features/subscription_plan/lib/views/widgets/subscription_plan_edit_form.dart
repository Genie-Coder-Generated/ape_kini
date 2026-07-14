import 'package:flutter/material.dart';
import 'package:subscription_plan/constants/subscription_plan_txt_const.dart';
import 'subscription_plan_text_field.dart';
import 'subscription_plan_form_submit_button.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/view_models/edit_subscription_plan_cubit/edit_subscription_plan_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

class SubscriptionPlanEditForm extends StatelessWidget {
  const SubscriptionPlanEditForm({super.key, this.subscriptionPlan});

  final SubscriptionPlanEntity? subscriptionPlan;

  @override
  Widget build(BuildContext context) {
    final editSubscriptionPlanCubit = context.read<EditSubscriptionPlanCubit>();
    final formKey = editSubscriptionPlanCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditSubscriptionPlanCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editSubscriptionPlanCubit.state.isUpdate ||
                      subscriptionPlan?.id != null
                  ? SubscriptionPlanTxtConst.updateSubscriptionPlan
                  : SubscriptionPlanTxtConst.newSubscriptionPlan,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- SubscriptionPlan Name input Field -------
            SubscriptionPlanTextField(
              labelText: SubscriptionPlanTxtConst.subscriptionPlanName,
              hintText: SubscriptionPlanTxtConst.enterSubscriptionPlanName,
              fieldCubit: editSubscriptionPlanCubit.nameFieldCubit,
            ),

            // ----- SubscriptionPlan Display Name input Field -------
            SubscriptionPlanTextField(
              labelText: SubscriptionPlanTxtConst.subscriptionPlanDisplayName,
              hintText:
                  SubscriptionPlanTxtConst.enterSubscriptionPlanDisplayName,
              fieldCubit: editSubscriptionPlanCubit.displayNameFieldCubit,
            ),

            // ----- SubscriptionPlan Description input Field -------
            SubscriptionPlanTextField(
              labelText: SubscriptionPlanTxtConst.subscriptionPlanDescription,
              hintText:
                  SubscriptionPlanTxtConst.enterSubscriptionPlanDescription,
              fieldCubit: editSubscriptionPlanCubit.descriptionFieldCubit,
            ),

            // ----- SubscriptionPlan Price input Field -------
            SubscriptionPlanTextField(
              labelText: SubscriptionPlanTxtConst.subscriptionPlanPrice,
              hintText: SubscriptionPlanTxtConst.enterSubscriptionPlanPrice,
              fieldCubit: editSubscriptionPlanCubit.priceFieldCubit,
            ),

            // ----- SubscriptionPlan Currency input Field -------
            SubscriptionPlanTextField(
              labelText: SubscriptionPlanTxtConst.subscriptionPlanCurrency,
              hintText: SubscriptionPlanTxtConst.enterSubscriptionPlanCurrency,
              fieldCubit: editSubscriptionPlanCubit.currencyFieldCubit,
            ),

            // ----- SubscriptionPlan Duration Days input Field -------
            SubscriptionPlanTextField(
              labelText: SubscriptionPlanTxtConst.subscriptionPlanDurationDays,
              hintText:
                  SubscriptionPlanTxtConst.enterSubscriptionPlanDurationDays,
              fieldCubit: editSubscriptionPlanCubit.durationDaysFieldCubit,
            ),

            // ----- SubscriptionPlan Trial Days input Field -------
            SubscriptionPlanTextField(
              labelText: SubscriptionPlanTxtConst.subscriptionPlanTrialDays,
              hintText: SubscriptionPlanTxtConst.enterSubscriptionPlanTrialDays,
              fieldCubit: editSubscriptionPlanCubit.trialDaysFieldCubit,
            ),

            // ----- SubscriptionPlan Is Active Switch Button -------
            AppSwitchCard(
              title: SubscriptionPlanTxtConst.setSubscriptionPlanIsActive,
              activeTxt: SubscriptionPlanTxtConst.subscriptionPlanIsActive,
              disableTxt: SubscriptionPlanTxtConst.subscriptionPlanNotIsActive,
              onChanged: (bool value) => context
                  .read<EditSubscriptionPlanCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditSubscriptionPlanCubit>()
                  .isActiveSwitchCubit
                  .state
                  .value,
            ),

            const SizedBox(height: 8),

            SubscriptionPlanFormSubmitButton(
                subscriptionPlanId: subscriptionPlan?.id),
          ],
        ),
      ),
    );
  }
}
