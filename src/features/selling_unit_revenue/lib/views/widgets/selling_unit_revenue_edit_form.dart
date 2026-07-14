import 'package:flutter/material.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_txt_const.dart';
import 'selling_unit_revenue_text_field.dart';
import 'selling_unit_revenue_form_submit_button.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/view_models/edit_selling_unit_revenue_cubit/edit_selling_unit_revenue_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class SellingUnitRevenueEditForm extends StatelessWidget {
  const SellingUnitRevenueEditForm({super.key, this.sellingUnitRevenue});

  final SellingUnitRevenueEntity? sellingUnitRevenue;

  @override
  Widget build(BuildContext context) {
    final editSellingUnitRevenueCubit =
        context.read<EditSellingUnitRevenueCubit>();
    final formKey = editSellingUnitRevenueCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditSellingUnitRevenueCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editSellingUnitRevenueCubit.state.isUpdate ||
                      sellingUnitRevenue?.id != null
                  ? SellingUnitRevenueTxtConst.updateSellingUnitRevenue
                  : SellingUnitRevenueTxtConst.newSellingUnitRevenue,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- SellingUnitRevenue Quantity Sold input Field -------
            SellingUnitRevenueTextField(
              labelText:
                  SellingUnitRevenueTxtConst.sellingUnitRevenueQuantitySold,
              hintText: SellingUnitRevenueTxtConst
                  .enterSellingUnitRevenueQuantitySold,
              fieldCubit: editSellingUnitRevenueCubit.quantitySoldFieldCubit,
            ),

            // ----- SellingUnitRevenue Revenue input Field -------
            SellingUnitRevenueTextField(
              labelText: SellingUnitRevenueTxtConst.sellingUnitRevenueRevenue,
              hintText:
                  SellingUnitRevenueTxtConst.enterSellingUnitRevenueRevenue,
              fieldCubit: editSellingUnitRevenueCubit.revenueFieldCubit,
            ),

            // ----- SellingUnitRevenue Profit input Field -------
            SellingUnitRevenueTextField(
              labelText: SellingUnitRevenueTxtConst.sellingUnitRevenueProfit,
              hintText:
                  SellingUnitRevenueTxtConst.enterSellingUnitRevenueProfit,
              fieldCubit: editSellingUnitRevenueCubit.profitFieldCubit,
            ),

            // ----- SellingUnitRevenue Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditSellingUnitRevenueCubit>().dateFieldCubit,
              labelText: 'Select Date',
              placeholderText: 'Tap to pick Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            SellingUnitRevenueFormSubmitButton(
                sellingUnitRevenueId: sellingUnitRevenue?.id),
          ],
        ),
      ),
    );
  }
}
