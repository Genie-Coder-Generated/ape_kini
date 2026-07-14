import 'package:batch_loss/data/enums/batch_loss_reason.dart';

import 'package:batch_loss/data/enums/batch_loss_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:batch_loss/batch_loss.dart';

// Auto generate BatchLoss entity from json and to json
part 'batch_loss_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BatchLossEntity extends Equatable {
  // todo! create your required fields

  final String? productId;

  final String? variantId;

  final String? batchId;

  final String? supplierId;

  final String? id;

  final String? supplierImgUrl;

  final String? supplierPhone;

  @JsonKey(defaultValue: 0)
  final double? quantityInBaseUnit;

  @JsonKey(defaultValue: 0)
  final double? purchaseCost;

  @JsonKey(defaultValue: 0)
  final double? refundAmount;

  @JsonKey(defaultValue: 0)
  final double? lossAmount;

  @JsonKey(defaultValue: true)
  final bool? isReturnable;

  final DateTime? expiredAt;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final BatchLossReason? batchLossReason;

  final BatchLossStatus? batchLossStatus;

  final String? note;

  final String? supplierName;

  const BatchLossEntity({
    this.productId,
    this.variantId,
    this.batchId,
    this.supplierId,
    this.id,
    this.supplierImgUrl,
    this.supplierPhone,
    this.quantityInBaseUnit,
    this.purchaseCost,
    this.refundAmount,
    this.lossAmount,
    this.isReturnable,
    this.expiredAt,
    this.createdAt,
    this.updatedAt,
    this.batchLossReason,
    this.batchLossStatus,
    this.note,
    this.supplierName,
  });

  BatchLossEntity copyWith({
    String? productId,
    String? variantId,
    String? batchId,
    String? supplierId,
    String? id,
    String? supplierImgUrl,
    String? supplierPhone,
    double? quantityInBaseUnit,
    double? purchaseCost,
    double? refundAmount,
    double? lossAmount,
    bool? isReturnable,
    DateTime? expiredAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    BatchLossReason? batchLossReason,
    BatchLossStatus? batchLossStatus,
    String? note,
    String? supplierName,
  }) {
    return BatchLossEntity(
      productId: productId ?? this.productId,
      variantId: variantId ?? this.variantId,
      batchId: batchId ?? this.batchId,
      supplierId: supplierId ?? this.supplierId,
      id: id ?? this.id,
      supplierImgUrl: supplierImgUrl ?? this.supplierImgUrl,
      supplierPhone: supplierPhone ?? this.supplierPhone,
      quantityInBaseUnit: quantityInBaseUnit ?? this.quantityInBaseUnit,
      purchaseCost: purchaseCost ?? this.purchaseCost,
      refundAmount: refundAmount ?? this.refundAmount,
      lossAmount: lossAmount ?? this.lossAmount,
      isReturnable: isReturnable ?? this.isReturnable,
      expiredAt: expiredAt ?? this.expiredAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      batchLossReason: batchLossReason ?? this.batchLossReason,
      batchLossStatus: batchLossStatus ?? this.batchLossStatus,
      note: note ?? this.note,
      supplierName: supplierName ?? this.supplierName,
    );
  }

  BatchLossEntity copyWithImageInfo({
    required BatchLossEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      supplierImgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory BatchLossEntity.fromJson(Map<String, dynamic> json) =>
      _$BatchLossEntityFromJson(json);

  Map<String, dynamic> toJson() => _$BatchLossEntityToJson(this);

  @override
  List<Object?> get props => [
        productId,
        variantId,
        batchId,
        supplierId,
        id,
        supplierImgUrl,
        supplierPhone,
        quantityInBaseUnit,
        purchaseCost,
        refundAmount,
        lossAmount,
        isReturnable,
        expiredAt,
        createdAt,
        updatedAt,
        batchLossReason,
        batchLossStatus,
        note,
        supplierName,
      ];
}
