import 'package:flutter/material.dart';
import 'package:payment_transaction/constants/payment_transaction_txt_const.dart';
import 'payment_transaction_text_field.dart';
import 'payment_transaction_form_submit_button.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/view_models/edit_payment_transaction_cubit/edit_payment_transaction_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class PaymentTransactionEditForm extends StatelessWidget {
  const PaymentTransactionEditForm({super.key, this.paymentTransaction});

  final PaymentTransactionEntity? paymentTransaction;

  @override
  Widget build(BuildContext context) {
    final editPaymentTransactionCubit =
        context.read<EditPaymentTransactionCubit>();
    final formKey = editPaymentTransactionCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditPaymentTransactionCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editPaymentTransactionCubit.state.isUpdate ||
                      paymentTransaction?.id != null
                  ? PaymentTransactionTxtConst.updatePaymentTransaction
                  : PaymentTransactionTxtConst.newPaymentTransaction,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- PaymentTransaction Gateway Payment ID input Field -------
            PaymentTransactionTextField(
              labelText:
                  PaymentTransactionTxtConst.paymentTransactionGatewayPaymentId,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionGatewayPaymentId,
              fieldCubit:
                  editPaymentTransactionCubit.gatewayPaymentIdFieldCubit,
            ),

            // ----- PaymentTransaction Sender Number input Field -------
            PaymentTransactionTextField(
              labelText:
                  PaymentTransactionTxtConst.paymentTransactionSenderNumber,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionSenderNumber,
              fieldCubit: editPaymentTransactionCubit.senderNumberFieldCubit,
            ),

            // ----- PaymentTransaction Amount input Field -------
            PaymentTransactionTextField(
              labelText: PaymentTransactionTxtConst.paymentTransactionAmount,
              hintText:
                  PaymentTransactionTxtConst.enterPaymentTransactionAmount,
              fieldCubit: editPaymentTransactionCubit.amountFieldCubit,
            ),

            // ----- PaymentTransaction Gateway Fee Amount input Field -------
            PaymentTransactionTextField(
              labelText:
                  PaymentTransactionTxtConst.paymentTransactionGatewayFeeAmount,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionGatewayFeeAmount,
              fieldCubit:
                  editPaymentTransactionCubit.gatewayFeeAmountFieldCubit,
            ),

            // ----- PaymentTransaction Net Received Amount input Field -------
            PaymentTransactionTextField(
              labelText: PaymentTransactionTxtConst
                  .paymentTransactionNetReceivedAmount,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionNetReceivedAmount,
              fieldCubit:
                  editPaymentTransactionCubit.netReceivedAmountFieldCubit,
            ),

            // ----- PaymentTransaction Attempt Count input Field -------
            PaymentTransactionTextField(
              labelText:
                  PaymentTransactionTxtConst.paymentTransactionAttemptCount,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionAttemptCount,
              fieldCubit: editPaymentTransactionCubit.attemptCountFieldCubit,
            ),

            // ----- PaymentTransaction Verified At Date Time Picker -------
            AppDatePicker(
              cubit: context
                  .read<EditPaymentTransactionCubit>()
                  .verifiedAtFieldCubit,
              labelText: 'Select Verified At',
              placeholderText: 'Tap to pick Verified At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- PaymentTransaction Completed At Date Time Picker -------
            AppDatePicker(
              cubit: context
                  .read<EditPaymentTransactionCubit>()
                  .completedAtFieldCubit,
              labelText: 'Select Completed At',
              placeholderText: 'Tap to pick Completed At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- PaymentTransaction Verified By ID input Field -------
            PaymentTransactionTextField(
              labelText:
                  PaymentTransactionTxtConst.paymentTransactionVerifiedById,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionVerifiedById,
              fieldCubit: editPaymentTransactionCubit.verifiedByIdFieldCubit,
            ),

            // ----- PaymentTransaction Verified By Name input Field -------
            PaymentTransactionTextField(
              labelText:
                  PaymentTransactionTxtConst.paymentTransactionVerifiedByName,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionVerifiedByName,
              fieldCubit: editPaymentTransactionCubit.verifiedByNameFieldCubit,
            ),

            // ----- PaymentTransaction Failure Reason input Field -------
            PaymentTransactionTextField(
              labelText:
                  PaymentTransactionTxtConst.paymentTransactionFailureReason,
              hintText: PaymentTransactionTxtConst
                  .enterPaymentTransactionFailureReason,
              fieldCubit: editPaymentTransactionCubit.failureReasonFieldCubit,
            ),

            const SizedBox(height: 8),

            PaymentTransactionFormSubmitButton(
                paymentTransactionId: paymentTransaction?.id),
          ],
        ),
      ),
    );
  }
}
