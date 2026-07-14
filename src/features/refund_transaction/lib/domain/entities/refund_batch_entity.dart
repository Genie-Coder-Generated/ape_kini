import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:refund_transaction/refund_transaction.dart';

// Auto generate RefundTransaction entity from json and to json
part 'refund_batch_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RefundBatchEntity extends Equatable {
  // todo! create your required fields

  final String? batchId;

  @JsonKey(defaultValue: 0)
  final double? quantityInBaseUnit;

  @JsonKey(defaultValue: 0)
  final double? batchBaseUnitCost;

  const RefundBatchEntity({
    this.batchId,
    this.quantityInBaseUnit,
    this.batchBaseUnitCost,
  });

  RefundBatchEntity copyWith({
    String? batchId,
    double? quantityInBaseUnit,
    double? batchBaseUnitCost,
  }) {
    return RefundBatchEntity(
      batchId: batchId ?? this.batchId,
      quantityInBaseUnit: quantityInBaseUnit ?? this.quantityInBaseUnit,
      batchBaseUnitCost: batchBaseUnitCost ?? this.batchBaseUnitCost,
    );
  }

  factory RefundBatchEntity.fromJson(Map<String, dynamic> json) =>
      _$RefundBatchEntityFromJson(json);

  Map<String, dynamic> toJson() => _$RefundBatchEntityToJson(this);

  @override
  List<Object?> get props => [
        batchId,
        quantityInBaseUnit,
        batchBaseUnitCost,
      ];
}
