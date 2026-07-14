import 'package:flutter/material.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/views/widgets/inventory_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class InventoryDetailsListBuilder extends StatelessWidget {
  const InventoryDetailsListBuilder({super.key, required this.inventories});

  final List<InventoryEntity> inventories;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<InventoryEntity>(
      child: Column(
        children: inventories
            .map((InventoryEntity inventory) =>
                InventoryDetailsListItem(inventory: inventory))
            .toList(),
      ),
    );
  }
}
