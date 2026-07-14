import 'package:flutter/material.dart';
import 'package:refund_transaction/constants/refund_transaction_txt_const.dart';
import 'refund_transaction_text_field.dart';
import 'refund_transaction_form_submit_button.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/view_models/edit_refund_transaction_cubit/edit_refund_transaction_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class RefundTransactionEditForm extends StatelessWidget {
  const RefundTransactionEditForm({super.key, this.refundTransaction});

  final RefundTransactionEntity? refundTransaction;

  @override
  Widget build(BuildContext context) {
    final editRefundTransactionCubit =
        context.read<EditRefundTransactionCubit>();
    final formKey = editRefundTransactionCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditRefundTransactionCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editRefundTransactionCubit.state.isUpdate ||
                      refundTransaction?.refundId != null
                  ? RefundTransactionTxtConst.updateRefundTransaction
                  : RefundTransactionTxtConst.newRefundTransaction,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- RefundTransaction Quantity Refunded In Selling Unit input Field -------
            RefundTransactionTextField(
              labelText: RefundTransactionTxtConst
                  .refundTransactionQuantityRefundedInSellingUnit,
              hintText: RefundTransactionTxtConst
                  .enterRefundTransactionQuantityRefundedInSellingUnit,
              fieldCubit: editRefundTransactionCubit
                  .quantityRefundedInSellingUnitFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- RefundTransaction Quantity Refunded In Base Unit input Field -------
            RefundTransactionTextField(
              labelText: RefundTransactionTxtConst
                  .refundTransactionQuantityRefundedInBaseUnit,
              hintText: RefundTransactionTxtConst
                  .enterRefundTransactionQuantityRefundedInBaseUnit,
              fieldCubit: editRefundTransactionCubit
                  .quantityRefundedInBaseUnitFieldCubit,
            ),

            // ----- RefundTransaction Refund Subtotal input Field -------
            RefundTransactionTextField(
              labelText:
                  RefundTransactionTxtConst.refundTransactionRefundSubtotal,
              hintText: RefundTransactionTxtConst
                  .enterRefundTransactionRefundSubtotal,
              fieldCubit: editRefundTransactionCubit.refundSubtotalFieldCubit,
            ),

            // ----- RefundTransaction Refund Discount input Field -------
            RefundTransactionTextField(
              labelText:
                  RefundTransactionTxtConst.refundTransactionRefundDiscount,
              hintText: RefundTransactionTxtConst
                  .enterRefundTransactionRefundDiscount,
              fieldCubit: editRefundTransactionCubit.refundDiscountFieldCubit,
            ),

            // ----- RefundTransaction Refund Vat input Field -------
            RefundTransactionTextField(
              labelText: RefundTransactionTxtConst.refundTransactionRefundVat,
              hintText:
                  RefundTransactionTxtConst.enterRefundTransactionRefundVat,
              fieldCubit: editRefundTransactionCubit.refundVatFieldCubit,
            ),

            // ----- RefundTransaction Refund Amount input Field -------
            RefundTransactionTextField(
              labelText:
                  RefundTransactionTxtConst.refundTransactionRefundAmount,
              hintText:
                  RefundTransactionTxtConst.enterRefundTransactionRefundAmount,
              fieldCubit: editRefundTransactionCubit.refundAmountFieldCubit,
            ),

            // ----- RefundTransaction Profit Reversed input Field -------
            RefundTransactionTextField(
              labelText:
                  RefundTransactionTxtConst.refundTransactionProfitReversed,
              hintText: RefundTransactionTxtConst
                  .enterRefundTransactionProfitReversed,
              fieldCubit: editRefundTransactionCubit.profitReversedFieldCubit,
            ),

            // ----- RefundTransaction Is Restocked Switch Button -------
            AppSwitchCard(
              title: RefundTransactionTxtConst.setRefundTransactionIsRestocked,
              activeTxt: RefundTransactionTxtConst.refundTransactionIsRestocked,
              disableTxt:
                  RefundTransactionTxtConst.refundTransactionNotIsRestocked,
              onChanged: (bool value) => context
                  .read<EditRefundTransactionCubit>()
                  .isRestockedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditRefundTransactionCubit>()
                  .isRestockedSwitchCubit
                  .state
                  .value,
            ),

            // ----- RefundTransaction Comment input Field -------
            RefundTransactionTextField(
              labelText: RefundTransactionTxtConst.refundTransactionComment,
              hintText: RefundTransactionTxtConst.enterRefundTransactionComment,
              fieldCubit: editRefundTransactionCubit.commentFieldCubit,
            ),

            const SizedBox(height: 8),

            RefundTransactionFormSubmitButton(
                refundTransactionId: refundTransaction?.refundId),
          ],
        ),
      ),
    );
  }
}
