import 'package:equatable/equatable.dart';

class DeliveryItemQuery extends Equatable {
  final String? deliveryItemId;

  final String? shopId;
  final String? branchId;
  final String? deliveryId;

  const DeliveryItemQuery({
    this.deliveryItemId,
    this.shopId,
    this.branchId,
    this.deliveryId,
  });

  @override
  List<Object?> get props => [
        deliveryItemId,
        shopId,
        branchId,
        deliveryId,
      ];
}
