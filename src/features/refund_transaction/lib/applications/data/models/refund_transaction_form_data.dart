import 'package:equatable/equatable.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';

class RefundTransactionFormData extends Equatable {
  final RefundTransactionEntity refundTransactionEntity;

  final String shopId;
  final String branchId;

  const RefundTransactionFormData({
    required this.refundTransactionEntity,
    required this.shopId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [
        refundTransactionEntity,
        shopId,
        branchId,
      ];
}
