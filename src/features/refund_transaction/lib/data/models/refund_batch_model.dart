import 'package:json_annotation/json_annotation.dart';
import 'package:refund_transaction/domain/entities/refund_batch_entity.dart';
// import 'package:refund_transaction/refund_transaction.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate RefundTransaction entity from json and to json
part 'refund_batch_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RefundBatchModel extends RefundBatchEntity {
  const RefundBatchModel({
    super.batchId,
    super.quantityInBaseUnit,
    super.batchBaseUnitCost,
  });

  factory RefundBatchModel.fromJson(Map<String, dynamic> json) =>
      _$RefundBatchModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RefundBatchModelToJson(this);
}
