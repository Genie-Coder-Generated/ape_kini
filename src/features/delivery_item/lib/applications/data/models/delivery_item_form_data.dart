import 'package:equatable/equatable.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';

class DeliveryItemFormData extends Equatable {
  final DeliveryItemEntity deliveryItemEntity;

  final String shopId;
  final String branchId;
  final String deliveryId;

  const DeliveryItemFormData({
    required this.deliveryItemEntity,
    required this.shopId,
    required this.branchId,
    required this.deliveryId,
  });

  @override
  List<Object?> get props => [
        deliveryItemEntity,
        shopId,
        branchId,
        deliveryId,
      ];
}
