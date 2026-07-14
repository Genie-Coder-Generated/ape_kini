import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_adjustment/view_models/edit_inventory_adjustment_cubit/edit_inventory_adjustment_cubit.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_selection_cubit/inventory_adjustment_selection_cubit.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/views/widgets/inventory_adjustment_edit_form.dart';

class InventoryAdjustmentEditScreen extends StatelessWidget {
  const InventoryAdjustmentEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InventoryAdjustmentSelectionCubit,
        InventoryAdjustmentSelectionState>(
      builder: (context, state) {
        final InventoryAdjustmentEntity? inventoryAdjustment =
            _getSelectedInventoryAdjustment(state);

        return WidgetInitializer<InventoryAdjustmentEntity?>(
          args: inventoryAdjustment,
          onInit: (entity) =>
              context.read<EditInventoryAdjustmentCubit>().initialize(entity),
          // InventoryAdjustment Edit Form to Add or Update InventoryAdjustment Info
          child: InventoryAdjustmentEditForm(
              inventoryAdjustment: inventoryAdjustment),
        );
      },
    );
  }

  InventoryAdjustmentEntity? _getSelectedInventoryAdjustment(
      InventoryAdjustmentSelectionState state) {
    return state is InventoryAdjustmentSelected
        ? state.inventoryAdjustmentEntity
        : null;
  }
}
