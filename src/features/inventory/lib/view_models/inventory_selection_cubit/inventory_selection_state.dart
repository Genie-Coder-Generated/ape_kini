part of 'inventory_selection_cubit.dart';

abstract class InventorySelectionState extends Equatable {
  const InventorySelectionState();
}

class InventorySelectInitial extends InventorySelectionState {
  @override
  List<Object> get props => [];
}

class InventorySelected extends InventorySelectionState {
  final InventoryEntity inventoryEntity;

  const InventorySelected(this.inventoryEntity);

  @override
  List<Object> get props => [inventoryEntity];
}

class InventoryUnSelect extends InventorySelectionState {
  @override
  List<Object> get props => [];
}
