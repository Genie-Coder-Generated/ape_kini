import 'package:equatable/equatable.dart';

class InventoryDeleteData extends Equatable {
  final String inventoryId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const InventoryDeleteData(
      {required this.inventoryId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [inventoryId, shopId, branchId, imgUrl];
}
