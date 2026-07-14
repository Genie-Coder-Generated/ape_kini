import 'package:equatable/equatable.dart';
import 'package:order/domain/entities/order_entity.dart';

class OrderFormData extends Equatable {
  final OrderEntity orderEntity;

  final String shopId;
  final String branchId;

  const OrderFormData({
    required this.orderEntity,
    required this.shopId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [
        orderEntity,
        shopId,
        branchId,
      ];
}
