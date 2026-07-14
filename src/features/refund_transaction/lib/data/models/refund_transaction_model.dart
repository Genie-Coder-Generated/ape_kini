import 'package:refund_transaction/data/enums/refund_reason.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
// import 'package:refund_transaction/refund_transaction.dart';

import 'package:refund_transaction/domain/entities/refund_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate RefundTransaction entity from json and to json
part 'refund_transaction_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RefundTransactionModel extends RefundTransactionEntity {
  const RefundTransactionModel({
    super.sellTransactionId,
    super.orderId,
    super.productId,
    super.variantId,
    super.batches,
    super.customerId,
    super.sellerId,
    super.refundId,
    super.quantityRefundedInSellingUnit,
    super.quantityRefundedInBaseUnit,
    super.refundSubtotal,
    super.refundDiscount,
    super.refundVat,
    super.refundAmount,
    super.profitReversed,
    super.isRestocked,
    super.refundedAt,
    super.sellingUnit,
    super.refundReason,
    super.comment,
  });

  factory RefundTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$RefundTransactionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RefundTransactionModelToJson(this);
}
