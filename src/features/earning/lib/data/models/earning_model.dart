import 'package:earning/data/enums/earning_type.dart';

import 'package:earning/data/enums/earning_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:earning/domain/entities/earning_entity.dart';
// import 'package:earning/earning.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Earning entity from json and to json
part 'earning_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class EarningModel extends EarningEntity {
  const EarningModel({
    super.deliveryId,
    super.orderId,
    super.id,
    super.amount,
    super.processedAt,
    super.createdAt,
    super.earningType,
    super.status,
  });

  factory EarningModel.fromJson(Map<String, dynamic> json) =>
      _$EarningModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$EarningModelToJson(this);
}
