import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/view_models/product_revenue_selection_cubit/product_revenue_selection_cubit.dart';
import 'package:product_revenue/view_models/edit_product_revenue_cubit/edit_product_revenue_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:product_revenue/constants/product_revenue_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildProductRevenueDetails extends StatelessWidget {
  const BuildProductRevenueDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductRevenueSelectionCubit,
        ProductRevenueSelectionState>(
      builder: (context, state) {
        if (state is ProductRevenueSelected) {
          final ProductRevenueEntity productRevenue =
              state.productRevenueEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- ProductRevenue QuantitySoldInBaseUnit Info -------
              Text(productRevenue.quantitySoldInBaseUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalTransactions Info -------
              Text(productRevenue.totalTransactions.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalRefunds Info -------
              Text(productRevenue.totalRefunds.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalRevenue Info -------
              Text(productRevenue.totalRevenue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalDiscount Info -------
              Text(productRevenue.totalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalPaid Info -------
              Text(productRevenue.totalPaid.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalCost Info -------
              Text(productRevenue.totalCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalProfit Info -------
              Text(productRevenue.totalProfit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue TotalVat Info -------
              Text(productRevenue.totalVat.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue RefundAmount Info -------
              Text(productRevenue.refundAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue RefundDiscount Info -------
              Text(productRevenue.refundDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue RefundVat Info -------
              Text(productRevenue.refundVat.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue RefundProfitLoss Info -------
              Text(productRevenue.refundProfitLoss.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue FinalRevenue Info -------
              Text(productRevenue.finalRevenue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue FinalDiscount Info -------
              Text(productRevenue.finalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue FinalVat Info -------
              Text(productRevenue.finalVat.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue FinalCost Info -------
              Text(productRevenue.finalCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue FinalProfit Info -------
              Text(productRevenue.finalProfit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ProductRevenue Date Date Time Picker -------
              // ---- todo! make ProductRevenueDatePicker widget
              AppDatePicker(
                cubit: context.read<EditProductRevenueCubit>().dateFieldCubit,
                labelText: 'Select Date',
                placeholderText: 'Tap to pick Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No productRevenue selected.');
        }
      },
    );
  }
}
