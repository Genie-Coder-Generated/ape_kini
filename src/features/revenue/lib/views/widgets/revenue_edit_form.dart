import 'package:flutter/material.dart';
import 'package:revenue/constants/revenue_txt_const.dart';
import 'revenue_text_field.dart';
import 'revenue_form_submit_button.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/view_models/edit_revenue_cubit/edit_revenue_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class RevenueEditForm extends StatelessWidget {
  const RevenueEditForm({super.key, this.revenue});

  final RevenueEntity? revenue;

  @override
  Widget build(BuildContext context) {
    final editRevenueCubit = context.read<EditRevenueCubit>();
    final formKey = editRevenueCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditRevenueCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editRevenueCubit.state.isUpdate || revenue?.id != null
                  ? RevenueTxtConst.updateRevenue
                  : RevenueTxtConst.newRevenue,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Revenue Total Orders input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueTotalOrders,
              hintText: RevenueTxtConst.enterRevenueTotalOrders,
              fieldCubit: editRevenueCubit.totalOrdersFieldCubit,
            ),

            // ----- Revenue Total Sales Count input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueTotalSalesCount,
              hintText: RevenueTxtConst.enterRevenueTotalSalesCount,
              fieldCubit: editRevenueCubit.totalSalesCountFieldCubit,
            ),

            // ----- Revenue Total Refunds input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueTotalRefunds,
              hintText: RevenueTxtConst.enterRevenueTotalRefunds,
              fieldCubit: editRevenueCubit.totalRefundsFieldCubit,
            ),

            // ----- Revenue Gross Revenue input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueGrossRevenue,
              hintText: RevenueTxtConst.enterRevenueGrossRevenue,
              fieldCubit: editRevenueCubit.grossRevenueFieldCubit,
            ),

            // ----- Revenue Total Discount input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueTotalDiscount,
              hintText: RevenueTxtConst.enterRevenueTotalDiscount,
              fieldCubit: editRevenueCubit.totalDiscountFieldCubit,
            ),

            // ----- Revenue Vat Collected input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueVatCollected,
              hintText: RevenueTxtConst.enterRevenueVatCollected,
              fieldCubit: editRevenueCubit.vatCollectedFieldCubit,
            ),

            // ----- Revenue Total Paid input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueTotalPaid,
              hintText: RevenueTxtConst.enterRevenueTotalPaid,
              fieldCubit: editRevenueCubit.totalPaidFieldCubit,
            ),

            // ----- Revenue Net Revenue input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueNetRevenue,
              hintText: RevenueTxtConst.enterRevenueNetRevenue,
              fieldCubit: editRevenueCubit.netRevenueFieldCubit,
            ),

            // ----- Revenue Total Cost input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueTotalCost,
              hintText: RevenueTxtConst.enterRevenueTotalCost,
              fieldCubit: editRevenueCubit.totalCostFieldCubit,
            ),

            // ----- Revenue Gross Profit input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueGrossProfit,
              hintText: RevenueTxtConst.enterRevenueGrossProfit,
              fieldCubit: editRevenueCubit.grossProfitFieldCubit,
            ),

            // ----- Revenue Refund Amount input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueRefundAmount,
              hintText: RevenueTxtConst.enterRevenueRefundAmount,
              fieldCubit: editRevenueCubit.refundAmountFieldCubit,
            ),

            // ----- Revenue Refund Discount input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueRefundDiscount,
              hintText: RevenueTxtConst.enterRevenueRefundDiscount,
              fieldCubit: editRevenueCubit.refundDiscountFieldCubit,
            ),

            // ----- Revenue Refund Vat input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueRefundVat,
              hintText: RevenueTxtConst.enterRevenueRefundVat,
              fieldCubit: editRevenueCubit.refundVatFieldCubit,
            ),

            // ----- Revenue Refund Profit Loss input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueRefundProfitLoss,
              hintText: RevenueTxtConst.enterRevenueRefundProfitLoss,
              fieldCubit: editRevenueCubit.refundProfitLossFieldCubit,
            ),

            // ----- Revenue Final Revenue input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueFinalRevenue,
              hintText: RevenueTxtConst.enterRevenueFinalRevenue,
              fieldCubit: editRevenueCubit.finalRevenueFieldCubit,
            ),

            // ----- Revenue Final Discount input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueFinalDiscount,
              hintText: RevenueTxtConst.enterRevenueFinalDiscount,
              fieldCubit: editRevenueCubit.finalDiscountFieldCubit,
            ),

            // ----- Revenue Final Vat input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueFinalVat,
              hintText: RevenueTxtConst.enterRevenueFinalVat,
              fieldCubit: editRevenueCubit.finalVatFieldCubit,
            ),

            // ----- Revenue Final Cost input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueFinalCost,
              hintText: RevenueTxtConst.enterRevenueFinalCost,
              fieldCubit: editRevenueCubit.finalCostFieldCubit,
            ),

            // ----- Revenue Net Profit input Field -------
            RevenueTextField(
              labelText: RevenueTxtConst.revenueNetProfit,
              hintText: RevenueTxtConst.enterRevenueNetProfit,
              fieldCubit: editRevenueCubit.netProfitFieldCubit,
            ),

            // ----- Revenue Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditRevenueCubit>().dateFieldCubit,
              labelText: 'Select Date',
              placeholderText: 'Tap to pick Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            RevenueFormSubmitButton(revenueId: revenue?.id),
          ],
        ),
      ),
    );
  }
}
