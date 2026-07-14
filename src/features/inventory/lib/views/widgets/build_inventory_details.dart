import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/view_models/inventory_selection_cubit/inventory_selection_cubit.dart';
import 'package:inventory/view_models/edit_inventory_cubit/edit_inventory_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:inventory/constants/inventory_txt_const.dart';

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

class BuildInventoryDetails extends StatelessWidget {
  const BuildInventoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InventorySelectionCubit, InventorySelectionState>(
      builder: (context, state) {
        if (state is InventorySelected) {
          final InventoryEntity inventory = state.inventoryEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Inventory BinLocation Info -------
              Text(inventory.binLocation ?? 'No binLocation Available',
                  style: AppTextStyles.titleLarge),

              // ----- Inventory CurrentStock Info -------
              Text(inventory.currentStock.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Inventory ReservedStock Info -------
              Text(inventory.reservedStock.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Inventory AvailableStock Info -------
              Text(inventory.availableStock.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Inventory MinStockLevel Info -------
              Text(inventory.minStockLevel.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Inventory ReorderQuantity Info -------
              Text(inventory.reorderQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Inventory BranchPrice Info -------
              Text(inventory.branchPrice.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Inventory IsLowStock Switch Button -------
              AppSwitchCard(
                title: InventoryTxtConst.setInventoryIsLowStock,
                activeTxt: InventoryTxtConst.inventoryIsLowStock,
                disableTxt: InventoryTxtConst.inventoryNotIsLowStock,
                onChanged: (bool isLowStock) => context
                    .read<EditInventoryCubit>()
                    .isLowStockSwitchCubit
                    .onChanged(isLowStock),
                initSwitched: context
                    .read<EditInventoryCubit>()
                    .isLowStockSwitchCubit
                    .state
                    .value,
              ),

              // ----- Inventory IsActive Switch Button -------
              AppSwitchCard(
                title: InventoryTxtConst.setInventoryIsActive,
                activeTxt: InventoryTxtConst.inventoryIsActive,
                disableTxt: InventoryTxtConst.inventoryNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditInventoryCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditInventoryCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),

              // ----- Inventory LastSoldAt Date Time Picker -------
              // ---- todo! make InventoryDatePicker widget
              AppDatePicker(
                cubit: context.read<EditInventoryCubit>().lastSoldAtFieldCubit,
                labelText: 'Select Last Sold At',
                placeholderText: 'Tap to pick Last Sold At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Inventory LastRestockedAt Date Time Picker -------
              // ---- todo! make InventoryDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditInventoryCubit>()
                    .lastRestockedAtFieldCubit,
                labelText: 'Select Last Restocked At',
                placeholderText: 'Tap to pick Last Restocked At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No inventory selected.');
        }
      },
    );
  }
}
