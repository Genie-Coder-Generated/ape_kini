import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<InventoryEntity> searchInventories({
  required List<InventoryEntity> allInventories,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allInventories;
  }

  return allInventories.filter([
    (inventory) => inventory.productId,
    (inventory) => inventory.batchId,
    (inventory) => inventory.binLocation,
  ], query);
}
