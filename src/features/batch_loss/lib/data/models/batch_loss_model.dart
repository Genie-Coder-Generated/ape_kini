import 'package:batch_loss/data/enums/batch_loss_reason.dart';

import 'package:batch_loss/data/enums/batch_loss_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
// import 'package:batch_loss/batch_loss.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate BatchLoss entity from json and to json
part 'batch_loss_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BatchLossModel extends BatchLossEntity {
  const BatchLossModel({
    super.productId,
    super.variantId,
    super.batchId,
    super.supplierId,
    super.id,
    super.supplierImgUrl,
    super.supplierPhone,
    super.quantityInBaseUnit,
    super.purchaseCost,
    super.refundAmount,
    super.lossAmount,
    super.isReturnable,
    super.expiredAt,
    super.createdAt,
    super.updatedAt,
    super.batchLossReason,
    super.batchLossStatus,
    super.note,
    super.supplierName,
  });

  factory BatchLossModel.fromJson(Map<String, dynamic> json) =>
      _$BatchLossModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BatchLossModelToJson(this);
}
