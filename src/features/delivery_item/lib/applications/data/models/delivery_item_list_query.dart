import 'package:equatable/equatable.dart';

class DeliveryItemListQuery extends Equatable {
  final String? shopId;
  final String? branchId;
  final String? deliveryId;

  const DeliveryItemListQuery({
    this.shopId,
    this.branchId,
    this.deliveryId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
        deliveryId,
      ];
}
