import 'package:equatable/equatable.dart';

class OrderQuery extends Equatable {
  final String? orderId;

  final String? shopId;
  final String? branchId;

  const OrderQuery({
    this.orderId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        orderId,
        shopId,
        branchId,
      ];
}
