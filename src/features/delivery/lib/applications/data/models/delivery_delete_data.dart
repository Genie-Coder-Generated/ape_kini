import 'package:equatable/equatable.dart';

class DeliveryDeleteData extends Equatable {
  final String deliveryId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const DeliveryDeleteData(
      {required this.deliveryId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [deliveryId, shopId, branchId, imgUrl];
}
