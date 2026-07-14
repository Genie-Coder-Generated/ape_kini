part of 'inventory_search_cubit.dart';

abstract class InventorySearchState extends Equatable {
  const InventorySearchState();
}

class InventorySearchInitial extends InventorySearchState {
  @override
  List<Object> get props => [];
}

class InventorySearchListLoaded extends InventorySearchState {
  final List<InventoryEntity> inventorySearchList;

  const InventorySearchListLoaded({required this.inventorySearchList});

  @override
  List<Object> get props => [inventorySearchList];
}
