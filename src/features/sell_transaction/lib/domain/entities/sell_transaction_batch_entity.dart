import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:sell_transaction/sell_transaction.dart';

// Auto generate SellTransaction entity from json and to json
part 'sell_transaction_batch_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellTransactionBatchEntity extends Equatable {
  // todo! create your required fields

  final String? batchId;

  final String? quantitySoldInBaseUnit;

  final String? batchBaseUnitCost;

  const SellTransactionBatchEntity({
    this.batchId,
    this.quantitySoldInBaseUnit,
    this.batchBaseUnitCost,
  });

  SellTransactionBatchEntity copyWith({
    String? batchId,
    String? quantitySoldInBaseUnit,
    String? batchBaseUnitCost,
  }) {
    return SellTransactionBatchEntity(
      batchId: batchId ?? this.batchId,
      quantitySoldInBaseUnit:
          quantitySoldInBaseUnit ?? this.quantitySoldInBaseUnit,
      batchBaseUnitCost: batchBaseUnitCost ?? this.batchBaseUnitCost,
    );
  }

  factory SellTransactionBatchEntity.fromJson(Map<String, dynamic> json) =>
      _$SellTransactionBatchEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SellTransactionBatchEntityToJson(this);

  @override
  List<Object?> get props => [
        batchId,
        quantitySoldInBaseUnit,
        batchBaseUnitCost,
      ];
}
