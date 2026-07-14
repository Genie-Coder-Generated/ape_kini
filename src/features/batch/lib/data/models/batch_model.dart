import 'package:json_annotation/json_annotation.dart';
import 'package:batch/domain/entities/batch_entity.dart';
// import 'package:batch/batch.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Batch entity from json and to json
part 'batch_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BatchModel extends BatchEntity {
  const BatchModel({
    super.productId,
    super.batchId,
    super.purchaseQuantity,
    super.purchaseCostTotal,
    super.vatAmount,
    super.transportCost,
    super.handlingCost,
    super.totalCost,
    super.purchaseCostPerUnit,
    super.baseUnitCost,
    super.purchaseQuantityInBaseUnit,
    super.remainingQuantityInBaseUnit,
    super.expiredDate,
    super.lastSoldAt,
    super.purchaseAt,
    super.purchaseUnit,
  });

  factory BatchModel.fromJson(Map<String, dynamic> json) =>
      _$BatchModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BatchModelToJson(this);
}
