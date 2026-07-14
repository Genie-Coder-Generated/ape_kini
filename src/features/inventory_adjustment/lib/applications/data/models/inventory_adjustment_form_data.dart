import 'package:equatable/equatable.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';

class InventoryAdjustmentFormData extends Equatable {
  final InventoryAdjustmentEntity inventoryAdjustmentEntity;

  final String shopId;

  const InventoryAdjustmentFormData({
    required this.inventoryAdjustmentEntity,
    required this.shopId,
  });

  @override
  List<Object?> get props => [
        inventoryAdjustmentEntity,
        shopId,
      ];
}
