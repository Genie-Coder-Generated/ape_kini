import 'package:delivery/data/enums/delivered_by_type.dart';

import 'package:delivery/data/enums/delivery_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
// import 'package:delivery/delivery.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Delivery entity from json and to json
part 'delivery_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryModel extends DeliveryEntity {
  const DeliveryModel({
    super.id,
    super.proofOfDeliveryImgUrl,
    super.customerSignatureImgUrl,
    super.deliveryFee,
    super.riderCommission,
    super.totalPrice,
    super.assignedAt,
    super.pickedAt,
    super.completedAt,
    super.rider,
    super.deliveredByType,
    super.deliveryStatus,
    super.deliveryNotes,
  });

  factory DeliveryModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeliveryModelToJson(this);
}
