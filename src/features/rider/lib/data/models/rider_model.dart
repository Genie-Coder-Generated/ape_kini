import 'package:rider/data/enums/vehicle_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:rider/domain/entities/rider_entity.dart';
// import 'package:rider/rider.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Rider entity from json and to json
part 'rider_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RiderModel extends RiderEntity {
  const RiderModel({
    super.id,
    super.imgUrl,
    super.name,
    super.vehicleNumber,
    super.phone,
    super.currentOrders,
    super.completedDeliveries,
    super.rating,
    super.isAvailable,
    super.cratedAt,
    super.updatedAt,
    super.address,
    super.vehicleType,
  });

  factory RiderModel.fromJson(Map<String, dynamic> json) =>
      _$RiderModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RiderModelToJson(this);
}
