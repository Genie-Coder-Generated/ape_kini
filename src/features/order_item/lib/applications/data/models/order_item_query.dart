import 'package:equatable/equatable.dart';

class OrderItemQuery extends Equatable {
  final String? orderItemId;

  final String? shopId;
  final String? branchId;
  final String? orderId;

  const OrderItemQuery({
    this.orderItemId,
    this.shopId,
    this.branchId,
    this.orderId,
  });

  @override
  List<Object?> get props => [
        orderItemId,
        shopId,
        branchId,
        orderId,
      ];
}
