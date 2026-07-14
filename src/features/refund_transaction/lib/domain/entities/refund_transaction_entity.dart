import 'package:refund_transaction/data/enums/refund_reason.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:refund_transaction/refund_transaction.dart';

import 'package:refund_transaction/domain/entities/refund_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

// Auto generate RefundTransaction entity from json and to json
part 'refund_transaction_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RefundTransactionEntity extends Equatable {
  // todo! create your required fields

  final String? sellTransactionId;

  final String? orderId;

  final String? productId;

  final String? variantId;

  final List<RefundBatchEntity>? batches;

  final String? customerId;

  final String? sellerId;

  final String? refundId;

  @JsonKey(defaultValue: 0)
  final double? quantityRefundedInSellingUnit;

  @JsonKey(defaultValue: 0)
  final double? quantityRefundedInBaseUnit;

  @JsonKey(defaultValue: 0)
  final double? refundSubtotal;

  @JsonKey(defaultValue: 0)
  final double? refundDiscount;

  @JsonKey(defaultValue: 0)
  final double? refundVat;

  @JsonKey(defaultValue: 0)
  final double? refundAmount;

  @JsonKey(defaultValue: 0)
  final double? profitReversed;

  @JsonKey(defaultValue: true)
  final bool? isRestocked;

  final DateTime? refundedAt;

  final SellingUnitEntity? sellingUnit;

  final RefundReason? refundReason;

  final String? comment;

  const RefundTransactionEntity({
    this.sellTransactionId,
    this.orderId,
    this.productId,
    this.variantId,
    this.batches,
    this.customerId,
    this.sellerId,
    this.refundId,
    this.quantityRefundedInSellingUnit,
    this.quantityRefundedInBaseUnit,
    this.refundSubtotal,
    this.refundDiscount,
    this.refundVat,
    this.refundAmount,
    this.profitReversed,
    this.isRestocked,
    this.refundedAt,
    this.sellingUnit,
    this.refundReason,
    this.comment,
  });

  RefundTransactionEntity copyWith({
    String? sellTransactionId,
    String? orderId,
    String? productId,
    String? variantId,
    List<RefundBatchEntity>? batches,
    String? customerId,
    String? sellerId,
    String? refundId,
    double? quantityRefundedInSellingUnit,
    double? quantityRefundedInBaseUnit,
    double? refundSubtotal,
    double? refundDiscount,
    double? refundVat,
    double? refundAmount,
    double? profitReversed,
    bool? isRestocked,
    DateTime? refundedAt,
    SellingUnitEntity? sellingUnit,
    RefundReason? refundReason,
    String? comment,
  }) {
    return RefundTransactionEntity(
      sellTransactionId: sellTransactionId ?? this.sellTransactionId,
      orderId: orderId ?? this.orderId,
      productId: productId ?? this.productId,
      variantId: variantId ?? this.variantId,
      batches: batches ?? this.batches,
      customerId: customerId ?? this.customerId,
      sellerId: sellerId ?? this.sellerId,
      refundId: refundId ?? this.refundId,
      quantityRefundedInSellingUnit:
          quantityRefundedInSellingUnit ?? this.quantityRefundedInSellingUnit,
      quantityRefundedInBaseUnit:
          quantityRefundedInBaseUnit ?? this.quantityRefundedInBaseUnit,
      refundSubtotal: refundSubtotal ?? this.refundSubtotal,
      refundDiscount: refundDiscount ?? this.refundDiscount,
      refundVat: refundVat ?? this.refundVat,
      refundAmount: refundAmount ?? this.refundAmount,
      profitReversed: profitReversed ?? this.profitReversed,
      isRestocked: isRestocked ?? this.isRestocked,
      refundedAt: refundedAt ?? this.refundedAt,
      sellingUnit: sellingUnit ?? this.sellingUnit,
      refundReason: refundReason ?? this.refundReason,
      comment: comment ?? this.comment,
    );
  }

  factory RefundTransactionEntity.fromJson(Map<String, dynamic> json) =>
      _$RefundTransactionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$RefundTransactionEntityToJson(this);

  @override
  List<Object?> get props => [
        sellTransactionId,
        orderId,
        productId,
        variantId,
        batches,
        customerId,
        sellerId,
        refundId,
        quantityRefundedInSellingUnit,
        quantityRefundedInBaseUnit,
        refundSubtotal,
        refundDiscount,
        refundVat,
        refundAmount,
        profitReversed,
        isRestocked,
        refundedAt,
        sellingUnit,
        refundReason,
        comment,
      ];
}
