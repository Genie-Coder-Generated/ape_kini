import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<RefundTransactionEntity> searchRefundTransactions({
  required List<RefundTransactionEntity> allRefundTransactions,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allRefundTransactions;
  }

  return allRefundTransactions.filter([
    (refundTransaction) => refundTransaction.sellTransactionId,
    (refundTransaction) => refundTransaction.orderId,
    (refundTransaction) => refundTransaction.productId,
    (refundTransaction) => refundTransaction.variantId,
    (refundTransaction) => refundTransaction.customerId,
    (refundTransaction) => refundTransaction.sellerId,
    (refundTransaction) => refundTransaction.refundId,
    (refundTransaction) => refundTransaction.comment,
  ], query);
}
