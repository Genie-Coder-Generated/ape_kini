import 'package:equatable/equatable.dart';

class DeliveryQuery extends Equatable {
  final String? deliveryId;

  final String? shopId;
  final String? branchId;

  const DeliveryQuery({
    this.deliveryId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        deliveryId,
        shopId,
        branchId,
      ];
}
