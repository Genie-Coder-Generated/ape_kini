import 'package:flutter/material.dart';
import 'package:inventory_adjustment/views/widgets/inventory_adjustment_list_save_request_form.dart';
import 'package:reusable_icon/reusable_icon.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';

class InventoryAdjustmentCreateActionBtn extends StatelessWidget {
  const InventoryAdjustmentCreateActionBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppIconBtn(
        onPressed: () => AdaptiveBottomSheet<void>(
          context: context,
          title: 'Save Fake InventoryAdjustment List',
          child: const InventoryAdjustmentListSaveRequestForm(),
        ).show(),
      ),
    );
  }
}
