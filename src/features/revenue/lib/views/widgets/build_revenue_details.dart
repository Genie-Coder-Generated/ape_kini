import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/view_models/revenue_selection_cubit/revenue_selection_cubit.dart';
import 'package:revenue/view_models/edit_revenue_cubit/edit_revenue_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:revenue/constants/revenue_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildRevenueDetails extends StatelessWidget {
  const BuildRevenueDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RevenueSelectionCubit, RevenueSelectionState>(
      builder: (context, state) {
        if (state is RevenueSelected) {
          final RevenueEntity revenue = state.revenueEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Revenue TotalOrders Info -------
              Text(revenue.totalOrders.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue TotalSalesCount Info -------
              Text(revenue.totalSalesCount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue TotalRefunds Info -------
              Text(revenue.totalRefunds.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue GrossRevenue Info -------
              Text(revenue.grossRevenue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue TotalDiscount Info -------
              Text(revenue.totalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue VatCollected Info -------
              Text(revenue.vatCollected.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue TotalPaid Info -------
              Text(revenue.totalPaid.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue NetRevenue Info -------
              Text(revenue.netRevenue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue TotalCost Info -------
              Text(revenue.totalCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue GrossProfit Info -------
              Text(revenue.grossProfit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue RefundAmount Info -------
              Text(revenue.refundAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue RefundDiscount Info -------
              Text(revenue.refundDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue RefundVat Info -------
              Text(revenue.refundVat.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue RefundProfitLoss Info -------
              Text(revenue.refundProfitLoss.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue FinalRevenue Info -------
              Text(revenue.finalRevenue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue FinalDiscount Info -------
              Text(revenue.finalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue FinalVat Info -------
              Text(revenue.finalVat.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue FinalCost Info -------
              Text(revenue.finalCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue NetProfit Info -------
              Text(revenue.netProfit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Revenue Date Date Time Picker -------
              // ---- todo! make RevenueDatePicker widget
              AppDatePicker(
                cubit: context.read<EditRevenueCubit>().dateFieldCubit,
                labelText: 'Select Date',
                placeholderText: 'Tap to pick Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No revenue selected.');
        }
      },
    );
  }
}
