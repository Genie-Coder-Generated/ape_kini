import 'package:flutter/material.dart';
import 'package:inventory/views/screens/inventory_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/view_models/edit_inventory_cubit/edit_inventory_cubit.dart';

class CreateInventoryFloatBtn extends StatelessWidget {
  const CreateInventoryFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createInventoryHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const InventoryEditScreen(),
        onWillPop: () => context.read<EditInventoryCubit>().clear(),
      ).show(),
    );
  }
}
