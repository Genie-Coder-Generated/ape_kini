import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/view_models/payment_transaction_selection_cubit/payment_transaction_selection_cubit.dart';
import 'package:payment_transaction/view_models/edit_payment_transaction_cubit/edit_payment_transaction_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:payment_transaction/constants/payment_transaction_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildPaymentTransactionDetails extends StatelessWidget {
  const BuildPaymentTransactionDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentTransactionSelectionCubit,
        PaymentTransactionSelectionState>(
      builder: (context, state) {
        if (state is PaymentTransactionSelected) {
          final PaymentTransactionEntity paymentTransaction =
              state.paymentTransactionEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- PaymentTransaction GatewayPaymentId Info -------
              Text(
                  paymentTransaction.gatewayPaymentId ??
                      'No gatewayPaymentId Available',
                  style: AppTextStyles.titleLarge),

              // ----- PaymentTransaction Amount Info -------
              Text(paymentTransaction.amount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- PaymentTransaction GatewayFeeAmount Info -------
              Text(paymentTransaction.gatewayFeeAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- PaymentTransaction NetReceivedAmount Info -------
              Text(paymentTransaction.netReceivedAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- PaymentTransaction AttemptCount Info -------
              Text(paymentTransaction.attemptCount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- PaymentTransaction VerifiedAt Date Time Picker -------
              // ---- todo! make PaymentTransactionDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditPaymentTransactionCubit>()
                    .verifiedAtFieldCubit,
                labelText: 'Select Verified At',
                placeholderText: 'Tap to pick Verified At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- PaymentTransaction CompletedAt Date Time Picker -------
              // ---- todo! make PaymentTransactionDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditPaymentTransactionCubit>()
                    .completedAtFieldCubit,
                labelText: 'Select Completed At',
                placeholderText: 'Tap to pick Completed At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No paymentTransaction selected.');
        }
      },
    );
  }
}
