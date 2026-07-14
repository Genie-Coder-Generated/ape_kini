import 'package:delivery_history/data/enums/delivery_outcome.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
// import 'package:delivery_history/delivery_history.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate DeliveryHistory entity from json and to json
part 'delivery_history_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryHistoryModel extends DeliveryHistoryEntity {
  const DeliveryHistoryModel({
    super.orderId,
    super.id,
    super.deliveryFee,
    super.tipAmount,
    super.distanceKm,
    super.pickedUpAt,
    super.deliveredAt,
    super.createdAt,
    super.customer,
    super.shop,
    super.deliveryOutcome,
    super.notes,
  });

  factory DeliveryHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryHistoryModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeliveryHistoryModelToJson(this);
}
