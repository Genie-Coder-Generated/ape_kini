import 'package:equatable/equatable.dart';

class RefundTransactionQuery extends Equatable {
  final String? refundTransactionId;

  final String? shopId;
  final String? branchId;

  const RefundTransactionQuery({
    this.refundTransactionId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        refundTransactionId,
        shopId,
        branchId,
      ];
}
