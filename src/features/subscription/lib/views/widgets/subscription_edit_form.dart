import 'package:flutter/material.dart';
import 'package:subscription/constants/subscription_txt_const.dart';
import 'subscription_text_field.dart';
import 'subscription_form_submit_button.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/view_models/edit_subscription_cubit/edit_subscription_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

import 'package:reusable_switch_btn/app_switch_card.dart';

class SubscriptionEditForm extends StatelessWidget {
  const SubscriptionEditForm({super.key, this.subscription});

  final SubscriptionEntity? subscription;

  @override
  Widget build(BuildContext context) {
    final editSubscriptionCubit = context.read<EditSubscriptionCubit>();
    final formKey = editSubscriptionCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditSubscriptionCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editSubscriptionCubit.state.isUpdate || subscription?.id != null
                  ? SubscriptionTxtConst.updateSubscription
                  : SubscriptionTxtConst.newSubscription,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Subscription Plan Name input Field -------
            SubscriptionTextField(
              labelText: SubscriptionTxtConst.subscriptionPlanName,
              hintText: SubscriptionTxtConst.enterSubscriptionPlanName,
              fieldCubit: editSubscriptionCubit.planNameFieldCubit,
            ),

            // ----- Subscription Currency input Field -------
            SubscriptionTextField(
              labelText: SubscriptionTxtConst.subscriptionCurrency,
              hintText: SubscriptionTxtConst.enterSubscriptionCurrency,
              fieldCubit: editSubscriptionCubit.currencyFieldCubit,
            ),

            // ----- Subscription Amount Paid input Field -------
            SubscriptionTextField(
              labelText: SubscriptionTxtConst.subscriptionAmountPaid,
              hintText: SubscriptionTxtConst.enterSubscriptionAmountPaid,
              fieldCubit: editSubscriptionCubit.amountPaidFieldCubit,
            ),

            // ----- Subscription Auto Renew Switch Button -------
            AppSwitchCard(
              title: SubscriptionTxtConst.setSubscriptionAutoRenew,
              activeTxt: SubscriptionTxtConst.subscriptionAutoRenew,
              disableTxt: SubscriptionTxtConst.subscriptionNotAutoRenew,
              onChanged: (bool value) => context
                  .read<EditSubscriptionCubit>()
                  .autoRenewSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditSubscriptionCubit>()
                  .autoRenewSwitchCubit
                  .state
                  .value,
            ),

            // ----- Subscription Start At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditSubscriptionCubit>().startAtFieldCubit,
              labelText: 'Select Start At',
              placeholderText: 'Tap to pick Start At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Subscription End At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditSubscriptionCubit>().endAtFieldCubit,
              labelText: 'Select End At',
              placeholderText: 'Tap to pick End At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Subscription Grace End At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditSubscriptionCubit>().graceEndAtFieldCubit,
              labelText: 'Select Grace End At',
              placeholderText: 'Tap to pick Grace End At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Subscription Cancelled At Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditSubscriptionCubit>().cancelledAtFieldCubit,
              labelText: 'Select Cancelled At',
              placeholderText: 'Tap to pick Cancelled At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Subscription Features Snapshot Max Products input Field -------
            SubscriptionTextField(
              labelText:
                  SubscriptionTxtConst.subscriptionFeaturesSnapshotMaxProducts,
              hintText: SubscriptionTxtConst
                  .enterSubscriptionFeaturesSnapshotMaxProducts,
              fieldCubit:
                  editSubscriptionCubit.featuresSnapshotMaxProductsFieldCubit,
            ),

            // ----- Subscription Features Snapshot Can Use Ai Switch Button -------
            AppSwitchCard(
              title:
                  SubscriptionTxtConst.setSubscriptionFeaturesSnapshotCanUseAI,
              activeTxt:
                  SubscriptionTxtConst.subscriptionFeaturesSnapshotCanUseAI,
              disableTxt:
                  SubscriptionTxtConst.subscriptionNotFeaturesSnapshotCanUseAI,
              onChanged: (bool value) => context
                  .read<EditSubscriptionCubit>()
                  .featuresSnapshotCanUseAISwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditSubscriptionCubit>()
                  .featuresSnapshotCanUseAISwitchCubit
                  .state
                  .value,
            ),

            const SizedBox(height: 8),

            SubscriptionFormSubmitButton(subscriptionId: subscription?.id),
          ],
        ),
      ),
    );
  }
}
