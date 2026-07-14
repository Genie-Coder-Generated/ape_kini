import 'package:flutter/material.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:inventory_adjustment/views/widgets/inventory_adjustment_list_item.dart';

class InventoryAdjustmentListBuilder extends StatelessWidget {
  const InventoryAdjustmentListBuilder(
      {super.key, required this.inventoryAdjustments});

  final List<InventoryAdjustmentEntity> inventoryAdjustments;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<InventoryAdjustmentEntity>(
      listData: inventoryAdjustments,
      child: (InventoryAdjustmentEntity inventoryAdjustment) =>
          InventoryAdjustmentListItem(inventoryAdjustment: inventoryAdjustment),
    );
  }
}
