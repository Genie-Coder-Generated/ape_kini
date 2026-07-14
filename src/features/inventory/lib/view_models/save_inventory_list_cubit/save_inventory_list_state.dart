part of 'save_inventory_list_cubit.dart';

abstract class SaveInventoryListState extends Equatable {
  const SaveInventoryListState();
}

class SaveInventoryListInitial extends SaveInventoryListState {
  @override
  List<Object> get props => [];
}

class InventorySaving extends SaveInventoryListState {
  @override
  List<Object?> get props => [];
}

class InventorySaved extends SaveInventoryListState {
  final String? inventoryId;

  const InventorySaved({this.inventoryId});
  @override
  List<Object?> get props => [inventoryId];
}

class InventoryListSaving extends SaveInventoryListState {
  @override
  List<Object?> get props => [];
}

class InventoryListSaved extends SaveInventoryListState {
  @override
  List<Object?> get props => [];
}

class InventorySavingFailed extends SaveInventoryListState {
  final String message;

  const InventorySavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class InventorySubmissionFailed extends SaveInventoryListState {
  final String message;

  const InventorySubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
