import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:batch_loss/batch_loss.dart';

// Auto generate BatchLoss entity from json and to json
part 'supplier_return_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierReturnEntity extends Equatable {
  // todo! create your required fields

  final String? returnId;

  final String? shopId;

  final String? supplierId;

  final String? productId;

  final String? batchId;

  @JsonKey(defaultValue: 0)
  final double? returnedQuantityInBaseUnit;

  @JsonKey(defaultValue: 0)
  final double? refundAmountExpected;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? returnedAt;

  final String? reason;

  @JsonKey(defaultValue: true)
  final bool? acceptedBySupplier;

  const SupplierReturnEntity({
    this.returnId,
    this.shopId,
    this.supplierId,
    this.productId,
    this.batchId,
    this.returnedQuantityInBaseUnit,
    this.refundAmountExpected,
    this.returnedAt,
    this.reason,
    this.acceptedBySupplier,
  });

  SupplierReturnEntity copyWith({
    String? returnId,
    String? shopId,
    String? supplierId,
    String? productId,
    String? batchId,
    double? returnedQuantityInBaseUnit,
    double? refundAmountExpected,
    DateTime? returnedAt,
    String? reason,
    bool? acceptedBySupplier,
  }) {
    return SupplierReturnEntity(
      returnId: returnId ?? this.returnId,
      shopId: shopId ?? this.shopId,
      supplierId: supplierId ?? this.supplierId,
      productId: productId ?? this.productId,
      batchId: batchId ?? this.batchId,
      returnedQuantityInBaseUnit:
          returnedQuantityInBaseUnit ?? this.returnedQuantityInBaseUnit,
      refundAmountExpected: refundAmountExpected ?? this.refundAmountExpected,
      returnedAt: returnedAt ?? this.returnedAt,
      reason: reason ?? this.reason,
      acceptedBySupplier: acceptedBySupplier ?? this.acceptedBySupplier,
    );
  }

  factory SupplierReturnEntity.fromJson(Map<String, dynamic> json) =>
      _$SupplierReturnEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierReturnEntityToJson(this);

  @override
  List<Object?> get props => [
        returnId,
        shopId,
        supplierId,
        productId,
        batchId,
        returnedQuantityInBaseUnit,
        refundAmountExpected,
        returnedAt,
        reason,
        acceptedBySupplier,
      ];
}
