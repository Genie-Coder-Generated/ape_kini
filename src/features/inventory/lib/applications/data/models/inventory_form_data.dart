import 'package:equatable/equatable.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';

class InventoryFormData extends Equatable {
  final InventoryEntity inventoryEntity;

  final String shopId;
  final String branchId;

  const InventoryFormData({
    required this.inventoryEntity,
    required this.shopId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [
        inventoryEntity,
        shopId,
        branchId,
      ];
}
