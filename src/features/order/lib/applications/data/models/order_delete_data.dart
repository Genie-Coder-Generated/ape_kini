import 'package:equatable/equatable.dart';

class OrderDeleteData extends Equatable {
  final String orderId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const OrderDeleteData(
      {required this.orderId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [orderId, shopId, branchId, imgUrl];
}
