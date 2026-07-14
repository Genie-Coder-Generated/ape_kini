part of 'inventory_adjustment_list_cubit.dart';

abstract class InventoryAdjustmentListState extends Equatable {
  const InventoryAdjustmentListState();
}

class InventoryAdjustmentListInitial extends InventoryAdjustmentListState {
  @override
  List<Object> get props => [];
}

class InventoryAdjustmentListLoading extends InventoryAdjustmentListState {
  @override
  List<Object?> get props => [];
}

class InventoryAdjustmentListEmpty extends InventoryAdjustmentListState {
  @override
  List<Object> get props => [];
}

class InventoryAdjustmentListLoaded extends InventoryAdjustmentListState {
  final List<InventoryAdjustmentEntity> inventoryAdjustmentList;

  const InventoryAdjustmentListLoaded({required this.inventoryAdjustmentList});

  @override
  List<Object> get props => [inventoryAdjustmentList];
}

class InventoryAdjustmentListLoadingFailed
    extends InventoryAdjustmentListState {
  final String message;

  const InventoryAdjustmentListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
