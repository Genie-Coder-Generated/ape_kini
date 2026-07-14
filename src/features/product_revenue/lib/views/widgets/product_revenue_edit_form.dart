import 'package:flutter/material.dart';
import 'package:product_revenue/constants/product_revenue_txt_const.dart';
import 'product_revenue_text_field.dart';
import 'product_revenue_form_submit_button.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/view_models/edit_product_revenue_cubit/edit_product_revenue_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ProductRevenueEditForm extends StatelessWidget {
  const ProductRevenueEditForm({super.key, this.productRevenue});

  final ProductRevenueEntity? productRevenue;

  @override
  Widget build(BuildContext context) {
    final editProductRevenueCubit = context.read<EditProductRevenueCubit>();
    final formKey = editProductRevenueCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditProductRevenueCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editProductRevenueCubit.state.isUpdate ||
                      productRevenue?.id != null
                  ? ProductRevenueTxtConst.updateProductRevenue
                  : ProductRevenueTxtConst.newProductRevenue,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- ProductRevenue Quantity Sold In Base Unit input Field -------
            ProductRevenueTextField(
              labelText:
                  ProductRevenueTxtConst.productRevenueQuantitySoldInBaseUnit,
              hintText: ProductRevenueTxtConst
                  .enterProductRevenueQuantitySoldInBaseUnit,
              fieldCubit:
                  editProductRevenueCubit.quantitySoldInBaseUnitFieldCubit,
            ),

            // ----- ProductRevenue Total Transactions input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalTransactions,
              hintText:
                  ProductRevenueTxtConst.enterProductRevenueTotalTransactions,
              fieldCubit: editProductRevenueCubit.totalTransactionsFieldCubit,
            ),

            // ----- ProductRevenue Total Refunds input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalRefunds,
              hintText: ProductRevenueTxtConst.enterProductRevenueTotalRefunds,
              fieldCubit: editProductRevenueCubit.totalRefundsFieldCubit,
            ),

            // ----- ProductRevenue Total Revenue input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalRevenue,
              hintText: ProductRevenueTxtConst.enterProductRevenueTotalRevenue,
              fieldCubit: editProductRevenueCubit.totalRevenueFieldCubit,
            ),

            // ----- ProductRevenue Total Discount input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalDiscount,
              hintText: ProductRevenueTxtConst.enterProductRevenueTotalDiscount,
              fieldCubit: editProductRevenueCubit.totalDiscountFieldCubit,
            ),

            // ----- ProductRevenue Total Paid input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalPaid,
              hintText: ProductRevenueTxtConst.enterProductRevenueTotalPaid,
              fieldCubit: editProductRevenueCubit.totalPaidFieldCubit,
            ),

            // ----- ProductRevenue Total Cost input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalCost,
              hintText: ProductRevenueTxtConst.enterProductRevenueTotalCost,
              fieldCubit: editProductRevenueCubit.totalCostFieldCubit,
            ),

            // ----- ProductRevenue Total Profit input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalProfit,
              hintText: ProductRevenueTxtConst.enterProductRevenueTotalProfit,
              fieldCubit: editProductRevenueCubit.totalProfitFieldCubit,
            ),

            // ----- ProductRevenue Total Vat input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueTotalVat,
              hintText: ProductRevenueTxtConst.enterProductRevenueTotalVat,
              fieldCubit: editProductRevenueCubit.totalVatFieldCubit,
            ),

            // ----- ProductRevenue Refund Amount input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueRefundAmount,
              hintText: ProductRevenueTxtConst.enterProductRevenueRefundAmount,
              fieldCubit: editProductRevenueCubit.refundAmountFieldCubit,
            ),

            // ----- ProductRevenue Refund Discount input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueRefundDiscount,
              hintText:
                  ProductRevenueTxtConst.enterProductRevenueRefundDiscount,
              fieldCubit: editProductRevenueCubit.refundDiscountFieldCubit,
            ),

            // ----- ProductRevenue Refund Vat input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueRefundVat,
              hintText: ProductRevenueTxtConst.enterProductRevenueRefundVat,
              fieldCubit: editProductRevenueCubit.refundVatFieldCubit,
            ),

            // ----- ProductRevenue Refund Profit Loss input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueRefundProfitLoss,
              hintText:
                  ProductRevenueTxtConst.enterProductRevenueRefundProfitLoss,
              fieldCubit: editProductRevenueCubit.refundProfitLossFieldCubit,
            ),

            // ----- ProductRevenue Final Revenue input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueFinalRevenue,
              hintText: ProductRevenueTxtConst.enterProductRevenueFinalRevenue,
              fieldCubit: editProductRevenueCubit.finalRevenueFieldCubit,
            ),

            // ----- ProductRevenue Final Discount input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueFinalDiscount,
              hintText: ProductRevenueTxtConst.enterProductRevenueFinalDiscount,
              fieldCubit: editProductRevenueCubit.finalDiscountFieldCubit,
            ),

            // ----- ProductRevenue Final Vat input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueFinalVat,
              hintText: ProductRevenueTxtConst.enterProductRevenueFinalVat,
              fieldCubit: editProductRevenueCubit.finalVatFieldCubit,
            ),

            // ----- ProductRevenue Final Cost input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueFinalCost,
              hintText: ProductRevenueTxtConst.enterProductRevenueFinalCost,
              fieldCubit: editProductRevenueCubit.finalCostFieldCubit,
            ),

            // ----- ProductRevenue Final Profit input Field -------
            ProductRevenueTextField(
              labelText: ProductRevenueTxtConst.productRevenueFinalProfit,
              hintText: ProductRevenueTxtConst.enterProductRevenueFinalProfit,
              fieldCubit: editProductRevenueCubit.finalProfitFieldCubit,
            ),

            // ----- ProductRevenue Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditProductRevenueCubit>().dateFieldCubit,
              labelText: 'Select Date',
              placeholderText: 'Tap to pick Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            ProductRevenueFormSubmitButton(
                productRevenueId: productRevenue?.id),
          ],
        ),
      ),
    );
  }
}
