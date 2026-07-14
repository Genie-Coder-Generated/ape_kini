part of 'inventory_adjustment_selection_cubit.dart';

abstract class InventoryAdjustmentSelectionState extends Equatable {
  const InventoryAdjustmentSelectionState();
}

class InventoryAdjustmentSelectInitial
    extends InventoryAdjustmentSelectionState {
  @override
  List<Object> get props => [];
}

class InventoryAdjustmentSelected extends InventoryAdjustmentSelectionState {
  final InventoryAdjustmentEntity inventoryAdjustmentEntity;

  const InventoryAdjustmentSelected(this.inventoryAdjustmentEntity);

  @override
  List<Object> get props => [inventoryAdjustmentEntity];
}

class InventoryAdjustmentUnSelect extends InventoryAdjustmentSelectionState {
  @override
  List<Object> get props => [];
}
