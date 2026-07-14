import 'package:equatable/equatable.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';

class OrderItemFormData extends Equatable {
  final OrderItemEntity orderItemEntity;

  final String shopId;
  final String branchId;
  final String orderId;

  const OrderItemFormData({
    required this.orderItemEntity,
    required this.shopId,
    required this.branchId,
    required this.orderId,
  });

  @override
  List<Object?> get props => [
        orderItemEntity,
        shopId,
        branchId,
        orderId,
      ];
}
