import 'package:flutter/material.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/views/widgets/inventory_adjustment_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class InventoryAdjustmentDetailsListBuilder extends StatelessWidget {
  const InventoryAdjustmentDetailsListBuilder(
      {super.key, required this.inventoryAdjustments});

  final List<InventoryAdjustmentEntity> inventoryAdjustments;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<
        InventoryAdjustmentEntity>(
      child: Column(
        children: inventoryAdjustments
            .map((InventoryAdjustmentEntity inventoryAdjustment) =>
                InventoryAdjustmentDetailsListItem(
                    inventoryAdjustment: inventoryAdjustment))
            .toList(),
      ),
    );
  }
}
