import 'package:json_annotation/json_annotation.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
// import 'package:sell_transaction/sell_transaction.dart';

import 'package:sell_transaction/domain/entities/sell_transaction_batch_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SellTransaction entity from json and to json
part 'sell_transaction_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellTransactionModel extends SellTransactionEntity {
  const SellTransactionModel({
    super.shopId,
    super.orderId,
    super.productId,
    super.variantId,
    super.batches,
    super.transactionId,
    super.quantityInSellingUnit,
    super.quantitySoldInBaseUnit,
    super.totalDiscount,
    super.offerFreeQuantity,
    super.vatAmount,
    super.grossRevenue,
    super.totalPaid,
    super.totalCost,
    super.profit,
    super.soldAt,
    super.sellingUnit,
    super.customer,
    super.seller,
  });

  factory SellTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$SellTransactionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SellTransactionModelToJson(this);
}
