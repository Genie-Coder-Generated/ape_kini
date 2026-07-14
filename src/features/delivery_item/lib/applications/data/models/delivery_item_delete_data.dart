import 'package:equatable/equatable.dart';

class DeliveryItemDeleteData extends Equatable {
  final String deliveryItemId;

  final String shopId;
  final String branchId;
  final String deliveryId;
  final String? imgUrl;

  const DeliveryItemDeleteData(
      {required this.deliveryItemId,
      required this.shopId,
      required this.branchId,
      required this.deliveryId,
      this.imgUrl});

  @override
  List<Object?> get props =>
      [deliveryItemId, shopId, branchId, deliveryId, imgUrl];
}
