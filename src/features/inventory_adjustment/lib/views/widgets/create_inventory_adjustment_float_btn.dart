import 'package:flutter/material.dart';
import 'package:inventory_adjustment/views/screens/inventory_adjustment_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/view_models/edit_inventory_adjustment_cubit/edit_inventory_adjustment_cubit.dart';

class CreateInventoryAdjustmentFloatBtn extends StatelessWidget {
  const CreateInventoryAdjustmentFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createInventoryAdjustmentHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const InventoryAdjustmentEditScreen(),
        onWillPop: () => context.read<EditInventoryAdjustmentCubit>().clear(),
      ).show(),
    );
  }
}
