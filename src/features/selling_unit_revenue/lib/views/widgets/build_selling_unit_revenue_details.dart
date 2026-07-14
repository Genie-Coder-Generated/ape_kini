import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_selection_cubit/selling_unit_revenue_selection_cubit.dart';
import 'package:selling_unit_revenue/view_models/edit_selling_unit_revenue_cubit/edit_selling_unit_revenue_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildSellingUnitRevenueDetails extends StatelessWidget {
  const BuildSellingUnitRevenueDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SellingUnitRevenueSelectionCubit,
        SellingUnitRevenueSelectionState>(
      builder: (context, state) {
        if (state is SellingUnitRevenueSelected) {
          final SellingUnitRevenueEntity sellingUnitRevenue =
              state.sellingUnitRevenueEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- SellingUnitRevenue QuantitySold Info -------
              Text(sellingUnitRevenue.quantitySold.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellingUnitRevenue Revenue Info -------
              Text(sellingUnitRevenue.revenue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellingUnitRevenue Profit Info -------
              Text(sellingUnitRevenue.profit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- SellingUnitRevenue Date Date Time Picker -------
              // ---- todo! make SellingUnitRevenueDatePicker widget
              AppDatePicker(
                cubit:
                    context.read<EditSellingUnitRevenueCubit>().dateFieldCubit,
                labelText: 'Select Date',
                placeholderText: 'Tap to pick Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No sellingUnitRevenue selected.');
        }
      },
    );
  }
}
