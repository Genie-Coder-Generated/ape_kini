import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:inventory/inventory.dart';
import 'package:inventory/utils/search_inventories.dart';

part 'inventory_search_state.dart';

class InventorySearchCubit extends Cubit<InventorySearchState> {
  InventorySearchCubit({required this.inventoryListCubit})
      : super(InventorySearchInitial());

  final InventoryListCubit inventoryListCubit;

  Future<void> filterInventories(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('InventorySearchCubit | filterInventories | query: $query');

    // Check if the Inventory list is available in the InventoryListLoaded state
    if (inventoryListCubit.state is InventoryListLoaded) {
      final List<InventoryEntity> allInventories =
          (inventoryListCubit.state as InventoryListLoaded).inventoryList;

      // Perform the search
      final inventorySearchList =
          searchInventories(allInventories: allInventories, query: query);

      emit(InventorySearchListLoaded(inventorySearchList: inventorySearchList));
    }
  }
}
