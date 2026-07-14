import 'package:flutter/material.dart';
import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class SellingUnitRevenueCreateActionBtn extends StatelessWidget {
  const SellingUnitRevenueCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake SellingUnitRevenue List',
          child: const SellingUnitRevenueListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
