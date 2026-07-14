import 'package:json_annotation/json_annotation.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_batch_entity.dart';
// import 'package:sell_transaction/sell_transaction.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SellTransaction entity from json and to json
part 'sell_transaction_batch_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellTransactionBatchModel extends SellTransactionBatchEntity {
  const SellTransactionBatchModel({
    super.batchId,
    super.quantitySoldInBaseUnit,
    super.batchBaseUnitCost,
  });

  factory SellTransactionBatchModel.fromJson(Map<String, dynamic> json) =>
      _$SellTransactionBatchModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SellTransactionBatchModelToJson(this);
}
