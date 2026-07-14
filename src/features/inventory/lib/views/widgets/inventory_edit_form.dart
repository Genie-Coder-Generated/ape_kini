import 'package:flutter/material.dart';
import 'package:inventory/constants/inventory_txt_const.dart';
import 'inventory_text_field.dart';
import 'inventory_form_submit_button.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/view_models/edit_inventory_cubit/edit_inventory_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class InventoryEditForm extends StatelessWidget {
  const InventoryEditForm({super.key, this.inventory});

  final InventoryEntity? inventory;

  @override
  Widget build(BuildContext context) {
    final editInventoryCubit = context.read<EditInventoryCubit>();
    final formKey = editInventoryCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditInventoryCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editInventoryCubit.state.isUpdate || inventory?.batchId != null
                  ? InventoryTxtConst.updateInventory
                  : InventoryTxtConst.newInventory,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Inventory Bin Location input Field -------
            InventoryTextField(
              labelText: InventoryTxtConst.inventoryBinLocation,
              hintText: InventoryTxtConst.enterInventoryBinLocation,
              fieldCubit: editInventoryCubit.binLocationFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Inventory Current Stock input Field -------
            InventoryTextField(
              labelText: InventoryTxtConst.inventoryCurrentStock,
              hintText: InventoryTxtConst.enterInventoryCurrentStock,
              fieldCubit: editInventoryCubit.currentStockFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Inventory Reserved Stock input Field -------
            InventoryTextField(
              labelText: InventoryTxtConst.inventoryReservedStock,
              hintText: InventoryTxtConst.enterInventoryReservedStock,
              fieldCubit: editInventoryCubit.reservedStockFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Inventory Available Stock input Field -------
            InventoryTextField(
              labelText: InventoryTxtConst.inventoryAvailableStock,
              hintText: InventoryTxtConst.enterInventoryAvailableStock,
              fieldCubit: editInventoryCubit.availableStockFieldCubit,
            ),

            // ----- Inventory Min Stock Level input Field -------
            InventoryTextField(
              labelText: InventoryTxtConst.inventoryMinStockLevel,
              hintText: InventoryTxtConst.enterInventoryMinStockLevel,
              fieldCubit: editInventoryCubit.minStockLevelFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Inventory Reorder Quantity input Field -------
            InventoryTextField(
              labelText: InventoryTxtConst.inventoryReorderQuantity,
              hintText: InventoryTxtConst.enterInventoryReorderQuantity,
              fieldCubit: editInventoryCubit.reorderQuantityFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Inventory Branch Price input Field -------
            InventoryTextField(
              labelText: InventoryTxtConst.inventoryBranchPrice,
              hintText: InventoryTxtConst.enterInventoryBranchPrice,
              fieldCubit: editInventoryCubit.branchPriceFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Inventory Is Low Stock Switch Button -------
            AppSwitchCard(
              title: InventoryTxtConst.setInventoryIsLowStock,
              activeTxt: InventoryTxtConst.inventoryIsLowStock,
              disableTxt: InventoryTxtConst.inventoryNotIsLowStock,
              onChanged: (bool value) => context
                  .read<EditInventoryCubit>()
                  .isLowStockSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditInventoryCubit>()
                  .isLowStockSwitchCubit
                  .state
                  .value,
            ),

            // ----- Inventory Is Active Switch Button -------
            AppSwitchCard(
              title: InventoryTxtConst.setInventoryIsActive,
              activeTxt: InventoryTxtConst.inventoryIsActive,
              disableTxt: InventoryTxtConst.inventoryNotIsActive,
              onChanged: (bool value) => context
                  .read<EditInventoryCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditInventoryCubit>()
                  .isActiveSwitchCubit
                  .state
                  .value,
            ),

            // ----- Inventory Last Sold At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditInventoryCubit>().lastSoldAtFieldCubit,
              labelText: 'Select Last Sold At',
              placeholderText: 'Tap to pick Last Sold At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Inventory Last Restocked At Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditInventoryCubit>().lastRestockedAtFieldCubit,
              labelText: 'Select Last Restocked At',
              placeholderText: 'Tap to pick Last Restocked At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            InventoryFormSubmitButton(inventoryId: inventory?.batchId),
          ],
        ),
      ),
    );
  }
}
