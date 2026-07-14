import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:sell_transaction/sell_transaction.dart';

import 'package:sell_transaction/domain/entities/sell_transaction_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate SellTransaction entity from json and to json
part 'sell_transaction_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellTransactionEntity extends Equatable {
  // todo! create your required fields

  final String? shopId;

  final String? orderId;

  final String? productId;

  final String? variantId;

  final List<SellTransactionBatchEntity>? batches;

  final String? transactionId;

  @JsonKey(defaultValue: 0)
  final double? quantityInSellingUnit;

  @JsonKey(defaultValue: 0)
  final double? quantitySoldInBaseUnit;

  @JsonKey(defaultValue: 0)
  final double? totalDiscount;

  @JsonKey(defaultValue: 0)
  final int? offerFreeQuantity;

  @JsonKey(defaultValue: 0)
  final double? vatAmount;

  @JsonKey(defaultValue: 0)
  final double? grossRevenue;

  @JsonKey(defaultValue: 0)
  final double? totalPaid;

  @JsonKey(defaultValue: 0)
  final double? totalCost;

  @JsonKey(defaultValue: 0)
  final double? profit;

  final DateTime? soldAt;

  final SellingUnitEntity? sellingUnit;

  final ProfileEntity? customer;

  final ProfileEntity? seller;

  const SellTransactionEntity({
    this.shopId,
    this.orderId,
    this.productId,
    this.variantId,
    this.batches,
    this.transactionId,
    this.quantityInSellingUnit,
    this.quantitySoldInBaseUnit,
    this.totalDiscount,
    this.offerFreeQuantity,
    this.vatAmount,
    this.grossRevenue,
    this.totalPaid,
    this.totalCost,
    this.profit,
    this.soldAt,
    this.sellingUnit,
    this.customer,
    this.seller,
  });

  SellTransactionEntity copyWith({
    String? shopId,
    String? orderId,
    String? productId,
    String? variantId,
    List<SellTransactionBatchEntity>? batches,
    String? transactionId,
    double? quantityInSellingUnit,
    double? quantitySoldInBaseUnit,
    double? totalDiscount,
    int? offerFreeQuantity,
    double? vatAmount,
    double? grossRevenue,
    double? totalPaid,
    double? totalCost,
    double? profit,
    DateTime? soldAt,
    SellingUnitEntity? sellingUnit,
    ProfileEntity? customer,
    ProfileEntity? seller,
  }) {
    return SellTransactionEntity(
      shopId: shopId ?? this.shopId,
      orderId: orderId ?? this.orderId,
      productId: productId ?? this.productId,
      variantId: variantId ?? this.variantId,
      batches: batches ?? this.batches,
      transactionId: transactionId ?? this.transactionId,
      quantityInSellingUnit:
          quantityInSellingUnit ?? this.quantityInSellingUnit,
      quantitySoldInBaseUnit:
          quantitySoldInBaseUnit ?? this.quantitySoldInBaseUnit,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      offerFreeQuantity: offerFreeQuantity ?? this.offerFreeQuantity,
      vatAmount: vatAmount ?? this.vatAmount,
      grossRevenue: grossRevenue ?? this.grossRevenue,
      totalPaid: totalPaid ?? this.totalPaid,
      totalCost: totalCost ?? this.totalCost,
      profit: profit ?? this.profit,
      soldAt: soldAt ?? this.soldAt,
      sellingUnit: sellingUnit ?? this.sellingUnit,
      customer: customer ?? this.customer,
      seller: seller ?? this.seller,
    );
  }

  factory SellTransactionEntity.fromJson(Map<String, dynamic> json) =>
      _$SellTransactionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SellTransactionEntityToJson(this);

  @override
  List<Object?> get props => [
        shopId,
        orderId,
        productId,
        variantId,
        batches,
        transactionId,
        quantityInSellingUnit,
        quantitySoldInBaseUnit,
        totalDiscount,
        offerFreeQuantity,
        vatAmount,
        grossRevenue,
        totalPaid,
        totalCost,
        profit,
        soldAt,
        sellingUnit,
        customer,
        seller,
      ];
}
