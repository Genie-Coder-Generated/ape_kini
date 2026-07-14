import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_selection_cubit/inventory_adjustment_selection_cubit.dart';
import 'package:inventory_adjustment/view_models/edit_inventory_adjustment_cubit/edit_inventory_adjustment_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildInventoryAdjustmentDetails extends StatelessWidget {
  const BuildInventoryAdjustmentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InventoryAdjustmentSelectionCubit,
        InventoryAdjustmentSelectionState>(
      builder: (context, state) {
        if (state is InventoryAdjustmentSelected) {
          final InventoryAdjustmentEntity inventoryAdjustment =
              state.inventoryAdjustmentEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- InventoryAdjustment VariantName Info -------
              Text(
                  inventoryAdjustment.variantName ?? 'No variantName Available',
                  style: AppTextStyles.titleLarge),

              // ----- InventoryAdjustment BatchNumber Info -------
              Text(
                  inventoryAdjustment.batchNumber ?? 'No batchNumber Available',
                  style: AppTextStyles.titleLarge),

              // ----- InventoryAdjustment PreviousQuantity Info -------
              Text(inventoryAdjustment.previousQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- InventoryAdjustment AdjustedQuantity Info -------
              Text(inventoryAdjustment.adjustedQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- InventoryAdjustment NewQuantity Info -------
              Text(inventoryAdjustment.newQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- InventoryAdjustment UnitCost Info -------
              Text(inventoryAdjustment.unitCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- InventoryAdjustment TotalValue Info -------
              Text(inventoryAdjustment.totalValue.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No inventoryAdjustment selected.');
        }
      },
    );
  }
}
