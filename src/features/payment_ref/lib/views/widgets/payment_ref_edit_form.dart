import 'package:flutter/material.dart';
import 'package:payment_ref/constants/payment_ref_txt_const.dart';
import 'payment_ref_text_field.dart';
import 'payment_ref_form_submit_button.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/view_models/edit_payment_ref_cubit/edit_payment_ref_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class PaymentRefEditForm extends StatelessWidget {
  const PaymentRefEditForm({super.key, this.paymentRef});

  final PaymentRefEntity? paymentRef;

  @override
  Widget build(BuildContext context) {
    final editPaymentRefCubit = context.read<EditPaymentRefCubit>();
    final formKey = editPaymentRefCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditPaymentRefCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editPaymentRefCubit.state.isUpdate || paymentRef?.id != null
                  ? PaymentRefTxtConst.updatePaymentRef
                  : PaymentRefTxtConst.newPaymentRef,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- PaymentRef Payment ID input Field -------
            PaymentRefTextField(
              labelText: PaymentRefTxtConst.paymentRefPaymentId,
              hintText: PaymentRefTxtConst.enterPaymentRefPaymentId,
              fieldCubit: editPaymentRefCubit.paymentIdFieldCubit,
            ),

            // ----- PaymentRef Reference ID input Field -------
            PaymentRefTextField(
              labelText: PaymentRefTxtConst.paymentRefReferenceId,
              hintText: PaymentRefTxtConst.enterPaymentRefReferenceId,
              fieldCubit: editPaymentRefCubit.referenceIdFieldCubit,
            ),

            // ----- PaymentRef Reference Label input Field -------
            PaymentRefTextField(
              labelText: PaymentRefTxtConst.paymentRefReferenceLabel,
              hintText: PaymentRefTxtConst.enterPaymentRefReferenceLabel,
              fieldCubit: editPaymentRefCubit.referenceLabelFieldCubit,
            ),

            // ----- PaymentRef Amount input Field -------
            PaymentRefTextField(
              labelText: PaymentRefTxtConst.paymentRefAmount,
              hintText: PaymentRefTxtConst.enterPaymentRefAmount,
              fieldCubit: editPaymentRefCubit.amountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 8),

            PaymentRefFormSubmitButton(paymentRefId: paymentRef?.id),
          ],
        ),
      ),
    );
  }
}
