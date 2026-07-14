import 'package:refund_transaction/data/models/refund_transaction_model.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';

extension RefundTransactionModelToEntity on RefundTransactionModel {
  RefundTransactionEntity toEntity() {
    return RefundTransactionEntity(
        sellTransactionId: sellTransactionId,
        orderId: orderId,
        productId: productId,
        variantId: variantId,
        batches: batches,
        customerId: customerId,
        sellerId: sellerId,
        refundId: refundId,
        quantityRefundedInSellingUnit: quantityRefundedInSellingUnit,
        quantityRefundedInBaseUnit: quantityRefundedInBaseUnit,
        refundSubtotal: refundSubtotal,
        refundDiscount: refundDiscount,
        refundVat: refundVat,
        refundAmount: refundAmount,
        profitReversed: profitReversed,
        isRestocked: isRestocked,
        refundedAt: refundedAt,
        sellingUnit: sellingUnit,
        refundReason: refundReason,
        comment: comment);
  }
}

extension RefundTransactionEntityToModel on RefundTransactionEntity {
  RefundTransactionModel toModel() {
    return RefundTransactionModel(
        sellTransactionId: sellTransactionId,
        orderId: orderId,
        productId: productId,
        variantId: variantId,
        batches: batches,
        customerId: customerId,
        sellerId: sellerId,
        refundId: refundId,
        quantityRefundedInSellingUnit: quantityRefundedInSellingUnit,
        quantityRefundedInBaseUnit: quantityRefundedInBaseUnit,
        refundSubtotal: refundSubtotal,
        refundDiscount: refundDiscount,
        refundVat: refundVat,
        refundAmount: refundAmount,
        profitReversed: profitReversed,
        isRestocked: isRestocked,
        refundedAt: refundedAt,
        sellingUnit: sellingUnit,
        refundReason: refundReason,
        comment: comment);
  }
}
