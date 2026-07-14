import 'package:order/data/enums/order_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:delivery/domain/entities/delivery_order_snapshot_entity.dart';
// import 'package:delivery/delivery.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Delivery entity from json and to json
part 'delivery_order_snapshot_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryOrderSnapshotModel extends DeliveryOrderSnapshotEntity {
  const DeliveryOrderSnapshotModel({
    super.orderId,
    super.totalItems,
    super.payableAmount,
    super.deliveredAt,
    super.deliveryAddress,
    super.orderType,
    super.customerName,
    super.customerPhone,
    super.deliveryNote,
    super.proofOfDelivery,
    super.customerSignature,
  });

  factory DeliveryOrderSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryOrderSnapshotModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeliveryOrderSnapshotModelToJson(this);
}
