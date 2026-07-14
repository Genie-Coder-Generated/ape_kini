import 'package:json_annotation/json_annotation.dart';
import 'package:batch_loss/domain/entities/supplier_return_entity.dart';
// import 'package:batch_loss/batch_loss.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate BatchLoss entity from json and to json
part 'supplier_return_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierReturnModel extends SupplierReturnEntity {
  const SupplierReturnModel({
    super.returnId,
    super.shopId,
    super.supplierId,
    super.productId,
    super.batchId,
    super.returnedQuantityInBaseUnit,
    super.refundAmountExpected,
    super.returnedAt,
    super.reason,
    super.acceptedBySupplier,
  });

  factory SupplierReturnModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierReturnModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SupplierReturnModelToJson(this);
}
