import 'package:equatable/equatable.dart';

class OrderItemDeleteData extends Equatable {
  final String orderItemId;

  final String shopId;
  final String branchId;
  final String orderId;
  final String? imgUrl;

  const OrderItemDeleteData(
      {required this.orderItemId,
      required this.shopId,
      required this.branchId,
      required this.orderId,
      this.imgUrl});

  @override
  List<Object?> get props => [orderItemId, shopId, branchId, orderId, imgUrl];
}
