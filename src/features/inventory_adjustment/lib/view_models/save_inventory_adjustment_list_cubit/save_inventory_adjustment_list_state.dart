part of 'save_inventory_adjustment_list_cubit.dart';

abstract class SaveInventoryAdjustmentListState extends Equatable {
  const SaveInventoryAdjustmentListState();
}

class SaveInventoryAdjustmentListInitial
    extends SaveInventoryAdjustmentListState {
  @override
  List<Object> get props => [];
}

class InventoryAdjustmentSaving extends SaveInventoryAdjustmentListState {
  @override
  List<Object?> get props => [];
}

class InventoryAdjustmentSaved extends SaveInventoryAdjustmentListState {
  final String? inventoryAdjustmentId;

  const InventoryAdjustmentSaved({this.inventoryAdjustmentId});
  @override
  List<Object?> get props => [inventoryAdjustmentId];
}

class InventoryAdjustmentListSaving extends SaveInventoryAdjustmentListState {
  @override
  List<Object?> get props => [];
}

class InventoryAdjustmentListSaved extends SaveInventoryAdjustmentListState {
  @override
  List<Object?> get props => [];
}

class InventoryAdjustmentSavingFailed extends SaveInventoryAdjustmentListState {
  final String message;

  const InventoryAdjustmentSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class InventoryAdjustmentSubmissionFailed
    extends SaveInventoryAdjustmentListState {
  final String message;

  const InventoryAdjustmentSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
