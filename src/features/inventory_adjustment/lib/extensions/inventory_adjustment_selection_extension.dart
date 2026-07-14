import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/view_models/inventory_adjustment_selection_cubit/inventory_adjustment_selection_cubit.dart';

extension InventoryAdjustmentSelectionExtension
    on InventoryAdjustmentSelectionCubit {
  InventoryAdjustmentEntity? get selectedInventoryAdjustment {
    final state = this.state;
    return state is InventoryAdjustmentSelected
        ? state.inventoryAdjustmentEntity
        : null;
  }
}
