import 'package:equatable/equatable.dart';

class DeliveryDeleteImage extends Equatable {
  final String? deliveryId;

  final String shopId;
  final String branchId;

  final String? imgUrl;

  const DeliveryDeleteImage(
      {this.deliveryId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [deliveryId, shopId, branchId, imgUrl];
}
