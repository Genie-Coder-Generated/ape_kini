import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/assets/mock_data/fake_inventory_adjustment_data.dart';
import 'package:inventory_adjustment/view_models/save_inventory_adjustment_list_cubit/save_inventory_adjustment_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class InventoryAdjustmentListSaveRequestForm extends StatelessWidget {
  const InventoryAdjustmentListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveInventoryAdjustmentListCubit>()
            .saveInventoryAdjustments(
                inventoryAdjustments: fakeInventoryAdjustments),
      ),
    );
  }
}
