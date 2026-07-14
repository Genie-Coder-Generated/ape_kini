import 'package:equatable/equatable.dart';

class RefundTransactionDeleteData extends Equatable {
  final String refundTransactionId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const RefundTransactionDeleteData(
      {required this.refundTransactionId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [refundTransactionId, shopId, branchId, imgUrl];
}
