part of 'inventory_list_cubit.dart';

abstract class InventoryListState extends Equatable {
  const InventoryListState();
}

class InventoryListInitial extends InventoryListState {
  @override
  List<Object> get props => [];
}

class InventoryListLoading extends InventoryListState {
  @override
  List<Object?> get props => [];
}

class InventoryListEmpty extends InventoryListState {
  @override
  List<Object> get props => [];
}

class InventoryListLoaded extends InventoryListState {
  final List<InventoryEntity> inventoryList;

  const InventoryListLoaded({required this.inventoryList});

  @override
  List<Object> get props => [inventoryList];
}

class InventoryListLoadingFailed extends InventoryListState {
  final String message;

  const InventoryListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
