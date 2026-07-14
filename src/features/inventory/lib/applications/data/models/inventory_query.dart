import 'package:equatable/equatable.dart';

class InventoryQuery extends Equatable {
  final String? inventoryId;

  final String? shopId;
  final String? branchId;

  const InventoryQuery({
    this.inventoryId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        inventoryId,
        shopId,
        branchId,
      ];
}
