import 'package:equatable/equatable.dart';

class OrderItemListQuery extends Equatable {
  final String? shopId;
  final String? branchId;
  final String? orderId;

  const OrderItemListQuery({
    this.shopId,
    this.branchId,
    this.orderId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
        orderId,
      ];
}
