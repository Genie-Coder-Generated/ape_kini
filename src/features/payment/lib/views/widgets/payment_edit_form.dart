import 'package:flutter/material.dart';
import 'package:payment/constants/payment_txt_const.dart';
import 'payment_text_field.dart';
import 'payment_form_submit_button.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/view_models/edit_payment_cubit/edit_payment_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class PaymentEditForm extends StatelessWidget {
  const PaymentEditForm({super.key, this.payment});

  final PaymentEntity? payment;

  @override
  Widget build(BuildContext context) {
    final editPaymentCubit = context.read<EditPaymentCubit>();
    final formKey = editPaymentCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditPaymentCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editPaymentCubit.state.isUpdate || payment?.id != null
                  ? PaymentTxtConst.updatePayment
                  : PaymentTxtConst.newPayment,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Payment Amount input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentAmount,
              hintText: PaymentTxtConst.enterPaymentAmount,
              fieldCubit: editPaymentCubit.amountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Payment Shop ID input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentShopId,
              hintText: PaymentTxtConst.enterPaymentShopId,
              fieldCubit: editPaymentCubit.shopIdFieldCubit,
            ),

            // ----- Payment Shop Name input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentShopName,
              hintText: PaymentTxtConst.enterPaymentShopName,
              fieldCubit: editPaymentCubit.shopNameFieldCubit,
            ),

            // ----- Payment Shop Img Url input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentShopImgUrl,
              hintText: PaymentTxtConst.enterPaymentShopImgUrl,
              fieldCubit: editPaymentCubit.shopImgUrlFieldCubit,
            ),

            // ----- Payment Paid By ID input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentPaidById,
              hintText: PaymentTxtConst.enterPaymentPaidById,
              fieldCubit: editPaymentCubit.paidByIdFieldCubit,
            ),

            // ----- Payment Paid By Name input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentPaidByName,
              hintText: PaymentTxtConst.enterPaymentPaidByName,
              fieldCubit: editPaymentCubit.paidByNameFieldCubit,
            ),

            // ----- Payment Paid By Phone input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentPaidByPhone,
              hintText: PaymentTxtConst.enterPaymentPaidByPhone,
              fieldCubit: editPaymentCubit.paidByPhoneFieldCubit,
            ),

            // ----- Payment Reference Label input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentReferenceLabel,
              hintText: PaymentTxtConst.enterPaymentReferenceLabel,
              fieldCubit: editPaymentCubit.referenceLabelFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Payment Currency input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentCurrency,
              hintText: PaymentTxtConst.enterPaymentCurrency,
              fieldCubit: editPaymentCubit.currencyFieldCubit,
            ),

            // ----- Payment Invoice Url input Field -------
            PaymentTextField(
              labelText: PaymentTxtConst.paymentInvoiceUrl,
              hintText: PaymentTxtConst.enterPaymentInvoiceUrl,
              fieldCubit: editPaymentCubit.invoiceUrlFieldCubit,
            ),

            const SizedBox(height: 8),

            PaymentFormSubmitButton(paymentId: payment?.id),
          ],
        ),
      ),
    );
  }
}
