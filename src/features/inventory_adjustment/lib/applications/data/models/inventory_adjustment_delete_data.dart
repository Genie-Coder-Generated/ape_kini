import 'package:equatable/equatable.dart';

class InventoryAdjustmentDeleteData extends Equatable {
  final String inventoryAdjustmentId;

  final String shopId;
  final String? imgUrl;

  const InventoryAdjustmentDeleteData(
      {required this.inventoryAdjustmentId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [inventoryAdjustmentId, shopId, imgUrl];
}
