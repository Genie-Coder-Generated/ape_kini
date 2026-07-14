import 'package:flutter/material.dart';
import 'package:sell_transaction/constants/sell_transaction_txt_const.dart';
import 'sell_transaction_text_field.dart';
import 'sell_transaction_form_submit_button.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/view_models/edit_sell_transaction_cubit/edit_sell_transaction_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class SellTransactionEditForm extends StatelessWidget {
  const SellTransactionEditForm({super.key, this.sellTransaction});

  final SellTransactionEntity? sellTransaction;

  @override
  Widget build(BuildContext context) {
    final editSellTransactionCubit = context.read<EditSellTransactionCubit>();
    final formKey = editSellTransactionCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditSellTransactionCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editSellTransactionCubit.state.isUpdate ||
                      sellTransaction?.transactionId != null
                  ? SellTransactionTxtConst.updateSellTransaction
                  : SellTransactionTxtConst.newSellTransaction,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- SellTransaction Quantity In Selling Unit input Field -------
            SellTransactionTextField(
              labelText:
                  SellTransactionTxtConst.sellTransactionQuantityInSellingUnit,
              hintText: SellTransactionTxtConst
                  .enterSellTransactionQuantityInSellingUnit,
              fieldCubit:
                  editSellTransactionCubit.quantityInSellingUnitFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- SellTransaction Quantity Sold In Base Unit input Field -------
            SellTransactionTextField(
              labelText:
                  SellTransactionTxtConst.sellTransactionQuantitySoldInBaseUnit,
              hintText: SellTransactionTxtConst
                  .enterSellTransactionQuantitySoldInBaseUnit,
              fieldCubit:
                  editSellTransactionCubit.quantitySoldInBaseUnitFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- SellTransaction Total Discount input Field -------
            SellTransactionTextField(
              labelText: SellTransactionTxtConst.sellTransactionTotalDiscount,
              hintText:
                  SellTransactionTxtConst.enterSellTransactionTotalDiscount,
              fieldCubit: editSellTransactionCubit.totalDiscountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- SellTransaction Offer Free Quantity input Field -------
            SellTransactionTextField(
              labelText:
                  SellTransactionTxtConst.sellTransactionOfferFreeQuantity,
              hintText:
                  SellTransactionTxtConst.enterSellTransactionOfferFreeQuantity,
              fieldCubit: editSellTransactionCubit.offerFreeQuantityFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- SellTransaction Vat Amount input Field -------
            SellTransactionTextField(
              labelText: SellTransactionTxtConst.sellTransactionVatAmount,
              hintText: SellTransactionTxtConst.enterSellTransactionVatAmount,
              fieldCubit: editSellTransactionCubit.vatAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- SellTransaction Gross Revenue input Field -------
            SellTransactionTextField(
              labelText: SellTransactionTxtConst.sellTransactionGrossRevenue,
              hintText:
                  SellTransactionTxtConst.enterSellTransactionGrossRevenue,
              fieldCubit: editSellTransactionCubit.grossRevenueFieldCubit,
            ),

            // ----- SellTransaction Total Paid input Field -------
            SellTransactionTextField(
              labelText: SellTransactionTxtConst.sellTransactionTotalPaid,
              hintText: SellTransactionTxtConst.enterSellTransactionTotalPaid,
              fieldCubit: editSellTransactionCubit.totalPaidFieldCubit,
            ),

            // ----- SellTransaction Total Cost input Field -------
            SellTransactionTextField(
              labelText: SellTransactionTxtConst.sellTransactionTotalCost,
              hintText: SellTransactionTxtConst.enterSellTransactionTotalCost,
              fieldCubit: editSellTransactionCubit.totalCostFieldCubit,
            ),

            // ----- SellTransaction Profit input Field -------
            SellTransactionTextField(
              labelText: SellTransactionTxtConst.sellTransactionProfit,
              hintText: SellTransactionTxtConst.enterSellTransactionProfit,
              fieldCubit: editSellTransactionCubit.profitFieldCubit,
            ),

            const SizedBox(height: 8),

            SellTransactionFormSubmitButton(
                sellTransactionId: sellTransaction?.transactionId),
          ],
        ),
      ),
    );
  }
}
