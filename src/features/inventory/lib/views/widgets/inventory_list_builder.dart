import 'package:flutter/material.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:inventory/views/widgets/inventory_list_item.dart';

class InventoryListBuilder extends StatelessWidget {
  const InventoryListBuilder({super.key, required this.inventories});

  final List<InventoryEntity> inventories;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<InventoryEntity>(
      listData: inventories,
      child: (InventoryEntity inventory) =>
          InventoryListItem(inventory: inventory),
    );
  }
}
