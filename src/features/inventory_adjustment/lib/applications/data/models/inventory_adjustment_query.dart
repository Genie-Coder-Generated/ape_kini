import 'package:equatable/equatable.dart';

class InventoryAdjustmentQuery extends Equatable {
  final String? inventoryAdjustmentId;

  final String? shopId;

  const InventoryAdjustmentQuery({
    this.inventoryAdjustmentId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        inventoryAdjustmentId,
        shopId,
      ];
}
