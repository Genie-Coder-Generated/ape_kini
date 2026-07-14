import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/view_models/edit_inventory_cubit/edit_inventory_cubit.dart';
import 'package:inventory/view_models/inventory_selection_cubit/inventory_selection_cubit.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/views/widgets/inventory_edit_form.dart';

class InventoryEditScreen extends StatelessWidget {
  const InventoryEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InventorySelectionCubit, InventorySelectionState>(
      builder: (context, state) {
        final InventoryEntity? inventory = _getSelectedInventory(state);

        return WidgetInitializer<InventoryEntity?>(
          args: inventory,
          onInit: (entity) =>
              context.read<EditInventoryCubit>().initialize(entity),
          // Inventory Edit Form to Add or Update Inventory Info
          child: InventoryEditForm(inventory: inventory),
        );
      },
    );
  }

  InventoryEntity? _getSelectedInventory(InventorySelectionState state) {
    return state is InventorySelected ? state.inventoryEntity : null;
  }
}
