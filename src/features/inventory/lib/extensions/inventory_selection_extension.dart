import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/view_models/inventory_selection_cubit/inventory_selection_cubit.dart';

extension InventorySelectionExtension on InventorySelectionCubit {
  InventoryEntity? get selectedInventory {
    final state = this.state;
    return state is InventorySelected ? state.inventoryEntity : null;
  }
}
